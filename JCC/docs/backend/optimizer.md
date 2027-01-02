# The optimizer

What stands between our backend's code and LLVM `-O2`'s, and the plan for closing it to the target of
[speed-benchmarks.md](speed-benchmarks.md): no kernel over 1.01 times LLVM's time, at a small part of LLVM's compile time.

## Where the time goes

The `data` benchmark's module, compiled by each backend and run on Linux
(`tools/backend/data_bench_linux.py`, 2026-12-23, a 4-core cloud machine). `ours-on-O2` is our code
generator given the module *after* LLVM's own `-O2` passes: what is left of the gap if our optimizer
were as good as LLVM's.

| Kernel | LLVM `-O0` | ours | ours-on-O2 |
|---|---|---|---|
| (`transform`) | 7.98x | 6.06x | 1.06x |
| (`integrate`) | 2.16x | 1.31x | 1.50x |
| (`cull`) | 1.95x | 1.64x | 1.15x |
| (`blend`) | 3.26x | 1.96x | 1.27x |
| `transform.simd` | 8.15x | 17.91x | 0.97x |
| `integrate.simd` | 8.92x | 19.05x | 1.06x |
| `cull.simd` | 5.74x | 9.06x | 1.08x |
| `blend.simd` | 8.72x | 15.42x | 1.04x |
| (`bits`) | 4.51x | 3.68x | 1.17x |
| `bits.simd` | 3.01x | 2.46x | 1.20x |
| `sort` | 1.31x | 1.05x | 1.02x |
| `hash` | 1.63x | 1.35x | 1.32x |
| `sweep` | 1.90x | 1.39x | 1.24x |
| `tokenize` | 2.34x | 1.29x | 1.21x |
| Geometric mean, counted | 3.61x | 4.06x | 1.12x |

Two things follow.

- **There are two separate gaps.** The passes (inlining, values out of memory) are one, and by far the
  larger now. The code generator is the other. Neither can be measured by the other's work, so they are
  worked on side by side, each with a yardstick of its own.
- **Vectors were the worst of the code generator, and are done.** A compare, a select, an insert, a
  conversion and most shuffles of 8 and 16-bit elements went through memory an element at a time:
  `ours-on-O2` was 1.1 to 20 times LLVM's time on the `.simd` kernels, and is 0.97 to 1.20 times now.
  What is left of the gap is in the scalar kernels, and is who gets a register.

## What the first passes give

The same benchmark with our optimizer (`ours-opt`), and with our optimizer before LLVM's `-O0` code generator
(`opt-O0`), which keeps nothing in a register from one block to the next:

| Kernel | ours | ours-opt | opt-O0 | ours-on-O2 |
|---|---|---|---|---|
| (`transform`) | 6.56x | 4.91x | 8.00x | 0.99x |
| (`integrate`) | 1.37x | 1.52x | 2.93x | 1.79x |
| (`cull`) | 1.63x | 1.44x | 1.88x | 1.13x |
| (`blend`) | 1.96x | 2.97x | 2.33x | 1.23x |
| `transform.simd` | 21.25x | 1.00x | 2.00x | 1.01x |
| `integrate.simd` | 18.20x | 1.14x | 1.65x | 1.08x |
| `cull.simd` | 9.46x | 1.29x | 1.43x | 0.97x |
| `blend.simd` | 15.92x | 1.00x | 1.10x | 1.19x |
| (`bits`) | 3.76x | 2.79x | 2.95x | 1.22x |
| `bits.simd` | 2.18x | 1.42x | 1.63x | 1.10x |
| `sort` | 1.04x | 1.05x | 1.13x | 0.99x |
| `hash` | 1.23x | 1.31x | 1.43x | 1.29x |
| `sweep` | 1.30x | 1.03x | 1.52x | 1.17x |
| `tokenize` | 1.28x | 1.13x | 1.61x | 1.05x |
| Geometric mean, counted | 4.02x | 1.14x | 1.48x | 1.09x |

With the first passes alone `ours-opt` was at 3.11. Vectors in registers, values that have a register only where
they are live, and loops that test at their end brought it to 1.09 and 1.14 in two runs.
(The programs run in turn, three rounds, and the best time counts; one after another, a slow moment of the machine
moved a kernel by a third.) The kernels in parentheses are not counted: there `-O2` makes vector code of plain loops,
which we do not.

What it costs: six modules of ordinary C++ (6.3 MB of text) take our backend 102 ms with the optimizer and clang
4,865 ms at `-O2`: 48 times less (`compare_cost.py --opt`). The code is 1.48 times as large as `-O2`'s.

As a check of correctness, the suites run on optimized modules too (`--candidate ours-on-O2`). Code
in SSA form, with phis, selects and values that live across many blocks, is what the optimizer will
hand over, and the code generator has only seen what a frontend writes. All but a handful of the
programs pass; those left are forms our reader or generator refuses, not wrong code.

## The passes

`opt.h`: `opt_module` runs after `coro_lower` and before `codegen_module`, in place on the module's
tables. A function is rewritten by appending a new version of its three ranges and pointing its
`Function` at them, as `coro.cpp` does.

**Order: callees first.** The functions are visited bottom-up over the call graph, one group of
mutually recursive functions at a time. When a function is reached, everything it could inline has
already been made small, so the size that decides inlining is the size that is copied, and no pass
runs on the same code at two levels. Functions at the same height do not depend on each other and
can be done at once. In a group, those that say `__forceinline` come first, and who is done later takes them in: Unreal's allocator is such a
group, as what it reports to allocates.

