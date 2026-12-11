# The whole build with our frontend

The frontend is done when it builds a known-good Unreal Engine build end to end: every C++ file
of the build compiled by our frontend and LLVM, every module linked, and the editor that comes
out starting and passing tests. That is also what lets compile times be compared on a real
build. Two tools check it.

## Before linking: our objects against clang-cl's (Linux or Windows)

`tools/ir/compare_corpus_objects.py` takes corpus jobs (docs/cloud-swarm.md), compiles our module
and clang's for each to COFF objects, and compares their symbols:

- **missing**: what clang's object defines, outside a COMDAT, that ours does not. Another object
  that wants it would not link.
- **data imports**: data ours reads directly that clang's reads through `__imp_`. No import
  library has that name for data, so the link fails. (A function is fine: the import library has
  a thunk for it.)
- **unknown**: names ours needs that clang's object never mentions. Most often an inline function
  ours generates and clang's does not. It links only if some DLL exports what it calls.

```
python3 tools/ir/compare_corpus_objects.py --work /tmp/corpus --windows-root /tmp/corpus/root \
    --build build/ninja-release --clang /opt/llvm20/bin/clang++ --readobj llvm-readobj-18 \
    --undname llvm-undname-18 [--sample 100] [--summary out.json] [<job>...]
```

Making clang's object is most of the time (about 15 s a job). Its symbols are kept beside the
outputs, so a second run makes only ours (under a second a job).

The first run found that every object called the inline functions of imported classes
(`class CORE_API FName`) from its own copies. Those copies call functions the other DLL does not
export, so nearly every module would have failed to link. Like clang-cl, we now call
these functions through the import (`function_is_imported` in `src/ir/ir_emit.cpp`).

## The build itself (Windows)

`tools/bench/full_build.py` runs the non-unity BlankCpp editor build (the corpus's build,
`tools/sema/corpus.py export`) with our frontend:

```
python tools/bench/full_build.py plan
python tools/bench/full_build.py build [--fallback]
python tools/bench/full_build.py check --engine <engine> --project <BlankCpp.uproject>
```

- **plan.** Each clang-cl compile of a `.cpp` file becomes our frontend (`sema_dump --ir`), then
  LLVM at the build's `/Ox` (`-O2`), writing the object where UBT expects it. Precompiled
  headers, C files, resources and links run as UBT wrote them. A PCH's object still holds what
  the prefix exports, and our objects define everything else they use. The modules have no
  debug info unless `--debug-info` is given: with it they average about 32 MB of text a file, so
  the 23,080 files would need some 750 GB of disk (all of them exist at once under `--fallback`).
- **build.** `ucc-build` runs the plan. With `--fallback`, our frontend runs first, and any file
  whose module is incomplete, or whose frontend failed, is compiled by clang-cl instead, so the
  rest can still be linked and run. The frontend pass also runs the actions that make headers
  the files include (ISPC headers, `.tlh` files). `plan-summary.json` and the log say how many files are ours.
- **check.** The editor starts with no window and quits, then runs the automation tests named
  by `--tests` (by default `System.Core`).
