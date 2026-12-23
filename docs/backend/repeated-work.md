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

## Done: files compiled twice, and processes

A clean editor build with our backend and no debug information, on a Core i9-12900HK (14 cores,
20 threads, 64 GB, 20 jobs), each change on top of the ones above it:

| | Wall time | CPU: our compiles | CPU: ISPC | CPU: links |
|---|---|---|---|---|
| Before | 415 s, 423 s | 4,700 s | 950 s | 357 s |
| Declarations gone over once | 307 s, 306 s | 2,665 s | 950 s | 351 s |
| No file left to clang-cl (one was; one run, profiled) | 273 s | 2,631 s | 947 s | 348 s |
| [ISPC's headers](../build-scheduler.md#ispc-files-compiled-once) at `-O0`, 8 of 45 files compiled once; programs share a console | 263 s, 266 s | 2,643 s | 790 s | 345 s |
| One [compiler process per job](../build-scheduler.md#workers) | 224 s, 223 s | 2,525 s | 778 s | 306 s |
| All 45 ISPC files compiled once | 208 s, 206 s | 2,524 s | 506 s | 304 s |

("Before" has the compiles' time as the difference of all compiles' and ISPC's.) What each made was compared: the ISPC
files are the same byte for byte, and so are 1,797 of the 1,798 objects; the other has `__TIME__` in it. UBT finds
nothing out of date after any of them, and the editor starts, quits and passes its 426 smoke tests.

The processes matter because other programs react to each one that starts. During the build, in CPU time:

| | Two processes for each file | One for each job |
|---|---|---|
| Virus scanner | 313 s | 112 s |
| Windows' management service and its provider host (WMI) | 506 s | 270 s |

What is left: our compiles are three quarters of the build's CPU time, and type checking with code generation is two
thirds of that. No job is ever idle until the last seconds.

## One file edited

The same editor and machine, from UBT's start to its end, without debug information:

| Edit | Wall time |
|---|---|
| A file in a small module | 4.2 to 4.8 s |
| A 237 KB file of the Engine module, the first time (UBT's adaptive unity compiles the rest of its unity file too) | 9.0 to 9.5 s |
| The same file again | 6.6 to 7.1 s |

About 3.5 s of each is UBT before its first action, up to 2 s of that in its makefile check, where it waits for `git status`. The Engine module's
compile and link take 0.7 to 1.4 s and 1.5 s.

## Not built: import libraries written by ucc-build

965 of the 2,108 processes a clean build still starts write import libraries. They take 61 s of 20 jobs' time together, so at
most 3 s of the build, and no link waited for one: each still had 26 s or more to wait for a free job. In a small module's edit it
takes 0.02 s, beside the link. The 966 links take 390 s.

## Not built: memory kept between a worker's compiles

A worker gives all of a compile's memory back and gets it again, zeroed, for the next. Keeping up to 32 MB of each arena made
the objects the same and the build no faster:

| | Given back | Kept |
|---|---|---|
| Wall time | 206 s, 205 s | 209 s, 208 s |
| Workers' CPU time, user | 2,196 s, 2,199 s | 2,197 s, 2,203 s |
| Workers' CPU time, system | 318 s, 319 s | 277 s, 275 s |
| Working set of all workers, peak | 6.5 GB, 6.8 GB | 15.7 GB, 16.0 GB |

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
