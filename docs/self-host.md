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

## Through our own backend

```
python build.py selfhost --backend ours --compiler <clang-cl.exe> --real-clang-cl <clang-cl.exe>
```

Stages 2 and 3 are then built with `UCC_BACKEND=ours`: our own backend
([backend/codegen.md](backend/codegen.md)) makes each object from our frontend's module, and LLVM only
those of modules it does not compile. After each stage the build lists which files went to LLVM and
why; `--backend ours-only` fails on the first instead. Stage 2 must pass the tests as before, and
stages 2 and 3 must have the same objects as well as the same modules, but for the build folder's name.
A pair that differs is copied to `build/selfhost/differ`. CI runs it as the job "Backend self-host".

### The switch

`backend` in `ucc.cfg`, the file beside `ucc.exe`, or the environment variable `UCC_BACKEND` for one build: the variable
wins. It works wherever `ucc.exe` runs our frontend (`frontend = 1` in `ucc.cfg`), not only here:

| Value | Who makes the object |
|---|---|
| neither set, `llvm` or `0` | LLVM |
| `auto` (what the package has) | our backend with its optimizer, as `ours` below; LLVM for a Shipping or Test build of Unreal |
| `ours` | our backend, in the frontend's process and from the module in memory; LLVM makes the whole object when our backend does not compile the module |
| `ours-only` | our backend; a module it does not compile, a crash or the time limit is an error, and neither LLVM nor clang-cl is asked |

Any other value is an error. What to know when it is on:

- **The next build sees a change.** Unreal Build Tool keeps the backend with each target's makefile and each compile, so
  after a change of `ucc.cfg` or `UCC_BACKEND` it recompiles what the other backend made.
- **The frontend log says who made each object.** The line of a compile of ours ends in
  `backend: ours`, or in `backend: LLVM: <reason>` and, after a tab, the function the reason is
  about. A compile that `ours-only` refused has a line that starts with `error`. A file our
  frontend gives up on goes to clang-cl and is logged as before.
- **How `auto` knows the configuration.** The frontend looks at the macros the file was compiled with: LLVM makes the
  object when `UE_BUILD_SHIPPING` or `UE_BUILD_TEST` is 1. So it does not matter who runs the compile, and a build of
  something else than Unreal is ours. The log line of such a file ends in `backend: LLVM: a Shipping or Test build`.
- **Except with `auto`, it optimises only if asked to.** With `UCC_BACKEND_OPT=1` as well, our optimizer
  ([backend/optimizer.md](backend/optimizer.md)) runs on every compile without `/Od`. Without it, `/O2` modules get
  the same code as any other. `UCC_BACKEND_OPT=0` turns it off with `auto`. The variable can also hold the optimizer's flags (`--no-pass=h --opt-limit=200`), to
  find the pass that breaks a program.
- **Debug info** is written when `frontend_debug_info = 1`: lines, functions, types and local variables
  ([what is and is not](backend/codegen.md#debug-information)).
- **`/arch` and `-m` flags** decide what the frontend declares, as before. Our backend uses only the
  instructions of its baseline (SSE4.2) and refuses intrinsics it does not know.
- **The rest is as in the LLVM step:** no time stamp in the object, the dependency file and the
  precompiled header written after it, an object replaced only once the new one is whole, and
  `UCC_KEEP_IR=1` to keep the module.
- **Changing it rebuilds what it changes.** Unreal Build Tool records a version for each compile, and the setting is
  part of it for `Compiler=Ucc` (`UccPackage.CompileVersion`), so the next build compiles everything with the other backend.
  Another build tool does not know of it: rebuild there.
- **It is the compile's own setting.** The frontend does not run in the compile server, so a server
  started without the variable does not matter, and nothing kept between compiles (the predefined macros,
  precompiled header images, a split compile's modules) depends on it.

## What our compiler does and does not do here

Our frontend does the preprocessing, parsing, semantic analysis and IR generation of every file;
LLVM (the bundled clang) optimizes the module and writes the object, unless our own backend is
asked to (above), and lld-link links. (A `Compiler=Ucc` build with the package differs in one thing: its
`ucc.cfg` asks for our backend.) `ucc.exe` reads the system directories the same way clang-cl does
outside a build tool: clang's own headers first, then `/imsvc`, then the `INCLUDE` and
`EXTERNAL_INCLUDE` environment variables unless `/X` is given.
