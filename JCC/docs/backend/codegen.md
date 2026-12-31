# The baseline code generator

`jcc-backend compile module.ll -o module.obj` turns a module of [our IR](ir.md) into a Windows x64
object, with no LLVM in it. It is the second half of our own backend, after [the optimizer](optimizer.md),
and all of it when nothing is optimized (`/Od`): one pass over
each function that chooses instructions, assigns registers and writes bytes together. The design
is described where it is written, at the top of `src/backend/codegen.cpp`; this page says what the
parts are, what is not generated yet, and how it is tested.

| File in `src/backend` | What it does |
|---|---|
| `cg_analyze.cpp` | Before the pass: block order, use counts, and which values and slots are variables |
| `cg_registers.cpp` | Which variables get a register of their own, and where each value is live |
| `codegen.cpp`, `cg.h` | The pass itself: registers, frame slots, prologue, epilogue and unwind codes |
| `cg_scalar.cpp`, `cg_memory.cpp`, `cg_call.cpp` | Integers and floats; loads, stores, atomics and block copies; calls, returns and variable arguments |
| `cg_vector.cpp`, `cg_vector_cast.cpp`, `cg_shuffle.cpp` | [Vectors](#vectors): arithmetic, compares and selects; conversions and masks; shuffles, inserts and extracts |
| `cg_loop_const.cpp` | Which constants an innermost loop keeps in registers |
| `cg_layout.cpp` | After the pass: where the parts of a loop go |
| `cg_early.cpp` | What a function asks before its prologue, to return at once |
| `cg_wide.cpp`, `cg_lane.cpp` | Integers over 64 bits and aggregates; everything else, a lane at a time |
| `cg_intrinsic.cpp`, `cg_x86.cpp` | `llvm.*` and `llvm.x86.*` |
| `cg_eh.cpp` | Exceptions: funclets, the states of calls, and the tables Windows unwinds by ([below](#exceptions)) |
| `cg_asm.cpp`, `asm_text.cpp` | Inline assembly: its operands and registers; the assembler for its text |
| `x64.h`, `x64.cpp` | The encoder: a function for each shape of instruction |
| `coff.h`, `coff.cpp` | The object writer: sections, COMDATs, symbols, relocations, `.pdata` and `.xdata` |
| `cg_debug.cpp`, `codeview.h`, `codeview.cpp`, `codeview_types.h`, `codeview_types.cpp`, `blake3.h`, `blake3.cpp`, `metadata.h`, `metadata.cpp` | [Debug information](#debug-information): the symbols, the types, the hash of a type, and reading the metadata nodes they come from |
| `coro.h`, `coro.cpp` | Before all of it: coroutines made into ordinary functions ([coroutines.md](coroutines.md)) |
| `compile.h`, `compile.cpp` | The steps in a row, as `jcc.exe` calls them when our backend makes the object ([the switch](../self-host.md#the-switch)); and the command: many modules in one run, each `module.ll -o object.obj` |

## Smaller and faster forms

- **A compare that is jumped on right after** but wanted later too leaves its flags for the jump (`FnCg::asked`), which does not
  test the 0 or 1 that was made of them.
- **A `switch` whose cases go to few places** (`gen_cases_in_bits` in `codegen.cpp`) asks for one bit of a constant for each
  place, when the values are less than 64 apart: the characters that a string of JSON escapes are one `cmp` and one `bt`. Other
  switches are jump tables when their values are dense, and halves otherwise, which are cut where such a row begins or ends.
- **Division by a constant** (`gen_divide_constant` in `cg_scalar.cpp`) multiplies by a number that takes the
  place of the reciprocal, or shifts, at every width, signed and unsigned, for the quotient and the remainder.
- **Jumps** are written with a distance of four bytes, because the code they go to is mostly not there yet. When all
  of a function is, those that go less than 128 bytes are made two bytes long and the rest moves up
  (`shorten_jumps` in `codegen.cpp`). One to what comes next is left out. The no-ops that put a loop at a multiple of 16 are counted anew there, from the
  start of the prologue, so none are run on the way in. A function with inline assembly keeps the long ones.
  A jump to an epilogue of at most 10 bytes becomes that epilogue. A branch to a block with nothing in it goes to the block after (`pass_block`).
  A jump to another jump goes to where that one does (`follow_jumps`), and one that nothing comes to any more is left out (`find_dead_jumps`), but not in code nobody optimized, where a breakpoint on a `break;` is on such a jump.
  When the phis on one way out of a branch get no more than two constants, addresses or copies, they are written before the jump, unless the other way
  still reads what is in their registers (`sets_before_jump`): that saves a jump around them. A register that the other way's first instruction
  writes is not one that it still reads, so `x = n ? *p : ""` is the constant, one jump and the load.
- **Going on to a virtual function** (`gen_steps` in `codegen.cpp`): what a pointer to a virtual member function points to loads the
  function through its first argument and jumps there with everything as it came. That is three instructions with rax alone, and nothing is
  stored; any other function that passes `...` on keeps its argument registers in memory meanwhile.
- **Loops with a branch in them** (`place_code` in `cg_layout.cpp`): the last block, which goes back to the start, is moved before
  the first when something in the loop jumps to it. Each time around then takes one jump instead of two, and a processor
  gets past one taken jump in a cycle at most. One whose last block only jumps back starts after a jump out of the loop
  (`find_split`), as when a loop over a `TArray` first checks that the array is as it was, and then asks whether that was all. What is done only on a way out of the loop, and is jumped over otherwise, goes to the end of the function. Only innermost
  loops of up to 1024 bytes, of the function itself and not of its funclets, and none in a function with structured exceptions.
  The code of a check that fails, which has a breakpoint in it, goes to the end of the function too and jumps back from there.
  So do the blocks that the program seldom comes to (`BF_COLD`, `find_cold`), in loops and outside them: those behind a branch whose weights say so
  ([optimizer.md](optimizer.md), "Inline"), or behind only such blocks. What others jump over is moved; what they go around stays. Their values count for the least
  when registers are given out.
  A block that returns from the middle of a loop comes last in the function (`returns_from` in `order_blocks`), so the loop goes on into what follows it.
- **Two loops that start with the same block**, one in the other, are told apart by a phi that stays as it is on the inner one's
  way back (`inner_end` in `cg_analyze.cpp`), so what the inner one uses counts for more and it is the one that is turned.
- **Names for registers**: the low bits of a value are its own register under another name. A value made only for such a name
  gets a register of its own only when the name has one too (`loses_its_name`), or it would be given away too early.
- **What a later block passes to a call** is made in the call's register too (`passed_registers`), as in `if (p) Free(p)`: also in one that
  an argument of the function is in, from where that ends (`left_by_arguments`, `FnCg::leaving`).
- **Returning at once** (`cg_early.cpp`): what the first blocks of a function ask of its arguments before they return, as in `if (!p) return;`,
  is asked in the registers the arguments come in, before the prologue. Such a call saves nothing and has no frame. The function's unwind entry
  starts at its prologue, and Windows takes code without an entry for that of a function that has not moved the stack pointer. The line of the
  function's `{` is at its first byte and that of the question at the jump, so breakpoints on both are hit by every call. Not in code nobody
  optimized, nor with inline assembly, exceptions, `setjmp`, variable arguments or a result returned in memory.
- **What a call returns** stays in rax when it is used up before the variable that has rax in that block starts
  (`is_free_until_used`). The same goes for any value that is best made in a register that variables have at other times.
- **Where arguments of a call are made** (`find_passed`): a value that is passed in a register is made in that register if it is
  free, and so is what it is made from in place.
- **Loads and bit tests.** A load with one use is part of the instruction that uses it (`add`, `cmp`, `mulsd` and the like
  can read memory, and so can a widening with the sign), when nothing between the two writes memory (`used_from_memory` in `cg_analyze.cpp`). An `and` that is only
  compared with zero is a `test` (`only_tested`). A vector is read by the instruction too when its load says that the
  address is a multiple of 16. If all that use a loaded vector want single lanes or shuffles of it, each reads what it wants from
  memory (`lanes_from_memory`): a lane twice is one `movddup`, and so is a number that is put in both lanes of a vector (`INSERT_BOTH`). So is a vector of 8 bytes that is wanted twice (`takes_half`).
- **Numbers changed in memory.** `x += y`, `-=`, `&=`, `|=` and `^=` of an integer in memory are one instruction, which the store makes:
  when what is stored is only for it, one operand was loaded from the same address, only for this, and nothing in between
  writes memory (`find_update` in `cg_analyze.cpp`, `gen_update` in `cg_memory.cpp`).
- **Division of 64 bits** by a number that is not a constant looks first whether both fit in 32, which takes many
  processors a fraction of the time.
- **What an update leaves.** `dec dword [m]` leaves the zero flag, so `if (--P->Used == 0)` is that and a jump (`find_update`). A comparison of
  what a number was before a constant was added to it (`Old == 1`) becomes one of the sum with zero first (`ask_for_zero`).
- **Addresses and numbers.** A pointer and the 64-bit number it is cast to are one value with one register (`drop_address_casts`), and an address
  less a number is one subtraction. A copy of a register right after the copy the other way is not made (`mov_rr`).
- **Compare-and-swap.** When all that is used of a `cmpxchg` is taken from it by the `extractvalue`s right after it, they
  are made with it (`takers_of` in `cg_memory.cpp`), and its result is never in memory. When only the jump after it asks whether it was done, the processor's flag answers that (`asked_by_jump`). An `atomicrmw` whose old value
  nobody uses is one instruction with `lock`.
- **The smaller and the larger of two floats**, a select by a compare of the same two, is `minss` or `maxss` where the
  answer for zeros and for what is not a number is the same (`gen_min_max` in `cg_scalar.cpp`).
- **Multiplication by 3, 5 or 9** times a power of two is a `lea` and a shift.
- **A constant that needs 64 bits** is made in the register of the result, or in the reserved one, and takes none from a variable.
- **`getelementptr`** is one `lea` into the register the address is wanted in, when it has one index that changes.

## Vectors

A vector of 128 bits is in a register, and a longer or shorter one in the frame, where it is worked on
16 bytes at a time. Which instructions may be used follows from the function's target features
(SSSE3, SSE4.1, SSE4.2, POPCNT); with SSE2 alone the same results take a few instructions more. A function that
does not state its features has all four (`FA_BUILD_FEATURES`): they are what every build is made for, and our frontend states a function's
features only when it has more. What `/arch` allows beyond that comes from the command line (`Backend::more_features`).

**Masks.** What a vector compare gives, `<N x i1>`, is in a register when N is 2, 4, 8 or 16: each
i1 is all ones or all zeros in its share of the 16 bytes, which is what SSE compares make. So a
compare and a select on it are the compare, `pand`, `pandn` and `por` (or less, when an arm is zero or
the like). A mask becomes bits only where a program sees it as an integer or stores it: `movmskps`,
`pmovmskb`. An i1 vector of another length has a byte for each element in the frame.

**Names.** The same register read as another type is the same value: a `bitcast` between vectors, the first element
of one, and a number put into the first element of a vector that has nothing else in it make no code (`drop_names` in
`cg_analyze.cpp`), and what uses them uses the vector. A number put beside one that has only zeroes above it takes that
number alone, and one `insertps` writes both the number and the zeroes (`insert_second`). A shuffle that only brings elements to where a widening conversion
reads them is part of the conversion (`casts_part`).

**Lanes in another order.** Those of floating-point numbers are moved with instructions for such numbers (`shufps`, `movshdup`,
`movddup`), and only others with `pshufd` (`order_four`). `and`, `or` and `xor` of vectors that come from such
instructions are `andps`, `orps` and `xorps` (`has_floats`): on many processors it takes a cycle more until the one kind can use what
the other made.

**A select** is one `blendvps`, `blendvpd` or `pblendvb` with SSE4.1, which reads its mask in `xmm0`. When every
register is taken, a value that is in `xmm0` changes places with the mask, which is not needed again, rather than go to memory (`changes_places`). An instruction that
writes over one of its operands makes its result there, also when what follows in another block wants it (`made_in_place`).
So a loop's running minimum, whose old value ends there, takes one register (`intrinsic_in_place`).

**Shuffles** are matched to one instruction, then to two or three on each half or source, and with
SSSE3 to `pshufb`. What nothing matches is made a lane at a time (`cg_lane.cpp`), as are operations
SSE has no instruction for: division of integers, shifts by amounts that differ, `ctlz` and such.

**Zeroes.** Bytes widened with a vector of zeroes by two unpacks are one `pmovzx` (`widen_at_once`). Where a register of zeroes is
needed, for the upper half or for `pshufb`'s unused lanes, an innermost loop keeps one if there is a register left (`kept_zero`).

**Out of vectors.** The first element of an integer vector is stored from the vector's register (`store_element`). The signs of
`x | (y & 0x20)`, which is how text is tested for ASCII, are those of `x`, and taken from it (`take_signs_early`).

**Halves.** 8 bytes loaded into the lower half of a vector are one `movsd`, which reads memory itself and leaves zeroes above,
so a shuffle that puts zeroes there is dropped (`widens_half`, `zeroes_above`). Half of a vector is stored from its register, by `movsd`
or `movhps` (`store_part`). A vector of 8 bytes in the frame is read as 8: 16 would wait for the store that put it there (`is_half`).

## What is not generated yet

A function with one of these is an error that names the function and the reason, and no object is
written.

- **Exception handlers other than `__CxxFrameHandler3` and `__C_specific_handler`**, an exception
  caught inside a cleanup (LLVM refuses it too), and an `alloca` of a size not known at compile time
  inside a handler. Under `/EHa` a hardware fault is not caught as a C++ exception.
- **Some forms of coroutine** that neither our frontend nor clang writes: see [coroutines.md](coroutines.md), which says how
  the others are made into ordinary functions before this.
- **Inline assembly that names an instruction the assembler does not know.** It knows both dialects
  and the integer, SSE to SSE4.2, AES, SHA and x87 instructions in the table of `asm_text.cpp`; the
  error names the one that is missing. Not there: VEX and EVEX forms, MMX, the address of a symbol
  as a 32-bit constant or beside a register, and `asm goto`.
- **Calling conventions that are not Windows ones** (`swiftcall`, `preserve_none`, `sysv_abi`, `__regcall`).
- **Rare forms:** `inalloca`, `preallocated` and `nest` arguments, `getelementptr` with a vector of
  pointers or indices, assembly at the top of a module, the difference of two blocks' addresses
  outside a variable, more than 4 GB of initialized data, vectors of more than 64 bits made of `i7` or the like in memory
  or as an integer (smaller ones, and those of `i2` and `i4`, are packed and unpacked: `pack_lanes`). No module of our frontend or of clang's
  tests for x64 Windows has the `getelementptr`.

**Wider vectors.** The census of Unreal's modules ([ir-census.md](ir-census.md)) has no vector over
128 bits and no function with AVX, AVX2, FMA or BMI among its target features, so the generator
writes none of those instructions; a vector over 128 bits is generated in 128-bit or smaller pieces
and passed as LLVM passes it without AVX. (A function with AVX that passes or returns one is refused:
there it goes in a `ymm` register.) The one VEX feature the census has is F16C: a function
with `+f16c` converts between half and float with `vcvtph2ps` and `vcvtps2ph`, and any other calls
`__extendhfsf2` and `__truncsfhf2`, as LLVM does.

## Exceptions

Windows finds what to do about an exception in tables, and calls the code for it. That code, what is
between a `cleanuppad` or a C++ `catchpad` and its `cleanupret` or `catchret`, is a **funclet**: to the
unwinder a function of its own, with a prologue, a return and a `.pdata` entry. `cg_eh.cpp` does this
in four steps, and a function in which nothing is caught or cleaned up skips them all.

1. **Parts** (`find_parts`). Each block belongs to the function itself or to one funclet. The blocks of
   each are put together and generated one part after another, the function first.
2. **States** (`number_states`). Every pad gets a number, and from it every call that may throw, in the
   way LLVM's `WinEHPrepare` numbers them.
3. **Code.** The unwinder calls a funclet with the *establisher frame* of the function in `rdx`: what
   its stack pointer was after the prologue, from which all our frame offsets count (or `rbp`, when the
   function moves the stack pointer). The funclet keeps it in `rbp`, so an operand in the frame is
   written the same way in both; only the arguments of its own calls are in a frame of its own. A
   `catchret` returns the address where the function goes on. An `__except` block is not a funclet:
   the unwinder jumps to it in the function, with the exception's code in `eax`.
4. **Tables** (`write_eh_tables`), into `.xdata` after the unwind information: `FuncInfo` with its
   unwind, try, handler and ip-to-state maps for `__CxxFrameHandler3`; a scope table for
   `__C_specific_handler`, whose entries go from the innermost `__try` out.

**Registers of variables.** A value used in several blocks has its register only where it is live, to the instruction,
so a phi, its next value and what it started from are usually one register. Two may meet at an instruction that reads
all its operands before it writes its result (`reads_first`), and where a phi is given that value. Those
that are used most choose first: a use counts for as often as its block is thought to run (`guess_runs`), eight times as often
in a loop (and a loop at least as often as the function itself, however many questions come before it), half as often on each of two ways, and hardly ever on one that unwinds or ends the program. The first
of them to choose takes a register that is free for the others too, when there is one (`shared_registers`). Variables may also
have the registers calls change, `rax`, `rcx`, `rdx`, `r8` to `r10` and `xmm0` to `xmm4`, in blocks where no instruction
names them (`registers_named`: a division names `rax` and `rdx`, a shift by a variable `rcx`, a compare-and-swap `rax`, a select of lanes `xmm0`, a copy of a few bytes nothing; a
call changes all, but takes what it passes from wherever that is, so a value may be in one of them up to the last call that
uses it, and from the call that returns it) and the temporaries leave them free: `count_temporaries` finds how many each block has at once. Where an
instruction has too few after all, the function is generated again with one fewer lent in that block, and if that fails with none. A phi that is written
after a branch has chosen its way (`written_on_the_way`) may have the register of what only the other way needs, so what
follows a loop costs the loop no register. An argument stays where it arrives when it can (`arrives_in`); one that comes on the
stack is used from where the caller put it (`INCOMING_SLOT`), unless a call at the function's end puts its own there (`reuses_arguments`). What is
returned is made in `rax` or `xmm0` (`returned_registers`), so a small function that calls nothing saves no register. An operand that is used once, by an instruction that makes its result in
that operand's register, asks for the register the result will have. Of two operands that may change places it is
the one that is not kept: `mask & (n + 1)`. A value that is only on the stack is used from there by arithmetic and compares. A number of 32 bits that is
widened with zeroes is read from the narrow one's register or slot, kept in 64 bits, when nothing can be above it
or one move before a loop sees to that (`drop_widening`), so a loop's counter that also indexes something has one register.
A value that one block makes and needs after a call competes for a callee-saved register like those of several blocks do
(`past_a_call`): it would be written to the frame before the call and read again after it.
A register that is not saved yet is saved for values that are read or written at least twice on a usual way through the function
(`WORTH_SAVING`), as saving and restoring it are two accesses themselves. The code for a check that failed is not on the usual way
(`find_failed_checks`): a block with a breakpoint, and one that only calls what reports the failure and says whether to stop.
Only a function with an `indirectbr` keeps the older rule: a register from the first to the last block that uses the value.

**Functions in several parts.** Where a value is live is followed through the funclets, but it takes its register only in the
blocks of its own part (`find_parts_of`), as each funclet saves what it changes. An `invoke` is a call at the end of its block:
what is live on either way out of it, or given to a phi after it, is in a register that calls keep (`end_of`).

**Memory changed in place.** `x += y`, where nothing between the load and the store writes memory, is one instruction
(`find_update`), and so is an atomic addition of which the program asks no more than whether it leaves a zero
(`only_zero_asked`), as every release of a shared object does.

**Calls through a pointer.** The callee is called from the register it is in, unless an argument is put there first (`called`,
`cg_call.cpp`), and a table of virtual functions is loaded into a register that no argument needs. A copy without a call
(`llvm.memcpy` of a known size) adds up its addresses itself, as loads and stores do (`copied_in_place`).

**The address of a result.** A function that makes its result where its caller says returns that address in `rax`. The IR does not show it, so
each `ret` is given the address before anything else is asked (`return_address_of_result`), and it is a value like another.

**One bit.** Whether a bit is set whose number is known only at run time (`x & 1 << n`, `x >> n & 1`) is a `bt` (`only_picks_bit`). What
cuts a shift's distance to 0 to 31, or to 63, is left out: the processor does that itself (`drop_shift_masks`).

**Addresses with two indexes.** `a + i + k + 8` has one index more than an instruction takes, so `a + i` is worked out in a register. Where
several loads or stores want it, that happens once (`under_index`).

**Loaded with their sign.** A number that is loaded and used with its sign in more bits as well, as a count is that is compared and
then indexes something, is loaded with `movsx` or `movsxd` and kept once (`widen_loads`). A byte or two are
loaded with zeroes above them as it is, so what widens them so is dropped: a step of a lookup in a hash table with small indexes takes 5 instructions,
and 6 in LLVM's code.

**What a compare-exchange finds.** The instruction wants what it expects in `rax` and leaves there what it found. In a loop that tries until nobody
else has changed the number in between, as each new owner of a shared pointer does, that is one variable, and it has `rax` (`is_exchanged`), also though
the block has an instruction that names it.

**Registers of temporaries.** What a block makes for itself is in whatever caller-saved register is free. Variables may have those too,
in blocks where enough are left for the temporaries (`not_kept_back`, which counts what the variables before have taken there). A
value that is made where a variable is used last is made in that one's register, whichever it is (`is_free_until_used`), and one that ends where a variable is made in the register that variable will have
(`made_into`), so it is not counted. What the next call is passed is made in that argument's
register, also where a variable has it in this block, if none has before the call (`is_free_to_call`). When none is,
the value goes to memory that is not used for the longest time (`used_last`, up to 48 instructions ahead). For vectors
and floating point there are only five such registers, so a block that puts values in memory again and again, or one
in a loop, gets a callee-saved one more each time (`more_xmms`); and a value that is in memory is read from there by
the instruction that uses it when no register is free. A number or vector that the block has loaded is not written to the frame at all when
nothing can have been stored since and the address is still in its register: it is read again from where it was (`is_still_there`).

**Generated twice.** A function in which registers that were lent to values turn out to be missing is generated again, with fewer
lent, from instructions the first time has changed already. So what the analysis changes has to give the same code when it is run on
its own result. `jcc-backend compile --twice` generates every function twice, and the tests compare the two objects.

**What may be in a register.** A value or variable that only the function itself uses keeps its
callee-saved register: the unwinder brings those back to what they were at the call before it goes on.
Whatever two parts use is in the frame. If the function itself makes it, once, it may have a register there as well
(`doubled`): it is written to the frame when it is made, and only the funclets read it from there. So is a variable of the program that only a funclet uses, as it
may hold something from the last time the funclet ran.

**A number made in place.** What an instruction makes of a variable that ends there is made in the variable's own register, if no
variable has that register until the new number is used last (`is_free_until_used`). Without that, a loop like
`h = (h ^ w[i]) * k` would copy `h` out of its register and back in every round.

**A value leaves its register to another.** Registers go to the variables with the most uses first, each for all of its life. When all
have had their turn, `make_room` looks at those that got none. If one is live where a value sits in a register that is made once and
hardly used there, or in what comes after (`away`), then that value is written to the frame when it is made, is read from there in
those blocks, and its register goes to the other. A table that the first loops of a function use and the last ones only pass by is
such a value.

**A register on some of the ways.** What a loop hands on from round to round may have a way through the loop where it has nothing to do and
where calls and inner loops want every register. When it got none, and none can be made free either, it takes one that is free where the
loop starts and wherever the value is written, and that others have only elsewhere (`take_some`). It is written to the frame each time as
well. Where something else has the register, and from there on until it is written again, it is read from the frame (`Var::away`); a value that goes
around unchanged from there is loaded on the way (`comes_back`). A register that calls change is taken so only while one more than
usual is left for temporaries, and when a block still has too few, the function is generated again without any of these.

**Copies and fills of memory** that are calls of `memcpy`, `memmove` or `memset` pass their arguments as any call does, all at once
(`move_at_once`), so what they take is made in its register, and a variable that ends there may be in one that they change.

**Return addresses.** The unwinder looks up where a call returns to, which is the start of whatever
comes next. In a function with handlers there is a `nop` where that would be another call or the
epilogue.

**Filters and `__finally` blocks** that name variables of their function are functions themselves, and find
them by `llvm.localrecover`: a distance from the establisher frame, filled in when the whole module is
generated, because either may come first.

Against LLVM's objects: the states and tables describe the same tries, handlers and cleanups
(`compare_objects.py`); the funclets have no symbols of their own (`?catch$2@...`), which LLVM names for people to read.

## Sections of their own

The linker drops what a program doesn't use (`/OPT:REF`) and folds equal functions (`/OPT:ICF`) by COMDAT, and never looks inside
a plain section. So with `/Gy`, which `/O1` and `/O2` have in them, every function gets a COMDAT of its own, and with `/Gw`
every variable does (`sections_of_their_own`). `jcc-backend compile` has `--function-sections` and `--data-sections` for them.

- A COMDAT made for this holds one symbol, whose name it has, and no other object may have one of that name: only what may be
  dropped changes, not which copy is kept. Those the module already has stay as they are.
- With `/Gw` a **string literal** gets the name clang and MSVC give it (`string_name`: `??_C@_`, its size, a checksum and its first
  characters), and the linker keeps one of all the equal ones, whichever compiler made them. Within one object an equal
  literal is not written a second time: what refers to it refers to the first.
- Two variables whose distance is in a constant stay in one section, since the assembler has to know it.

## Debug information

A module whose flags ask for CodeView (`frontend_debug_info = 1`, or clang's `-g -gcodeview`) gets
`.debug$S`, `.debug$T` and `.debug$H` sections, from which the linker makes the PDB. The code and
everything else in the object are the same with and without them.

- **Lines.** While the generator writes a function it notes the offset at which each new line starts
  (`Codegen::lines`), as LLVM does at `-O0`: an instruction with no line of its own goes with the
  one before, the prologue has the line the function starts on, and the epilogue the line of the
  last `return`.
- **Functions** (`codeview.cpp`). Each has a record with its name, type, size and frame, its
  variables, and its line table. A function in a COMDAT has them in a section that goes with the
  COMDAT, so the linker drops both together. The table of source files comes last.
- **Global variables**, those of namespaces and classes and the static ones of functions
  (`put_global`): a record with the type, the symbol, and the whole name, or for a function's the
  name alone, among the function's records. Thread-local ones have a kind of their own.
- **Variables.** Each has its type and where it is: at an offset in the frame, or in a callee-saved
  register between the first and the last block that use it (`write_var_places`). A funclet finds
  those in the frame through `rbp`. A coroutine's are at an offset from its own frame, whose
  address is in a callee-saved register.
  In code that nobody optimized (a module compiled so, or an `optnone` function) a variable keeps its place to the function's end.
  There a number of 32 bits or less is never in `rbx`, `r12` or `r13`, nor a floating-point one in a register: Visual Studio reads
  another register for a breakpoint's condition on it ([debugger-checks.md](debugger-checks.md)).
- **Variables of optimized code.** The optimizer makes most variables into values and notes which one a variable, or a
  member of it, is from which instruction on (`Module::debug_notes`, [optimizer.md](optimizer.md#variables-for-the-debugger)). `cg_debug.cpp`
  carries that from block to block: where a block starts, a variable is what it is by every way there, or the phi of
  those. While the code is generated it looks up where each such value is, a register or the frame, and writes from
  where to where (`Codegen::var_ranges`, `S_DEFRANGE_*`; what is in one place several times is one record with gaps). A value is
  gone when nothing needs it any more, and its variable is then "optimized out" until it changes. Nothing here has any
  influence on the code.
- **Blocks.** A variable declared in a block inside the function (a loop, an `if`, a handler) is in a record of
  that block (`S_BLOCK32`), so a debugger shows it only there and two loops can each have an `i`. The frontend describes the blocks
  that declare something, and each instruction's line says which block it is in. A block's code is from its first instruction to its
  last (`read_scopes`); one that has code in funclets too, as of a destructor or a handler in it, has a record for each part of
  the function. A block that has no code is not there.
- **Inlined calls.** Each copied instruction keeps its own line and says at which call its function was inlined
  (`DebugLoc::site`, `Module::debug_sites`; from our optimizer or from the module's maker). A call has a record (`S_INLINESITE`) with the
  code it became and the lines of it, the function's variables, and the calls inlined into it in turn; a list says where each such function
  is written. So a call stack shows the inlined functions, and one can step into them. The function's own line table has the line of the outermost call there.
- **Types** (`codeview_types.cpp`) are the records LLVM writes, in its order, so that a class
  described by an object of either backend is the same class to the linker.
- **Hashes** (`.debug$H`), when the module has the `CodeViewGHash` flag: of each type, by which
  `lld-link /debug:ghash` merges types without reading them.

**What is not written.**

- A variable that nothing reads has no place in our code, and says that it is optimized out. So does
  one aligned to more than 16 bytes.
- In a coroutine, a handler does not find the variables that outlive a suspension, nor does a part so short that it
  keeps the address of the frame in no register (`.destroy`): only a record that LLVM's linker drops could say where they are.
- Constants of a namespace that have no storage, which our frontend does not describe. (Those of a class it does, and
  an S_CONSTANT record has their value, as it has that of a constant variable the optimizer dropped.)
- Columns, the command line in the build record, the blocks inside an inlined function (its variables are all the function's,
  as LLVM has it), annotations, heap allocation sites and
  jump table records.

**What differs from LLVM's on purpose.** LLVM gives the variables of a block whose code is in several places to the block
around it; ours stay in their block, which then spans what is between the places. A variable
that the optimizer made a constant has an S_CONSTANT record when it is that same number wherever it has a value. One that
changes says that it is optimized out, since the record holds for all of its scope: LLVM writes one anyway, and a loop's
index then shows 0 in every round. A variable read from its register has no code, so a line
that does only that has no entry: a breakpoint there stops at the next line that has one. The table
of a class's virtual functions says what kind of pointers it has, where LLVM writes 0. And a
reference to a variable of 64 bytes or more has the size of a pointer, where LLVM's has the
variable's, which does not fit.
A class that is in one register is described as its part at offset 0 (`S_DEFRANGE_SUBFIELD_REGISTER`): LLVM says that all of it is in the
register, and then `dt` in `cdb` shows no value for its members.

## How it is tested

[backend-testing.md](../backend-testing.md) has the suites and the numbers. The backend is `ours` to
the harness:

```sh
python3 tests/conformance/conformance.py run backend-torture --candidate ours --reference llvm-O2 \
    --cache ~/conformance-cache --out ours.json          # and with --mixed
python3 tests/backend/encoder_test.py build/release/bin/encoder_forms
python3 tools/backend/compare_objects.py --command compile \
    --backend build/release/bin/jcc-backend --clang ~/llvm20/bin/clang tests/ir/cases/lambda*.ll
python3 tools/backend/fuzz.py run --tools ~/fuzz-tools --work /tmp/fuzz --good llvm-O2 --bad ours \
    --jcc-frontend build/release/bin/jcc-frontend --seconds 300
```

- **The encoder.** `tests/backend/encoder_forms.cpp` writes every instruction form the generator
  uses, with every register where one can stand and every way to name memory: 146737 instructions,
  each beside the text it should be. `asm_forms.txt` has 3,061 more, which the assembler of inline
  assembly reads. `encoder_test.py` has LLVM's `llvm-mc` disassemble the bytes and
  compares. **An instruction added to the generator is added there too.**
- **Objects.** `compare_objects.py` compares everything in the object that does not follow from the
  code with LLVM's object: data bytes, relocations, sections, COMDATs, symbols. `objects_test.py` does so for the recorded
  modules, with and without sections of their own, and has the names of string literals as clang gives them.
- **Debug information.** `compare_debug_info.py` compares it with LLVM's for the same module: the
  functions, their names and flags, the source files, the first line of each function, the line of
  every call, every type and its hash, each function's variables and their types, and the global variables, and of a module with calls
  that were inlined already, which those are, their lines and their variables. `debug_info_test.py`, one of the repository's tests, checks on every recorded module that it is well formed and
  changes nothing else in the object, optimized or not; given a folder, on the C and C++ files in it too. `variable_test.py` makes C++ programs that stop in many places, reads each variable
  of the optimized program from the registers and the stack by its records, and compares it with what the program without
  optimization says it is: a variable may be missing, never wrong. `debugger_test.py` runs a program in the Windows debugger, steps through it and reads its variables, the global ones too,
  and containers like Unreal's through a natvis file. What is checked by hand in an Unreal editor is in [debugger-checks.md](debugger-checks.md).
- **`__vectorcall`.** `vectorcall_test.py` makes C functions with random parameters and results, and
  has our objects call LLVM's and LLVM's call ours. It does the same with vectors of odd sizes, such as
  `<3 x double>`, which LLVM passes an element at a time.
- **Vectors.** `vector_test.py` makes functions of one random vector operation each, loops with more
  vectors alive than there are registers, and functions of many operations on one another's results in branches and loops, for a processor with SSE2, SSSE3 and SSE4.2. The
  interpreter, our code, our optimizer's and LLVM's must give the same.
- **Division.** `divide_test.py` divides numbers near every edge by some hundred constants, and by the same numbers
  from memory with the processor's own instruction.
- **Tests of one number.** `range_test.py` asks 900 functions that test a number twice about the numbers near every edge.
- **Stack slots.** `slot_test.py` makes 600 functions that write a few slots in pieces, copy between them and read them
  whole, as numbers, addresses and vectors, on one side of a branch and in loops, and works out what each must give.
  `--seed` makes others.
- **Loops and jumps.** `loop_test.py` makes 400 loops, each with its limit in the code and with it in memory, and
  bodies whose size puts the jumps over them on either side of 128 bytes.
- **`tests/backend/codegen`** has a small program for each thing found that no suite has in it.
- **CI** runs all of it in the job "Backend code generator".
