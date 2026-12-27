# Coroutines

LLVM IR has a C++20 coroutine as one function, marked `presplitcoroutine`, whose `llvm.coro.*` calls say
where its frame is allocated and where it suspends. LLVM's passes CoroEarly, CoroSplit and CoroCleanup make
ordinary functions of it; `coro_lower` (`src/backend/coro.cpp`) does the same over [our IR](ir.md), before code is
generated and without optimizing. The code generator then sees nothing of coroutines. A module that names no
`llvm.coro.*` function costs one look over its symbols.

A coroutine `f` becomes four functions:

| Function | What it is |
|---|---|
| `f` | The ramp: the coroutine from its start to the first suspension, then what follows `llvm.coro.end` |
| `f.resume(frame)` | Goes on from the suspend point the frame names |
| `f.destroy(frame)` | Goes on from there to destroy what is alive, and frees the frame |
| `f.cleanup(frame)` | `f.destroy` without freeing. LLVM's objects have it for frames that are not allocated; nothing of ours uses it yet |

The last three have internal linkage and are in the coroutine's COMDAT, if it is in one. Each part is written by
going over the blocks it can reach, so none has code of the others in it.

## The frame

| Offset | What |
|---|---|
| 0 | the address of `f.resume`; null at the final suspend point, which is what `done()` asks |
| 8 | the address of `f.destroy` |
| 16, rounded up to its alignment | the promise |
| after it | the number of the suspend point (32 bits), then variables and values, in the order of the function |

The first three rows are fixed: `coroutine_handle` and objects compiled by LLVM rely on them (`backend-cases --mixed`
tests that). The rest is known only to the four functions.

- **Variables** (stack slots) are in the frame, except:
  - one used after `llvm.coro.end`, which holds the object to return: the frame may be freed by then;
  - one used only between an `llvm.coro.save` and its suspend: it is part of the call of `await_suspend`, after which
    the coroutine may already be running on another thread, or be destroyed;
  - the object of a `catch`, which the C++ runtime puts in the function's own stack frame.
- **Values** are in the frame only when a suspension can come between where one is made and where it is used. They are
  written when they are made and read where they are used after a suspension.
- What is used before the frame is made (the parameters' slots) is on the stack until then, and copied.
- **Alignment.** The frame's memory is taken to be aligned to 16 bytes, what `operator new` gives. A variable that
  asks for more has room to be aligned in and its address is rounded up when it is taken (LLVM leaves it unaligned). A
  promise that asks for more is at the offset its alignment gives and no better aligned than the frame, as with
  LLVM.

## Symmetric transfer

When `await_suspend` returns a handle, the coroutine it names is resumed in place of this one. In `f.resume`,
`f.destroy` and `f.cleanup` that is a jump: a call that resumes a coroutine (`llvm.coro.resume`, or
`llvm.coro.await.suspend.handle`) with nothing between it and the return of the suspended coroutine is made a `musttail`
call. So a chain of any length takes no stack. The ramp makes an ordinary call, as it has a value to return.

## Exceptions

Exception pads are copied like other instructions, so each part has the handlers of the code it holds. An
`llvm.coro.end` on the way an exception leaves by marks the coroutine as done, and in the resumed parts leaves the function
from its `cleanuppad`. In the ramp it does nothing, and that cleanup is run for nothing; LLVM takes it out even at `-O0`. The
tests that compare our objects with LLVM's (`tools/backend/compare_objects.py`) therefore have LLVM leave coroutines
unsimplified. Handlers themselves are the code
generator's ([codegen.md](codegen.md#exceptions)).

## Limits

These are errors that name the function; none is written by our frontend, or by clang before optimization:

- a suspend whose result is not what the `switch` right after it is on (clang's optimizer turns some into a compare);
- the `retcon` and `async` forms, and `llvm.coro.*` calls not listed in `CORO_NAMES`;
- a variable whose size is not a constant (LLVM refuses it too), a `byval` parameter or a token used after a suspension,
  a variable used both after `llvm.coro.end` and after a suspension, the address of a label in a coroutine.

The allocation of a frame is never elided: LLVM at `-O2` puts some coroutines' frames in their caller's.

## Tests

- The recorded modules with a coroutine in `tests/ir/cases`, in every `backend-cases` run, whole and `--mixed`, compiled
  by us, by our interpreter, and by LLVM from our print of the split module (`printed-O2`), which has LLVM check that
  the pads are valid.
- `tests/backend/codegen/coroutines.ll` has what the frontend does not write; `coroutine_chain.ll` makes a million
  transfers.
- `jcc-backend print --split-coroutines module.ll -o out.ll` shows what the pass makes.
