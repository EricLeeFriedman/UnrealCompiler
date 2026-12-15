# tests

- `base/`: unit, model-based and multi-threaded tests for the memory core in `src/base`. The
  runner seals the heap around every test, so a heap allocation anywhere fails the suite. See
  [docs/memory.md](../docs/memory.md) for what is proven and how to run it.

- `server/`: the wire protocol, the shim's argument handling, and the shim and server end to end
  against a fake compiler.
- `exec/`: the build scheduler: its JSON reader, the dependency graph and its analysis, the
  scheduling loop with a stand-in for process spawning, and `ucc-build` end to end with scripts
  as the tools.
  See [docs/build-scheduler.md](../docs/build-scheduler.md).
- `lex/`: unit tests for the lexer, and `ucc-lex`, the tool `tools/lex/compare_with_clang.py`
  uses to compare our tokens with clang's on engine source. See
  [docs/frontend.md](../docs/frontend.md).
- `pp/`: unit tests for the preprocessor (`cases.txt` with clang's expected tokens in the
  generated `pp_cases.inc`), and `ucc-preprocess`, the tool `tools/pp/compare_with_clang.py` uses to
  compare whole translation units with `clang -E`.
- `parse/`: unit tests for the parser (`cases.txt` with clang's list of declarations and its
  function bodies in the generated `parse_cases.inc`), and `ucc-parse`, the tool
  `tools/parse/compare_with_clang.py` and `compare_bodies.py` use to compare whole translation
  units with clang's `-ast-list` and `-ast-dump`.
- `sema/`: unit tests for semantic analysis (`cases.txt` with clang's record layouts in the
  generated `sema_cases.inc`), and `ucc-frontend`, the tool `tools/sema/compare_layouts.py` uses to
  compare the record layouts of whole translation units with clang's
  `-fdump-record-layouts-complete`.

- `conformance/`: public compiler test suites (GCC's torture tests, clang's `-verify` tests) run
  against our frontend, and the baseline of the tests that pass. See
  [docs/conformance.md](../docs/conformance.md).
- `objrun/`: `ucc-objrun`, which loads Windows x64 objects on Linux x86-64 and runs them against
  a stand-in C runtime, and its tests. The backend suites of `conformance/` use it to compare the
  object one backend writes with the object another writes. See
  [docs/backend-testing.md](../docs/backend-testing.md).

Still to come: correctness checks against clang-cl. Every milestone gate is an
automated differential check: the same TU compiled by clang-cl and by our compiler must agree
on record layouts, mangled names, calling convention and runtime behaviour. The inputs are
the `compile_commands.json` that `tools\bench\bench.bat compile-db` captures from UBT.

Build and run everything with `python build.py all` (or `python build.py test` after a build;
add test name patterns to run only those).
- `backend/`: the module splitter and the bisector that narrows a backend's failure to one
  function, tested on a program with a wrong instruction planted in it. See
  [docs/backend-bisect.md](../docs/backend-bisect.md).
