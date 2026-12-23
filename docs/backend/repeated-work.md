# Repeated work

An editor build compiles many functions more than once: every file that uses an inline function or a
template's instance makes its own copy, and the linker keeps one. This page says how much of the
build that is, what has been done about it, and what a store of compiled functions would need.

The numbers are from 2,488 unity files put together from the editor's sources, compiled without debug
information on a 4-core Linux machine, each from the image of its shared PCH.

## How much repeats

| Functions | Count | Share of the time to generate them |
|---|---|---|
| All | 9.60 M | 100% |
| That other files may have too (`linkonce_odr`) | 9.05 M | 73% |
| ... of which the body and every template argument come from the PCH | 5.44 M | 39% |
| The first of each name | 4.13 M | 41% |
| The first of each name and PCH, of those that come only from a PCH | 1.77 M | 16% |

So of the functions that come only from a PCH, two in three were already compiled by another file that
uses the same PCH. Of the rest, few repeat: leaving out all of their repeats would save 6%.

The shares were measured before the change below, which made everything around them faster.

## Done: declarations gone over once

Half of the frontend's time was not the functions but searching all of the PCH's declarations again
and again. That is gone ([frontend.md](../frontend.md#precompiled-headers),
[speed-decisions.md](../speed-decisions.md#a-pchs-declarations-gone-over-once)), and the frontend's
output did not change.

A clean editor build with our backend and no debug information, on a Core i9-12900HK (14 cores,
20 threads, 64 GB, 20 jobs), two builds of each compiler, taken in turns:

| | Wall time | CPU time of compiles | CPU time of links |
|---|---|---|---|
| Before | 415 s, 423 s | 5,755 s, 5,704 s | 354 s, 361 s |
| After | 307 s, 306 s | 3,720 s, 3,704 s | 354 s, 349 s |

## Not built: a store of functions

A file would leave the functions that come only from its PCH in a store beside the PCH's image, and
later files would take them from there. What that can save was measured by leaving out of 63 files
the functions that a file earlier in the build (24 compiles at once) would have stored:

| | Frontend CPU | Type checking and code generation |
|---|---|---|
| Now | 40.1 s | 31.3 s |
| Without what an earlier file of a clean build stored | 31.2 s | 23.3 s |
| Without what any other file stored (one file built again) | 31.0 s | 23.2 s |

That is 22%, and the most it can be: looking a function up, copying it, and noting what it calls are
not counted.

**When a stored function is the wrong one.** Of the 1.77 M functions, 31 differed between files with the
same PCH. The ones looked at had three causes, and a store would have to refuse a function that has
any of them:

- **A class the PCH only declares, completed by the file.** `TObjectPtr<UHLODLayer>`'s assignment calls
  `FObjectPtr::operator=(UObject*)` where the class is complete and `operator=(void*)` where it is not.
- **A `thread_local` variable the file defines.** Its uses then make sure it has been initialised first.
- **A name from an unnamed namespace,** which carries the file's own number.

A file can also change what a function of the PCH means by declaring an overload, a specialization or
an explicit instantiation after it. No case was found, so a store would need a mode that generates every
function it takes and compares the two, run over all of the files above.

**What a stored function has to carry.** Its text, with the names that are numbered in the module
(`@.str.N`, `lambda.N`, `static.end.N`) as places to fill in; and, in order, what generating it asked of
the module: the names it uses, the functions it wants made, strings, tables of virtual functions,
intrinsics. Given back at the same place in the same order, the module is the same bytes as without
the store, which is what makes the comparison possible.

## Not built: the module handed over in memory

The frontend writes a module as LLVM IR text and our backend reads it. On 20 of the files, 207 MB of text,
reading takes 1.2 s and writing about 3% of the frontend's 18 to 22 s. So handing over the tables
instead can save less than 10%, and about 1,200 places in the generator write text.