For each function:

1. **Inline.** The function is copied with the bodies of the calls it takes in spliced into place. The
   callee must be defined in the module. `__forceinline` is always taken; otherwise the callee's size
   after its own optimization, less what the call itself costs, must be small: 45 instructions, 65 when the
   programmer wrote `inline`, and half as many again when it is one block, and when more than a tenth of it is about vectors, or twice that when more than half is, as LLVM has it. A function of this
   module alone that nothing but one call names is taken in up to 4,000 instructions, for it is written once either way. The size is counted for this call (`size_here`): what
   a constant that is passed decides, and loads and stores through a pointer to one of the caller's own slots, are likely to go. A callee's fixed stack
   slots move to the caller's entry, and one with more than 4 KB of them, or that brings the caller past 4 KB
   taken in, is not inlined: they would be there for as long as the caller runs. In a caller that handles exceptions, the callee's calls unwind to
   where the call did, and inside a funclet they are given that funclet. Not taken in: `noinline`,
   `optnone` and naked functions, variadic ones that ask for their arguments, those that call `setjmp`, those with another personality,
   and recursion. A call that the callee makes itself counts for 12 more, but for the first and for those it seldom makes: next to what it calls, being
   called costs such a function little, and its calls would be written again in each caller. (LLVM counts 5 instructions for each call.) Before that, an argument of a function that only this module can call (`static`, a lambda), and that every call of it passes the same constant
   for, is that constant in the function (`note_given`, `use_given` in `opt.cpp`): what a flag that is always `false` guards is not generated.
   Where the program seldom comes, only a callee that is no larger than the call is copied in. That is a block that ends the program, and one that
   every way to is seldom taken. A branch says so by its weights (`!prof`, one way at least 64 times as often as the other; `BR_SELDOM_YES` and
   `BR_SELDOM_NO`). Our frontend writes them for `__builtin_expect` in a condition (Unreal's `LIKELY` and `UNLIKELY`, so `check` and `ensure`), for
   `[[likely]]` and `[[unlikely]]`, and for the guard of a static local, whose setup runs once. Weights in a node of their own (`!prof !5`, as clang
   writes them) are not read.
2. **Rebuild.** One forward pass over the blocks in reverse postorder writes the function anew. While
   it goes it does, on each instruction as it is written:
   - *stack slots to values*: a slot, or a part of one (a member of a struct), that is only read and
     written as a scalar becomes values, with phis where paths meet. Copies of whole structs between
     slots are split into their parts first, and so is a struct of up to 8 members that is loaded or stored as one value (`visit_members`), as a function that returns one ends. A slot may have up to 256 parts, and a copy to or from other memory up to 512 bytes: Unreal's allocator passes an object of over a thousand bytes by value that says how a heap works, and reads one number of it. Uses that overlap share a part (`add_part`): integers give way, so those of
     a few bytes (3, 5, 6 and 7 too, as bit-fields are read and written: `add_odd`) are put into and taken out of the larger one they are bytes of, one that is read over two floats is put
     together from them, and a number in a vector is an element of it. Left on the stack, a number written in pieces and
     read whole costs about 12 cycles, for which the processor waits until the pieces are in the cache. When an offset
     turns out to be a constant only while the function is rebuilt, it is rebuilt once more. What is loaded from one of
     two addresses, when both are of slots or were just read, is one of the two values (`load_either`): "the smaller of
     two" takes and gives addresses, and would keep both on the stack;
   - *folding*: constants, identities (`x + 0`), casts of casts and of numbers known to be small (sums and products too), shifts and masks of numbers put together from others (`bits_of`, `only_for`), address arithmetic added up, compares
     and selects with a known answer, the distance of a number from itself with a constant added (`Num - (Num - 1)`, so that taking the last element off an array moves nothing), distances and comparisons of two addresses made from one (`places_of`: the length of
     a list written in the code is a constant), whether a compare-and-exchange did it (its own answer, `ask_exchange`), conversions and shuffles of constant vectors. A shuffle of shuffles is one, when one instruction can do it, which for two lanes is always so (`shuffle_two`).
     Lanes chosen with the mask of a comparison (`b ^ (mask & (a ^ b))`, or with `and`, `andnot` and `or`) are a select (`opt_vector.cpp`). A vector times numbers that are 1 or -1, by one bit of each, has its signs turned instead (`find_sign_choice`). An index into structs of a size that is
     no power of two is multiplied by an instruction of its own (`write_index`), so another use of it is not another
     multiplication. The remainder of a division by a constant is made from the quotient, which one of the two often
     wants next to it (`write_remainder`). Where only the bits of a remainder count, as in `1 << (index % 32)` or `index % 32 == 0`,
     they are those of the index (`use_low_bits`): the sign that `%` gives a negative index would be no number to shift by;
   - *reuse*: an instruction with the same operation and operands as one that dominates it is that
     one. A load is the last value stored or loaded there, when nothing between can have changed it, or the phi of what each
     way to its block left there (`left_there`: the size of an array that had to grow first). Two halves
     loaded from beside each other are one load (`load_whole`). What is written to a slot nothing reads is not written;
   - *bits moved around*: shifts and masks that turn a number around, or its bytes, are one instruction
     (`move_bits`): each byte of an `or` is followed to where it came from, so it does not matter in what order it was written. So is the well-known sum
     of masks and shifts that counts the ones of a number where the processor may be asked (`count_ones`), and the ones below the lowest, or a search for
     the lowest or highest one, of a number that is not zero there (`find_bit`);
   - *branches*: what a branch found out answers the compares after it (`answer`): the opposite one, one with its operands
     the other way around, one of the same number with another constant. A compare of a phi has an answer when it has the same one on
     every way to it (`answer_on_ways`): a loop over the chain of a hash bucket goes on only with an index that is one, so what was found needs no test. A branch on a known condition goes one way, and blocks no longer reached are never
     visited, so their code costs nothing.
3. **Clean.** Backward: what nothing uses is dropped, blocks with one way in are joined to the block
   before, empty blocks disappear, and a small `if` that only chooses a value becomes a `select`.
4. **Learn.** What callers can use is noted: that the function only reads what they can see and comes back (`only_reads`), so they still know
   what they loaded before the call; that the function never unwinds (so an `invoke` of it is a
   `call`, and the cleanup only it could reach goes away), and that all it does is to make its result: a small function
   with no loads and stores, that calls only such functions and certainly returns.

When every function is done, `linkonce_odr` and internal functions and variables nothing refers to any more are dropped, before the
passes that come last (numbers packed, arrays filled, stores joined, tail calls),
which is where inlining pays back its cost: they are not generated, written or linked. What only they refer
to goes too. A variable in a section of its own stays, as do all of a COMDAT when one of them does. Most of
what goes is `inline constexpr` constants of headers, which every file that includes them would hold: without
them the objects of 28 of Unreal's files are a third smaller (7.2 MB, now 4.8 MB). A debugger still knows a
dropped constant that is a number: it is described by its value.

Not there yet: the list of functions inlined, and "only reads memory".

Later, and only if the measurements ask: strength reduction. Vectorizing plain
loops is not planned; the target does not count them.

**What it may assume.** Only what LLVM IR promises. A pass that uses a flag (`nuw`, `inbounds`) or drops
one says so. Volatile and atomic accesses are never moved, merged or dropped. Memory whose address
escaped is changed by every call and by any store that could overlap it. What a parameter points at is
never one of the function's own variables, which did not exist yet when it was made.

**Debug information.** An inlined instruction keeps its line and gets an entry that says at which call it was inlined
(`line_here` in `opt_inline.cpp`), and the callee's variables become the caller's, with the same entry. A variable that became values has no place in the frame, and
says that it is optimized out.

**Later stages use this too.** Each function keeps a list of the functions inlined into it, so a store
of machine code can key on everything the code was made from.

**Jumps** (`opt_flow.cpp`). After the rebuild, a block that holds only
phis and a branch on one of them is passed by whoever comes to it with a constant (`opt_jumps`): that is what
`a && b` leaves behind. Several such blocks may follow each other, and the last ways in take the branch along (`decide_before`): several only when each
compares something itself, because then the branch takes the comparison as it is. A phi of
constants whose one use makes another number of it is a phi of those numbers (`compute_before`): a flag that is widened,
compared and negated to mask something.

**Blocks that do the same** (`join_equal` in `opt_flow.cpp`). Two short blocks whose instructions do the same with the same values, and that go on to the
same, become one; a branch that chose between them falls away. A program writes such blocks to say something about one of them (a branch hint on
the way an array grows), and they come out of what is copied into a function twice. It takes 2% of the code out of our own compiler's
largest file. It is done once for each function, in the first round after ways were copied, because each time costs a look at all its values. A block
that stops for a debugger stays as it is.

**Ways that are known** (`opt_thread.cpp`). After cleaning, a block of a few instructions that decides where to go on by
something that is known on the way to it (a phi of constants, a number that says which cleanup it was, a test that was
made before) is copied to the end of the blocks that know, and each goes where it leads. This is what a `return` or
`break` inside a loop leaves: a flag, tested in every round and once more after the loop. It also gives a loop that
tests at its start, as `while` and `for` are written, its test at the end, so that a round makes one jump and not two. (Not before the
first rebuild: while the test is the only way into a round, what it says is known in all of the round, and an array's check of the same index
falls away.) A value that then has two definitions goes through a stack slot, and the rebuild
that follows makes it a value again, with phis where they belong. That may show another such way, so it is done up to three
times. It took `cull` from 1.37 to 1.05 times `-O2`'s time and `hash` from 1.23 to 1.14.

**A number kept twice** (`find_halves` in `opt_clean.cpp`). Two phis that are the same number, one with zeros above it, become one: of 32 and 64 bits the
narrow one stays, and of a byte (or two) and 32 bits the wide one, whose flags then say that it is a byte (`PHI_BYTE`). A lookup in a hash table with small
indexes took a copy in each step for it.

**Tests and small ifs** (`opt_clean.cpp`). Two tests of one number that lead to one place are one test when the numbers
that lead there are one row, going around: `c >= '0' && c <= '9'` is `c - '0' < 10`. An `if` whose sides only make
numbers (two instructions together, no load, division or call; cutting a number off is none) for at most two phis becomes selects. One that chooses the smaller or the larger of two floats does too, which is one
instruction (`minss`), also when one of them is a constant. A side may compare two floats, so `x < low ? low : x < high ? x : high` of three variables,
which chooses one of their addresses, chooses one of their numbers and leaves none in memory. What is made on
a side that was not taken promises nothing, so it loses its `nsw` and `nuw`. Two tests for some
bits of a number, the sign being one, are one too: `(f & 1) || (f & 4)`. A choice whose condition a branch has decided is one of its two values on the way out of the block and in other choices (`on_the_way`), so a flag that is set where a loop is left costs nothing in the loop. A choice that is all that is left of a side is sought
again, so `x < low ? low : x > high ? high : x` has no branch. Two ranges in one condition (`is letter`, either case) are
each one test (`join_tests`), and `a != 0 || b != 0` is one test of `a | b`. A load that both sides of a branch start with is made once, before it
(`load_early`): both ways would have made it, so it cannot fault where neither did.

**Not done: a branch in place of a choice that an address depends on.** A heap or a binary search chooses the next place to read, and with `cmov` the
next load waits for this one; a branch guesses it and reads ahead. clang writes the branch. Measured (Intel Xeon, 2.6 GHz): with `cmov` a heap sort takes
0.5 to 0.8 of clang's time up to 30,000 elements, a search without branches in its source 0.2 to 0.3, and they only get slower than clang's between
1 and 8 million elements (2.1 and 1.2 times at 8 million), where nothing is in the cache.

**Bit-fields.** Fields that are copied one after another from one number to another are copied at once (`join_masks`): a chain of `and` and `or` that takes some
bits of one number and some of another becomes two masks and one `or`, or the number itself when all its bits are taken. So are fields that are
written one after another to one number: one that none of the bits is left of goes, as what was in memory does when a constructor writes every field.
What a bit-field is compared with is moved to where the field is, rather than the field down (`compare_in_place`,
`opt_rebuild.cpp`), and `(x | some) & others` masks first, so that the constants of fields written one after another come
together. A store that another one in its block writes over goes, when nothing between them can read what it wrote (`find_overwritten`,
`opt_clean.cpp`; switched off with `l`), and so does one that is written over at the start of the block its own always goes on to: an array
that grows says how many it has, and then one more. So does a `memset` or a copy of known size: a struct is often filled with zeroes and then set member by member.

**Comparisons with a constant.** A signed comparison of a number with a constant added is one of the number itself, when the addition says that
it does not go over the end (`nsw`): that the last index of an array, `n - 1`, is not negative is `n > 0`. Not for a loop's counter, which would be needed
as it was and as it is next. Two comparisons of one number that make a row of numbers together are one, and need no subtraction if the
row starts with the least number or ends with the most (`row_question`, `opt_fold.cpp`).

**Vectors.** One that is put together from all lanes of another in their order is that one (`put_together`), and a shuffle that only takes lanes
with constants in them is a constant (`constant_lane`). Where `opt_pack` makes a vector of what another was made of, it looks at both again (`fold_vectors`).

**Copies by the C library.** `memcpy`, `memmove` and `memset` with a size that is known, up to 128 bytes (32 for `memmove`), are LLVM's
own from then on (`write_library`, `opt_rebuild.cpp`): those of 1, 2, 4, 8 and 16 bytes become a load and a store, a slot that is copied through
goes away, and the code generator writes the others without a call. A longer one, or one of unknown size, stays a call.

**Other functions of the C library** (`library_flags`, `opt.cpp`). `sqrt`, `fabs` and those of a float are the processor's instruction (`write_math`), as with
clang-cl, which does not keep the `errno` of a negative number either; the root of a float worked out as a double's is a float's. `strlen` and
`wcslen` of a string written in the program, or of one of two, are numbers (`length_of`). `sin`, `pow`, `floor` and the like only
compute (`library_flags`): what is known of memory is known after them, and one that is not used is not called. `memcmp`, `strcmp`, `strlen`,
`strchr` and the like read memory but write none, so what is known of it is known after them too.

**Answers known on the way** also hold for what a phi is given: a pointer that is one thing or null by where the program came from is not
tested for null after that, when a branch before told that it is not. And what is known of a number is known of it with a constant added:
what is 1 is "1 or 2", which is asked as `x - 1 < 2` (`follows`).

**Slots that share a place** (`cg_slots.cpp`). The slots of a function that is copied in are used in its copy alone. The inliner marks where
that begins and ends (`SlotMark`): a store of an undefined value all over the slot, so every pass treats it as what it is, a write, and moves
nothing across it that reads or writes the slot. The code generator makes nothing of a mark, follows which slots are in use at the same time,
and gives those that never are one place in the frame. Three calls that make a string each need room for one. What is stored just before
a slot's end is not stored.

**Joined clean-ups** (`next_clean_up`, `opt_clean.cpp`). A clean-up that goes on to another one, which nothing else leads to, is one with it: one funclet
with one frame and one entry in the tables, as LLVM has it. A destructor is copied into a clean-up only where its object is in one of the function's own slots:
that slot may then be registers. Elsewhere it would only be longer.

**Addresses in clean-ups** (`find_addresses`, `opt_clean.cpp`). The clean-ups of an object that is half made get each member's address from the
object's, rather than from a place in the frame where it was stored as the member was made. Small destructors are copied into
clean-ups too: an object whose address no call is given can be in registers. The body of one that is `noexcept` loses its pads there, as what a
clean-up throws ends the program anyway (the C++ runtime sees to it).

**Copies of what is known** (`write_known`). A copy of up to 64 bytes from where at most six known values are, and nothing else, is as many stores
of those. The processor would wait for the parts of what it is to read whole right after they were stored one by one. What is known in part is known after the copy as well.

**Zeroes.** What `memset` filled with zeroes is remembered (a `Known` of type `T_VOID`, any number of bytes; what is written into it leaves the
parts before and after). A load there is a zero, and a zero is not stored there again (`zero_there`): `T x{}` fills an object, and its
constructor and those of its members often do the same.

**Slots not known elsewhere yet** (`is_local`). A slot whose address is given out is as private as any other until it is: no path may lead from the
first place that gives it out to where the question is asked, which is so when that place comes later in the order of blocks and no loop goes back
over it (`find_loop_ends`).

**Slots known apart** (`is_apart`, `opt_fold.cpp`). An address in a stack slot is never one in another slot or in a variable, so a compare
of the two has an answer, and members at one place of two objects are the same when the objects are. What is known of a slot is kept
past an atomic instruction on another object. A block all of whose ways leave the function by an exception, or end the program
(`find_leaving`, `opt_rebuild.cpp`), may give the slot's address out without its being known to the rest of the function.

**Known over a loop** (`keep_over_loop`, `opt_rebuild.cpp`). What is known of memory before a loop is so in each round, but for what something in the
loop may write. The rounds are not written yet then, so `find_writes` lists what writes beforehand, by block, and the loop's blocks are those with a
way back to its start. An address that is only computed in the loop is known by the object it is in, if that was there before,
and else may be anywhere. A block from which no way comes back, as one with a check that fails and ends the program, is not asked. More than 64 writes, and nothing is known.
The table of a hash map is found once for a lookup and what is done with the element.

**Loaded again after a call** (`pass_call`, `opt_rebuild.cpp`). A number of floating point or a vector that memory is known to hold is loaded again
when a call lies between, though the call does not write it: a register that calls keep has to be saved and restored whole, which is two more trips to
memory than the load. This is so for a call that writes nothing, like `sin`, too. When a loop is entered in between, the value stays in its register, as it is saved once for all rounds.

**The same on both ways** (`one_computation`, `opt_rebuild.cpp`). What each way into a block computes from the same operands is computed
once, where they meet, and needs no phi. When it was the address of a member of a slot, the slot may become values then, so the
function is rebuilt once more. A block that starts with the pad of a handler or a clean-up keeps its phi: nothing else may come before the pad.

**Short loops** (`opt_unroll.cpp`). Before that, a `for` loop whose counter starts, ends and steps by constants, and goes
around at most 16 times, is written out: one copy of its body for each round, when all copies together are small (160
instructions that will still be there, counted without what folds in each copy). The test may be the first half of
`a && b`, and the loop may be left early. Loops inside go first, three deep, so a product of 4x4 matrices has no
loop left. The counter is a constant in each copy, so what was computed from it folds. It took `cull.simd` from 1.31 to
1.03 times `-O2`'s time. A loop that calls a function that was not inlined stays one. A loop whose
number of rounds is only known after the rebuild, as when it is an argument of a function that was copied in, is written out then (`opt_unroll_turned`): its variables
are phis, so each copy gets those, given what the copy before leaves.

**Counters that index** (`opt_widen.cpp`). `a[i]` with an `i` of 32 bits widens it with its sign in every round, because an
address has 64 bits. A counter that may not overflow (`nsw`) is counted in 64 bits instead, with what is a constant or unchanging
distance from it and the compare that ends the loop. What still wants 32 bits takes the lower half, which costs nothing but
where another phi is given it: a counter stays as it is when that would cost as much as it saves.
Where loops inside each other count on one number, as the two in a quicksort do, there is a phi for each place where ways meet.
All of them are widened together, unless one is also given a number from elsewhere, such as from memory.

**What a loop need not repeat** (`opt_hoist.cpp`). Last, on the cleaned code, what gives the same in every round is
computed before the loop, from the innermost loop out. A load moves only when a round cannot end without it (or its
memory is known to be there) and nothing in the loop may write what it reads; a division, only by a constant. A value
kept through a loop takes a register, so an address that a load adds up itself stays (not one of two parts that an index is added to), and so does one cheap step that
not every round takes. Every round means those that go on to another (`Loop::turns`): each call of a loop may leave it by an exception. It took `hash` from 1.29 to 1.14 times `-O2`'s time and `bits.simd` from 1.41 to 1.28.

**One number for an index and its 64 bits.** A loop that looks through a table with an index of 32 bits often keeps it with zeros
above as well, for the addresses. `opt_clean` drops the wide phi when it is the narrow one with zeros above on every way (`find_halves`), and `opt_rebuild` makes the lower half of a number from
the instruction that takes it, if there is one; the generator then has one register for the two (`drop_widening` in `cg_analyze.cpp`).

**Only where it is wanted** (`opt_sink.cpp`). A value whose uses are all behind one block, which only some ways lead to, is computed
there, before the first of them: arithmetic, and a load over which nothing may write. It is not computed for nothing on the other ways, and does not keep a
register until then. Not into a loop, and not when it would keep two values in its place. An address a constant distance
from another (`&Array.Num`) is worked out in each block that needs it, when the other is there anyway.
A comparison that a branch asks, and whose answer other blocks want as a number, is made again in those: next to the branch it is only in the flags.
Where a variable of the thread is (three loads) is found out where it is needed, so it is not kept over a call. With this and what is said above of remainders
and hash buckets, the main bodies of the functions of 173 of Unreal's modules have 0.6% more instructions than `-O2`'s; it was 2.2%.

In a loop, the step of a counter or a pointer goes behind the last use of what it steps from. `*Text++` has the step first, so both were wanted
at once, which took two registers, and a move and a jump at the end of each round.
A test of the counter before its step (`n != 1`, then `n - 1`) asks about the step (`n - 1 != 0`), so that the counter before it is not kept. What a round
makes narrower or wider only for the code after the loop, as the index of the word that `TConstSetBitIterator` stops at, is made there, on each way out.

**One of each constant** (`one_constant`). A module has a constant as often as it was written. `opt_rebuild` uses the first of those that are the same,
so that what is computed from them twice is found: a quaternion was normalized with two divisions of the same numbers.

**Compared again** (`opt_compare.cpp`). A branch whose condition was computed in another block has a comparison of its own again: the
processor's flags do not last that long, and a number kept for it takes a register and a test.
What a round stores and the next one loads from the same place is handed on in a register (`Carried`), when nothing else in the loop
may write there; the store stays. A test that a loop is only entered with is known inside it too. Either can show the rebuild
something new, so it is run once more.

**Two branches for two tests** (`opt_split` in `opt_flow.cpp`). The very last pass undoes what helped the others: a branch on the
`and` or `or` of two compares becomes two branches, because the processor tests and branches in one step and would need three
instructions to join the answers. A way out of a loop that carries values gets a block of its own, so their moves
are not made in every round. Ways from branches to a block whose phis are the same on all of them share one block before it
(`find_shared`): `a.X == b.X && a.Y == b.Y && ...` says "no" in one place, not after each member.

**Loops that do nothing** (`drop_loops` in `opt_flow.cpp`). A loop of one block that only makes numbers nothing else uses goes, when
its counter is sure to reach its end (`comes_to_an_end`): that is what is left of the destructors of an array whose elements need none.

**Index checks.** `i < 0 || i >= count` is two tests widened to an integer and joined; they are joined first (`join_bits`), so there is
one number to branch on. A loop's counter that starts at no less than zero and is only added to is never negative (`counts_up`), which
answers the first of them. That is said of a phi when it is written, so where the counter was still in memory and something
asks for its sign the function is rebuilt once more (`tests_a_counter`). A phi also says the largest it can be when that is a small number: of what it chooses between, or of a counter
by the test that ends its loop (`PHI_MOST_SHIFT`). So `check(Index >= 0 && Index < 3)` in a vector's operator goes where the index is a choice of 0, 1 and 2. Some bits of a number that was cut off and widened again are taken from the number itself (`widen_mask`), and a small number that has a constant added before it is widened is widened first (`widen_first`).

**Addresses worked out once** (`opt_address.cpp`). An instruction can name a variable and a constant distance from it, but
not with an index as well: that address takes an instruction of its own, and one kind of port. Such an address becomes a value, made
before the outermost loop that uses it (for at most eight variables), or before the first of several uses one after the other
with no call between them. So does the address of a `thread_local` variable, which takes three loads to find, with an index or not;
one that is named for a single load or store stays where it is, because the instruction can add the variable's place itself. The value is a `freeze` of the variable, which nothing looks through, so only passes that never ask what an address is of come after it. A
constant distance that an index is added to counts as such an address (`Tables[2][i]`), so the tables of a CRC are read through one register. A
transform multiplication over two arrays took half the time, and `hash` went from 1.14 to 1.01 times `-O2`'s.

**Far from zero** (`ask_distance` in `opt_lanes.cpp`). `x < -c | x > c` on vectors is `|x| > c`: the sign is taken off with one `and`, and
one comparison is left. So is `x >= -c & x <= c`. It took `integrate.simd` from 1.05 to 0.95 times `-O2`'s time on the cloud machine.

**Halves wanted twice** (`opt_lanes.cpp`). `movddup` puts 8 bytes from memory in both halves of a register and is no more than a load.
When a vector of doubles is loaded, and a shuffle takes one half of it twice while something else wants it whole, as the product of two
quaternions does, it is loaded a second time for these shuffles, and each of them reads memory itself. Nothing may write memory in between.

**Counted shifted** (`opt_scale` in `opt_widen.cpp`). A counter that is only wanted shifted by a constant, as the group of a hash table that is
wanted times 16, is counted that way: its steps and masks are shifted too, and what it starts with is shifted once before the loop. So one
register does for the counter and what is made of it. Where a debugger would show the counter it says that the value is not there.

**Fewer at once** (`opt_order.cpp`). A block that wants more numbers and vectors at once than there are registers is put in an order that wants
fewer, because the code generator takes the program's order and would write some to the frame. The inverse of a matrix, written with vectors, wants
19 at once in the program's order and 12 in another. The order is searched from the end of the block, with the eight best tails kept side by side, and
taken when it is at least twice as good. Stores and calls stay in their order and no load moves over one. It is the last pass, and most
functions have no such block.

**Numbers packed** (`opt_pack.cpp`). What is done alike to two doubles or four floats that lie next to each other is done to all of them at
once, as `-O2` does: X and Y of a vector of three doubles are loaded, scaled, added and stored in one register, and Z by itself. It starts from
stores to neighbouring places, those that follow each other most closely first, and from sums of two products (where a block has both, each is tried first,
and the better one is done: the products may be lanes of what is stored, and may be worth packing only together with it), and goes from there to what the
values are made of, as long as that is the same operation, loads of neighbouring places, constants, or one value for all. Anything else is put
together from single numbers. A number that something else wants as well is taken out again. The instructions are counted with and without this, copies of
registers and loads that are part of an operation included, and it is done when there are fewer. The sum in `x - n * (x | n)` costs more by itself, but it
is made of the loads that the product needs too, so what costs little waits for another start in the same block that pays for it.
Nothing between the first and the last of the loads or stores that become one may write or read the same memory.

Packs go from block to block. Blocks are looked at from the last to the first: what one puts together from numbers of another, to store them or to
work on them, is a start in that one, and so are the values it gives to neighbouring phis. Phis are packed when what uses them is, in the hope that each way there makes a pack of
what it gives them, a loop's way back included, and are single again when one does not. One operation on numbers that were not together, and
are not after it, stays four or two: putting them together and taking them apart costs more than it looks. Numbers that are taken from a pack to be put
together in another order take one shuffle. Y and Z of three doubles are not loaded together where X is wanted too, as in a cross product: X and Y may just
have been stored together, and the processor makes a load that needs two stores wait until both are in the cache. This is done when every function is
finished, as in a function that is copied into another single members are easier to follow. A debugger is not told of a number that is in the middle of a vector.

**Several elements at once** (`opt_loops.cpp`). A loop of one block that does the same to one element of an array after the other does it to 16
bytes of them, and to 32 in a round when little is done and there are at most four in a vector: a copy, a fill, bytes made characters of 16 bits
or the other way, a sum, `a[i] = a[i] * k + b[i]`. How often it goes around has to be known when it starts, from a counter or an address
that goes to a limit which stays the same, the limit itself included or not. Everything in it is then a number or address that grows by the same amount in each round, something worked out from elements that lie
next to each other, or a sum of such (also with `&`, `|` or `^`; not of floating-point numbers, whose order matters), or a flag that
a round can only set (`Any |= C > 127`), which is as wide as what it asks about there. Anything else, a call or a second way out
of the loop among it, and it stays as it is. Numbers that are narrower than the widest take the first part of a register.
- *What is asked first*: whether there are enough rounds, and for two arrays that nothing is known of whether they are far enough apart: when both go
  on by the same, by a subtraction and one compare. A "no" goes to the loop as it was, which also does the rounds that are left over.
- *Loads may be some way apart*: a column of a matrix, a field of structs, or backwards (`step != size` in `write_vector`). Each lane is loaded by itself, so this is
  only for numbers as wide as the widest and of 32 bits at least, and where such loads are a third at most of what is done in vectors. What a store might change
  but is one place (`*factor`) is asked about, and then loaded once before the loop. Both are compared with a store as whole ranges.
- *When none are left over*, the way goes on behind the loop. If something after it uses more than its sums and counters, at least one round is left for it.
- It is done when every function is finished, before numbers are packed. LLVM does more: arrays written backwards or in steps, loops with an `if` around a store,
  the smallest or largest, and more rounds in one. In the Unreal modules looked at nearly every loop that it does in vectors is one of those above.

What a function writes its result to (`sret`) is taken to be none of the memory whose address it is passed, nor a variable, as clang has it with `noalias`: an
assignment from a call that reads the variable goes through a temporary (`are_apart`, `opt_join.cpp`; all passes ask that).

A member that is some bytes into its object is in no variable that ends within these bytes (`is_further_on`, `opt_fold.cpp`): the object
would have begun before the variable. So writing `current->count` does not have `current` read again, for a global `current` or a slot whose
address is known elsewhere. The program says that it stays in one object with `inbounds`, which `bytes_before` adds up. For the same reason the address of a member that is
not the first is never null (`never_null`): every loop over a `TArray` asked that of the array's count.

**Stores joined** (`opt_join.cpp`). Constants written to neighbouring places are written by one store: of up to eight bytes, or sixteen
when they are zeroes (an empty string or array is a pointer and two counts) or one half is a number that takes a register of its own. Those
sixteen are loaded from a constant. What is only loaded to be stored next to each other,
as when such a thing is moved, is loaded and stored at once too. Nothing between the first and the last of them may read or write memory that
could be the same. Like the calls at the end this is done when every function is finished: what a part of a wide store wrote would be harder
to follow in a function that this one is copied into.
In the same way `((A ^ X.A) | (B ^ X.B) | (C ^ X.C) | (D ^ X.D)) == 0`, as an `FGuid` is compared, is done with two numbers of 64 bits, also when one side was
loaded before the loop.

**Calls at the end** (`opt_tail.cpp`). A call whose result the function returns, or after which it only returns, is a jump: the
callee returns to the function's caller. Functions that pass a call on, with another argument or to a virtual function, are
two or three instructions then and have no frame. The callee's arguments must fit where the function's own were, both must
return the same way, and no other code may know the address of something in the frame, which is gone by then. A function that handles
exceptions keeps its calls. Where several ways lead to one `return`, those that end in such a call return themselves. This is done when every
function is finished, because it would only be in the way of copying one into another. As with clang, the function that jumped is
not in a call stack.

**Switches and divisions** (`write_switch`, `write_inst`). A switch whose other numbers all go one way is a compare, or none when a number
of one bit is left. A way to a block that is never come to (`unreachable`) is not asked for (`is_never`), and what the branch would have said is
known on the other. Cases that lead to the same place with the same answer are one block (`join_same`, `opt_flow.cpp`), so there is one move for all of
them. A number that a branch showed not to be negative is divided as one without a sign. A division that leaves nothing (`exact`, the
distance of two pointers) is a shift and a product with the inverse of the odd part. What a way that never ran did with a slot is forgotten: the function is rebuilt
once more, and the slot can be values.

## Switching passes off

The optimizer is off unless asked for: `jcc-backend compile --opt`. Each pass has a letter, and
`--no-pass=` leaves out those it names:

| Letter | Without it |
|---|---|
| `i` | no call is replaced by the function's body |
| `p` | stack slots stay in memory |
| `f` | nothing is folded |
| `r` | what was computed before is computed again |
| `l` | what was loaded or stored before is loaded again, and small copies stay calls of `memcpy` |
| `b` | branches on a known condition stay, and blocks are not joined |
| `u` | nothing is learned of whether a function throws |
| `d` | functions and variables nothing refers to stay |
| `t` | loops that test at their start keep doing so |
| `w` | short loops with a known number of rounds are not written out |
| `s` | a counter that is widened with its sign keeps its 32 bits |
| `a` | the address of a variable is worked out at each use with an index, and that of a `thread_local` one at each use |
| `h` | what does not change in a loop is computed in every round, and what a round stores is loaded in the next |
| `c` | a call at the end of a function returns to it |
| `m` | stores next to each other stay apart |
| `n` | what only some ways need is computed on all of them |
| `k` | what a comparison gave is kept for the branches of other blocks that need it |
| `v` | half of a vector that is wanted twice over is taken from the register that has the vector |
| `q` | what is done alike to numbers next to each other is done to one after the other |
| `e` | a loop does one element after the other |
| `j` | a jump to a block that only jumps on, or whose branch is decided by where one comes from, stays, and so does a branch on two tests joined by `and` or `or` |

Changes the passes make count against `--opt-limit=N`. With a limit the optimizer stops changing things after
the Nth, so a fault is bisected to the change that causes it. `jcc-backend opt module.ll -o out.ll`
writes the optimized module as LLVM IR, so LLVM or the interpreter can run what our passes made
without our code generator, and a fault can be placed on one side or the other. After it, `ir_verify_flow` has
checked that every value is made before it is used on every way there (`--opt-check` for `compile`).

The files: `opt.cpp` (the order, what is known of functions, what is dropped), `opt_inline.cpp`, `opt_rebuild.cpp`,
`opt_fold.cpp`, `opt_vector.cpp`, `opt_unroll.cpp`, `opt_flow.cpp`, `opt_thread.cpp`, `opt_widen.cpp`, `opt_hoist.cpp`, `opt_sink.cpp`, `opt_address.cpp`, `opt_compare.cpp`, `opt_lanes.cpp`, `opt_loops.cpp`, `opt_order.cpp`, `opt_pack.cpp`, `opt_clean.cpp`, `opt_join.cpp`, `opt_tail.cpp`; `opt_body.h` is what they share. `tests/backend/opt_test.py` runs the small
modules made for each pass, with each pass off and with several limits.

## Variables for the debugger

A variable that becomes a value has no slot a debugger could read. So where the module has debug information, a function's code has
notes beside it (`DebugNote`): from this instruction on, this variable, or these bytes of it, is that value. `opt_rebuild`
makes them, where it takes a store away and where it makes a phi. Every pass after it writes new code by copying, and says of each
instruction which one it is a copy of (`Body::from`); at its end `carry_over` goes through both once and takes the notes along. A
note whose value is gone, or is in the new code several times and not in the note's own block, says that the variable is not
known from there on. So do the notes of code that is gone, in what comes after it.
  A loop's test that `opt_thread` copies to its ends leaves the variables' values in slots, so it writes notes of what the slot
  has (`NOTE_IN_SLOT`), and the `opt_rebuild` after it, which turns the slots into values, writes the value there.

- **No pass may look at a note** to decide anything: the code must be the same with and without debug information, and
  `debug_info_test.py` compares it.
- **A pass that copies code calls `carry_over`**, with the map from old values to new ones. One that changes a value in
  place, so that it is another number, makes it a new one or forgets its notes (`forget_notes`).
- When in doubt a variable is not known. `variable_test.py` finds what is shown and wrong, and fails when far fewer are known than now (`--placed`).

Of the variables in 50 of our own source files 77% have a place somewhere; of LLVM's at `-O2`, 69%. It takes 40%
more time to optimize and generate the code, 28% more for all of the backend, and makes objects a third larger.

## The code generator

It stays one pass ([codegen.md](codegen.md)). What optimized code needs of it:

| Work | Why | Yardstick |
|---|---|---|
| Vector masks in registers; compares, selects, inserts, shuffles, conversions, min/max as SSE instructions; a loop's constants in registers. Done: [codegen.md](codegen.md#vectors) | it was up to 20 times on the `.simd` kernels | `ours-on-O2`, `.simd` rows |
| Function arguments in registers | a parameter is stored in its slot and loaded at each use; after inlining that is most small functions' memory traffic | `ours-on-O2`, `ue-core` `calls` |
| Values of several blocks in caller-saved registers when no call is in their way | only callee-saved ones are given out today, 8 general and 10 vector | `ours-on-O2`, scalar rows |
| Phi and its next value in one register | a move each time round a loop | the same |
| Loads folded into the instruction that uses them, constants into operands | size and speed | the same, and code size |

## Gates

1. Every backend suite passes with all passes on, and with each pass off in turn; the interpreter gives
   the same answers on the module before and after the passes. No program in the baselines is lost.
2. An hour of fuzzing with the passes on finds no difference.
3. `data` and `ue-core` are measured against the target. (Decided 2026-12-24: the merge into `main` does not wait for it.)
4. Compiling stays at least ten times cheaper than LLVM `-O2` (`tools/backend/compare_cost.py`).
5. The whole editor, built with the passes on, passes the tests it passes without them.
