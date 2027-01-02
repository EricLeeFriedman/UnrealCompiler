# Build-speed decisions

Every choice we make to build Unreal Engine faster is written down here: what it does, when it is
on, how to turn it off, and what it could cost in correctness, behaviour or binary size. When a
build misbehaves or a binary grows, this is the list of things to switch off first.

**The rule.** A change that makes builds faster by doing something a plain compile would not
(skipping work, sharing work between compiles, generating different code, or relying on how Unreal
is built) adds or updates an entry here in the same pull request. An entry needs all six fields. A
choice with no way to turn it off says so, and says why that is safe.

**Finding a culprit.** Turn off the entries marked *changes the objects* one at a time, cheapest
first, and rebuild. Entries marked *output-neutral* have a check that proves the objects are the
same bytes with and without them; run that check before suspecting them.

## Entry form

```
### <name>
- **What it does:**
- **When it is on:**
- **Turn it off:**
- **Effect on the output:** output-neutral (and the check that proves it) | changes the objects (how)
- **Risks:** correctness / behaviour / binary size
- **Measured:** the saving, where, and the doc or pull request with the numbers
```

## In the build today

### Our frontend in place of clang-cl's, with clang-cl as the fallback
- **What it does:** each C or C++ compile runs our frontend and then our own backend or the LLVM step
  ([below](#our-own-backend-in-place-of-llvm)). A compile our frontend cannot finish (an error, a function or initializer left out, a module LLVM rejects,
  a crash, or the time limit) is compiled by clang-cl instead.
- **When it is on:** `frontend = 1` in `jcc.cfg` (the package's default).
- **Turn it off:** `JCC_FRONTEND=0` for one build, or `frontend = 0`.
- **Effect on the output:** changes the objects (our code generation, not clang's).
- **Risks:** correctness: any frontend miscompile. One link can hold objects from both frontends,
  so they must agree on names, layouts and inline functions; `tools/ir/compare_suite_*.py` check
  that. Behaviour: a fallback hides a frontend gap unless `frontend.log` is read. Binary size: not
  compared build-wide yet.
- **Measured:** [full-build.md](full-build.md), [benchmark-headline.md](benchmark-headline.md).

### Frontend time limit
- **What it does:** a compile whose frontend and LLVM step pass 600 s of processor time (or four
  times that on the clock) is stopped and compiled by clang-cl.
- **When it is on:** always on the frontend route.
- **Turn it off:** raise `frontend_timeout_s` in `jcc.cfg`.
- **Effect on the output:** changes which compiler made an object, never the object our frontend
  would have made.
- **Risks:** behaviour: on a slow or overloaded machine more files fall back, so two machines can
  build different mixes of objects from the same source.
- **Measured:** [build-scheduler.md](build-scheduler.md).

### Precompiled header image
- **What it does:** a PCH create writes an image of our frontend's state after the header. A
  compile whose first forced include is that header maps the image and skips preprocessing and
  parsing it.
- **When it is on:** by default on the frontend route, on the machine that made the image and
  on remote agents, which read it from that machine.
- **Turn it off:** `pch_image = 0` in `jcc.cfg`, or `JCC_NO_PCH_IMAGE=1`.
- **Effect on the output:** output-neutral. A compile's module is the same bytes with the image
  as without (checked on 179 sampled editor unity files).
- **Risks:** correctness: an image used for a compile it does not fit (other predefines, packing,
  language, working folder, compiler build, or `__DATE__`/`__TIME__` in the header). Each of these
  is checked and falls back to text; a missed condition would be a silent wrong parse. Disk: over
  3 GB for an editor build. After a package upgrade the images are the old build's: jcc-build,
  and otherwise the first compile that finds one, makes each again from the arguments the `.pch`
  lists, from the headers as they are then; a header changed without UBT compiling the PCH again
  would be read as changed, which a compile reading it as text does too.
- **Measured:** preprocessing and parsing 119 s to 28 s on the 179 files
  ([build-scheduler.md](build-scheduler.md)).

### A PCH's declarations gone over once
- **What it does:** when the precompiled header image is made, the frontend goes over the header's
  declarations as a compile does and lists in the image those that give a module something just by
  being there (a variable it defines, a function other object files can call, an exported class). A
  compile that starts from the image goes over the listed ones, and those its own source adds to,
  not over all: 6,400 of 395,000 for the largest shared PCH.
  The image also lists the header's using-directives and lambdas, and which of a few
  `__attribute__` words it writes, which sema otherwise looks for in every token and expression.
- **When it is on:** in every compile that uses a precompiled header image; with debug information,
  only where the PCH's object describes the header's types (`pch_debug_info = 1`, the default).
- **Turn it off:** with the image: `pch_image = 0` in `jcc.cfg`, or `JCC_NO_PCH_IMAGE=1`.
- **Effect on the output:** output-neutral. On 2,488 unity files put together from the
  editor's sources, each module is the same bytes as from the compiler without this, and on a sample of 42
  without the image too. `sema.pch` checks a small prefix with each such case. With debug information the
  code is the same, and the debug information leaves out template instances that only a declaration of the
  header names and nothing in the compile uses (`TFunction<EMenuPlacement()>`, about 1 class in 100), as
  clang-cl's does. A compile that uses one describes it.
- **Risks:** correctness: a declaration of the header that gives nothing on its own, but does in a
  compile whose source adds to it in a way not looked for, would be missing from the object, which
  the link reports as an unresolved symbol. The ways looked for are the same name declared again in
  the same scope, and a member of the class defined ([frontend.md](frontend.md#precompiled-headers)).
- **Measured:** with the searches of all declarations that sema no longer repeats
  ([frontend.md](frontend.md#precompiled-headers)), which need no switch as they only look things up faster:
  type checking and code generation of all 2,488 files 2,076 s to 1,407 s, and the whole frontend 2,466 s to
  1,768 s (summed over the files, four at a time on 4 cores at 2.1 GHz, no debug information). Small files
  gain the most: on every 40th file the frontend's CPU time went from 76 s to 46 s. With debug information,
  the header's types described by the PCH's object, 31 files went from 44.4 s to 36.2 s.

### A PCH's debug types described once
- **What it does:** the PCH's object describes every class the header defines, and compiles that
  use the PCH only declare them (`-fpch-debuginfo` for clang-cl, the same in ours).
- **When it is on:** `pch_debug_info = 1` (the package's default), in builds with debug info.
- **Turn it off:** take `pch_debug_info` out of `jcc.cfg` (`install-toolchain.ps1 -NoPchDebugInfo`).
- **Effect on the output:** changes the objects (debug sections only; code is the same).
- **Risks:** behaviour: the debugger shows a type as incomplete if the PCH's object is not in the
  link. Correctness of the program: none. Binary size: objects and PDB input get smaller.
- **Measured:** [driver.md](driver.md), [build-scheduler.md](build-scheduler.md).

### Calls that cannot throw are plain calls
- **What it does:** under `/EHsc`, a call to a function declared `noexcept`, to a destructor, or
  to a C function gets no exception edge, as clang-cl does. Fewer edges is less work for the
  LLVM step.
- **When it is on:** always.
- **Turn it off:** no switch. It is the language's rule for `noexcept` and clang-cl's for the
  rest, and the same objects come from clang-cl.
- **Effect on the output:** changes the objects (fewer cleanup paths).
- **Risks:** correctness: a C function that does throw (a callback into C++ that throws through C
  code) skips the destructors of the frames it passes, exactly as with clang-cl and MSVC `/EHsc`.
  Binary size: smaller.
- **Measured:** about 13% fewer exception edges and 15% of LLVM time on five editor unity files
  (issue #705).

### Virtual calls on final classes and functions are direct
- **What it does:** a call of a virtual function declared `final`, or on an object whose class is
  `final`, calls the function itself and not through the table, as MSVC and clang do.
- **When it is on:** always.
- **Turn it off:** no switch; it matches both reference compilers.
- **Effect on the output:** changes the objects.
- **Risks:** correctness: a direct call needs the function's definition at link time where a
  table call did not, which once exposed a missing definition in a link. Behaviour: none known.
- **Measured:** not measured on its own.

### Our compiler built from a recorded profile
- **What it does:** the published `jcc.exe` is built twice: once to record which of its code runs while it compiles files of
  this repository, then again with clang laying out and inlining the code by that record (`tools/bench/pgo.py`).
- **When it is on:** in every published package. `build.py` alone does not do it.
- **Turn it off:** build with `python build.py --config release --lto`; nothing in a package can switch it.
- **Effect on the output:** output-neutral: the same source, so the same modules and objects. The modules of 14 Unreal Engine
  unity files and the objects of 36 were compared with and without it, and the package's job runs all tests on the profiled programs.
- **Risks:** correctness: undefined behaviour in our own code can show itself with other inlining, as with any change of compiler flags.
  Behaviour: two builds of one commit can differ in their machine code, because the counts of parallel runs differ a little.
  Binary size: only of the compiler itself, not of what it builds.
- **Measured:** 7% less processor time in the frontend and 6% in the optimizer and code generator, on engine files it was not
  trained on ([full-build.md](full-build.md#the-compiler-the-timings-are-measured-with)).

### The LLVM step's flags
- **What it does:** the module is compiled at `-O2` for the build's `/Ox`, for SSE 4.2 (Unreal's
  minimum) plus the instruction sets the compile asks for, with each function and variable in its
  own section. `__forceinline` and `noinline` are passed on as clang-cl passes them.
- **When it is on:** always on the frontend route.
- **Turn it off:** `JCC_FRONTEND=0` gives clang-cl's own flags from UBT.
- **Effect on the output:** changes the objects.
- **Risks:** correctness: code that needs an instruction set UBT asks for and we do not pass on
  fails in the LLVM step (seen once with `_tpause`). Binary size: own-section functions let the
  linker drop what is unused.
- **Measured:** [full-build.md](full-build.md).

### Build order, job count and the memory brake (`jcc-build`)
- **What it does:** runs every action of the build from one scheduler: costliest chain first,
  from the last build's times or from the size of each module, with a brake on memory: nothing new starts while 90% of
  physical memory is in use, or 90% of what Windows can promise programs (physical memory and page file) is promised.
- **When it is on:** builds run through `jcc-build`, and CMake's through `jcc-ninja` ([ninja.md](ninja.md)).
- **Turn it off:** `JCC_BUILD_DISABLE=1` gives UBT's own executor; for CMake, `CMAKE_MAKE_PROGRAM` set to Ninja.
- **Effect on the output:** output-neutral: the same commands run, in another order
  (`compare_with_ubt.py`).
- **Risks:** correctness: a missing dependency between two actions shows up as a race here where
  UBT's order happened to hide it. Behaviour and binary size: none.
- **Measured:** [build-scheduler.md](build-scheduler.md).

### ISPC files compiled once (`jcc-build`)
- **What it does:** UBT compiles each `.ispc` file twice, for its header and for its objects. One run
  writes both; the action for the objects only gives them a new time. Where the two runs stay apart,
  the header's gets `-O0`.
- **When it is on:** builds run through `jcc-build`: one run in builds of 500 actions or more without
  agents, `-O0` in the others.
- **Turn it off:** `jcc-build --no-ispc-once`, or `JCC_BUILD_DISABLE=1` for UBT's own executor.
- **Effect on the output:** output-neutral: the objects come from UBT's own arguments, and ISPC's
  headers do not depend on the optimisation level (45 of 45 the same).
- **Risks:** correctness: a header that did depend on it would be the one the objects were made with.
  Behaviour: a module's C++ files start after its ISPC objects. Binary size: none.
- **Measured:** [build-scheduler.md](build-scheduler.md#ispc-files-compiled-once).

### Adaptive job count (`jcc-build`)
- **What it does:** starts more actions than one per physical core while the machine's CPU is less
  than 100% busy and memory is 10 points or more short of the memory brake, up to two per logical
  core, and closes slots again when memory gets close
  ([build-scheduler.md](build-scheduler.md#adaptive-job-count)).
- **When it is on:** builds through `jcc-build` without `--jobs`, and through `jcc-ninja` without `-j`.
- **Turn it off:** `--jobs <n>` (`-j <n>`; fixed count), or `--max-jobs` no higher than `--jobs`; through
  UBT, `JCC_BUILD_ARGS=--jobs <n>`.
- **Effect on the output:** output-neutral: the same commands, only started at other times.
- **Risks:** correctness: the same as more jobs (a missing dependency shows up as a race sooner).
  Behaviour: more memory in use at once; a large file can still start in a slot above the floor
  when no earlier build measured it, and the memory brake is then what holds the rest back. The
  machine is busier, which affects anyone using it while it builds. Binary size: none.
- **Measured:** not yet on a full build: the one data point is 20 fixed jobs on a 14-core,
  20-thread machine, 7% faster than 14 ([build-scheduler.md](build-scheduler.md)).

### Checking only source files
- **What it does:** the error and warning checks of a compile look at declarations and bodies written in source files
  (the file compiled, whatever its name, and `.cpp`, `.c`, `.cc`, `.cxx`, `.cp`, `.c++` files), not in headers.
  A function a header's macro writes where a source file uses it counts as the source file's.
  What a declaration alone shows to be wrong (a member declared twice, an `override` that overrides nothing, a pointer to a
  reference) is looked for in the program's own headers too, but not in system headers (`/imsvc`, `/external:I`, `-isystem`).
  What comes from a precompiled header's image is not checked in the compiles that use it: the compile that makes
  the header checks it, once.
  The instances of a header's templates (a precompiled one's too) that the source file's code asks for are looked at for
  errors, not for warnings.
  A `static_assert` in a header is always evaluated; one that is true is not looked at for other mistakes.
- **When it is on:** every compile of ours through `jcc.exe`.
- **Turn it off:** `JCC_CHECK=all` checks headers too. (`JCC_CHECK=off` checks nothing.)
- **Effect on the output:** output-neutral: it only decides which messages are given.
- **Risks:** an error or warning in a header's code that code generation does not meet is not reported, nor is a warning
  in a header template's instance. Nor is a wrong declaration in a system header. A plain `clang-cl` compile reports it.
- **Measured:** 24 of the engine's unity files with their precompiled headers, processor time on a 4-core machine: the
  checks take 2.3 s beside 24 s for the rest of the frontend. They took 9.5 s when they went over the precompiled
  headers' declarations too.

### Warnings told by our own frontend
- **What it does:** a file in which our checks find warnings and no error keeps our object, and `jcc.exe` writes the warnings itself.
  clang-cl used to compile such a file a second time to tell them.
- **When it is on:** every compile of ours through `jcc.exe`, unless a warning found is an error (`-Werror`, `/WX`, `-Werror=<name>`,
  `#pragma clang diagnostic error`). Those files, and those with an error, still go to clang-cl, so a wrong message of ours cannot stop
  a build; what both compilers find is told in our words ([frontend.md](frontend.md#diagnostics)).
- **Turn it off:** `JCC_FRONTEND=0` gives a compile, and all its messages, to clang-cl. (`JCC_CHECK=off` checks nothing and tells nothing.)
- **Effect on the output:** the object is ours in place of clang-cl's, as for every file without a warning.
- **Risks:** a warning clang-cl has and we do not is not told: those in the bodies of a header's functions (see the entry above) and
  the kinds we do not look for yet. Before, a file showed them only when we happened to find another warning in it. A false warning is
  shown, where clang-cl used to drop it. The words differ from clang's.
- **Measured:** 520 engine files with `-Wall -Wextra` (the engine's own flags turn most of it off, and `-Werror` on): 89 have a warning of ours,
  so 17% were compiled twice. In 60 files compared with clang 20.1.8, all 314 of ours are clang's too, on the same line under the same
  name. clang has 59 more in those source files, nearly all unused variables of class type, unused lambda captures and members left
  out of a list, and about 1,000 places in headers.
  Checking with a real project's warning flags against none, on 20 engine files: 0.6% more instructions, and 0.2% once
  `-Wshadow` alone counted no names (it only asks which variables a handler declares, and asks when something was said).

## Off by default

### Each inline function once per DLL (`--share-inline`)
- **What it does:** in a link with at least three of our compiles, each inline function of ten
  lines or more that three or more modules define is generated in two owner modules
  (`weak_odr`) and kept only for inlining elsewhere (`available_externally`).
- **When it is on:** only when asked: `JCC_BUILD_ARGS=--share-inline`, or `plan --share-inline`.
  Not with remote agents.
- **Turn it off:** leave the option out.
- **Effect on the output:** changes the objects (which objects hold each shared function). The
  optimized bodies are the same (5,288 of 5,288 identical on one module).
- **Risks:** correctness: if an owner's LLVM step fails or the owner falls back to clang-cl, the
  function could be defined nowhere; two owners and a retry guard this, and a link error is how a
  miss shows. Where two modules hold different bodies under one name (different macros or
  packing), the owner's body wins for the whole DLL, where the linker would also have picked one.
  Behaviour: none expected. Binary size: none expected in the DLL; objects are smaller.
- **Measured:** LLVM CPU -14.1% over the whole compile suite ([full-build.md](full-build.md)).

### Shared functions declared outside their owner (`--share-declare-over N`, `--share-profile`)
- **What it does:** on top of sharing, modules that are not an owner only declare the larger
  shared functions (by line count, or by a profile of what LLVM inlined in a tenth of the DLL's
  modules), so LLVM neither optimizes nor generates them there.
- **When it is on:** only when asked.
- **Turn it off:** leave the options out; delete `share/*.profile.json` to drop a profile.
- **Effect on the output:** changes the objects and the generated code.
- **Risks:** behaviour: lost inlining makes the program slower (at 100 lines, 2,141 call sites in
  40 files of one module stopped being inlined; with the profile, 38 of 4,852). A stale profile can
  cost inlining, never a link. Correctness: as for sharing. Binary size: can shrink.
- **Measured:** LLVM CPU -19% to -23% on two modules ([full-build.md](full-build.md)).

### Empty objects in place of clang-cl PCH creates (`--stub-pch`)
- **What it does:** our compiles never read clang-cl's `.pch`, so each create is replaced by an
  empty object where the link needs nothing from it.
- **When it is on:** only when asked (`plan --stub-pch`).
- **Turn it off:** leave the option out.
- **Effect on the output:** changes one object per PCH; the linked DLL should hold the same
  definitions.
- **Risks:** correctness: a symbol only the PCH's object defined would go missing; the plan
  refuses when the old object defines anything outside a COMDAT or exports into a link with no
  compile of ours, and checks every exported name before the link. A compile that falls back to
  clang-cl reads the header as text and is slower.
- **Measured:** about 358 of 10,254 CPU seconds on one clean editor build
  ([full-build.md](full-build.md)).

## Our own backend

Expected entries, none built yet: each unique function compiled once per build, machine code stored
with the shared PCH image, cold code compiled without optimization, a fast path for UHT-generated
files, per-module optimization tiers from UBT's settings, and functions of one module compiled on
several threads.

### One compiler process for many compiles (workers, `jcc-build`)
- **What it does:** `jcc-build` keeps one process of our compiler per job and gives it one compile after another, in place of two
  processes for each file.
- **When it is on:** builds with our own backend (`backend` in `jcc.cfg`, or `JCC_BACKEND`) through `jcc-build` or `jcc-ninja`, with at least 100 compiles of ours and no agents.
- **Turn it off:** `jcc-build --no-workers`; for `jcc-ninja`, Ninja in its place.
- **Effect on the output:** output-neutral: `exec.workers` compares objects, dependency files and log with and without.
- **Risks:** correctness: something one compile leaves in the process could change the next one's object; every arena of a compile is
  given back, and a process whose compile did not succeed ends. Behaviour: a file with an error is tried once more. Binary size: none.
- **Measured:** [build-scheduler.md](build-scheduler.md#workers).

### What constant evaluation does not work out twice
- **What it does:** the branch that an "if constexpr" takes in an instance's body is worked out the first time that a constant runs into it
  and kept, and so is what a function template's parameters are deduced as for the same types of arguments.
- **When it is on:** always. The branch is not kept while a generic lambda's body runs, whose parameters' types the instance does not tell.
- **Turn it off:** there is no switch.
- **Effect on the output:** none.
- **Risks:** correctness: an answer kept from where a class was not complete yet would be used after it is (C++ gives such a program no meaning).
- **Measured:** libc++'s test of `std::format`'s character widths, 6,000 calls of `std::ranges::upper_bound` in constants: 2.4 s, 21 s before.

### What the optimizer does not do twice
- **What it does:** a pass that needs a function's blocks as a graph (what leads where, what dominates what) uses the one that the pass
  before it made, when that one changed nothing. Functions nothing refers to any more once they are copied into their callers are dropped before the last
  passes, not after them: three of four functions of the engine's unity files, with a third of the code.
- **When it is on:** always.
- **Turn it off:** there is no switch. (`--no-pass=d` drops nothing.)
- **Effect on the output:** none: objects are byte-identical.
- **Risks:** correctness: a pass that changed blocks and says it did not would leave the next one a graph of what was there before. `opt_body.h` has the rule.
- **Measured:** with operands visited in place and COMDATs found by name in a table, 13% less processor time in the backend on 36 of the engine's unity files.

### Our own backend in place of LLVM
- **What it does:** our backend ([backend/codegen.md](backend/codegen.md)) makes the object from our
  frontend's module, in the same process and without writing the module to disk. LLVM makes the
  whole object when our backend does not compile the module.
- **When it is on:** with `backend = auto`, which the package's `jcc.cfg` has, in every configuration (Shipping and Test since 2026-12); or
  with `JCC_BACKEND=ours` or `ours-only` in the environment, for all.
- **Turn it off:** `backend = llvm` in `jcc.cfg`, or `JCC_BACKEND=llvm` for one build. Unreal Build Tool rebuilds by itself.
- **Effect on the output:** changes the objects (other code; with `auto` or `JCC_BACKEND_OPT=1` optimized by our own optimizer,
  otherwise unoptimised whatever `/O` says).
- **Risks:** correctness: any miscompile of ours; one link holds objects of both backends, which
  must agree on calls, unwinding and COMDATs. Behaviour: the program runs a little slower than LLVM `-O2`'s, and much slower
  without the optimizer. The fallback hides what our backend does not compile
  unless `frontend.log` is read (`ours-only` makes it an error). Binary size: without the optimizer the code is about twice LLVM
  `-O2`'s.
- **Measured:** `tools/backend/compare_cost.py` on the ten largest recorded modules that compile (0.5 MB of
  text): 4 ms, against 152 ms for clang `-O0` and 391 ms for `-O2`, or 47 and 273 ms without clang's start. On
  all 23,336 modules of the editor's non-unity build, module files to objects with 24 processes at once on a 24-thread
  desktop, two runs each: 116 and 130 s, against 1,019 and 1,024 s for LLVM `-O2`; 1,058 and 1,041 CPU seconds against
  21,319 and 21,078. LLVM optimised in these runs and ours did not.
  A clean unity build of the editor takes 281 s with it, 2,261 s with clang-cl and 2,265 s with MSVC
  ([benchmark-headline.md](benchmark-headline.md#results)).
