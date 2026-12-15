# Self-hosting: our compiler builds itself

UnrealCompiler is built with its own compiler. `build.py selfhost` does it in three stages, and CI
runs it on every change (the `Self-host` job):

| Stage | Built by | What it proves |
|---|---|---|
| 1 | the bootstrap compiler: LLVM's clang-cl 20.1.8 | a compiler we did not write gives us a known-good starting point |
| 2 | stage 1's `ucc.exe` | our frontend compiles every one of our own files (no file falls back to clang-cl), and the programs pass the test suite |
| 3 | stage 2's `ucc.exe` | stage 2, itself compiled by our compiler, makes the same LLVM module of every file as stage 1 did |

```
python build.py selfhost --compiler <clang-cl.exe> --real-clang-cl <clang-cl.exe>
```

Run it from a developer command prompt (or anywhere `INCLUDE` and `LIB` name the MSVC and Windows
SDK folders). The stages go to `build/selfhost/stage1`, `stage2` and `stage3`; each has a
`frontend.log` with a line per compile, and stages 2 and 3 keep each file's module beside its
object (`obj/<file>.obj.ucc.ll`).

## Why this is safe

The worry with a compiler that builds itself is a bug that builds itself: a miscompiled compiler
that miscompiles the next one the same way. The stages guard against it:

- **The bootstrap is not ours.** Stage 1 always starts from LLVM's clang-cl, so a bug of ours can
  never be what built the first compiler.
- **Every file goes through our frontend** (`--strict`): if any file fell back to clang-cl, the
  build fails, so a pass cannot hide a file we cannot compile.
- **Stage 2 must pass the tests**, the same suite every other CI build runs.
- **Stages 2 and 3 must agree.** Stage 2 was compiled by stage 1 (built by clang-cl), stage 3 by
  stage 2 (built by us). If our compiler had miscompiled any part of itself that matters to its
  output, stage 2 would behave differently from stage 1, and the modules stage 3's build gets
  would differ from stage 2's. Each file's module is compared byte for byte.

A change that breaks any of these fails CI, so it never reaches main, and the stage 1 compiler
stays clang-cl's no matter what our compiler does.

## What our compiler does and does not do here

Our frontend does the preprocessing, parsing, semantic analysis and IR generation of every file;
LLVM (the bundled clang) optimizes the module and writes the object, and lld-link links, as in
any `Compiler=Ucc` build. `ucc.exe` reads the system directories the same way clang-cl does
outside a build tool: clang's own headers first, then `/imsvc`, then the `INCLUDE` and
`EXTERNAL_INCLUDE` environment variables unless `/X` is given.
