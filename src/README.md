# src

The compiler lives here.

- `base/`: the memory core. Arenas, per-thread scratch arenas, arena-backed arrays, hash
  tables and string interning, and the guard that proves nothing uses the heap. Everything
  else builds on it. See [docs/memory.md](../docs/memory.md).

Still to come, starting at M1:

- the driver shim, which accepts a clang-cl command line and forwards it over a named pipe,
- the compile server, a worker pool with per-thread arenas and a snapshot store,
- the per-TU pipeline: lex, preprocess, parse, semantic analysis, our IR, then LLVM (later our
  own optimizer), x64 codegen, COFF and CodeView.

Rules for all code under `src/`: no heap (arenas only), no exceptions, no RTTI, plain-data
types with no constructors or destructors, data referred to by 32-bit index or `Id<Tag>`
instead of pointer. `ctest` enforces the first four. The full list, with reasons, is in
[docs/coding-standards.md](../docs/coding-standards.md).
