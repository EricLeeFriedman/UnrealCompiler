# src

The compiler lives here.

- `base/`: the memory core. Arenas, per-thread scratch arenas, arena-backed arrays, hash
  tables and string interning, and the guard that proves nothing uses the heap. Everything
  else builds on it. See [docs/memory.md](../docs/memory.md).
- `server/`: the compile server and the driver shim UBT runs as `clang-cl.exe`. See
  [docs/compile-server.md](../docs/compile-server.md).
- `exec/`: the build executor, `ucc-build`. It takes every action of an Unreal Build Tool build
  up front, groups translation units with identical settings, and runs the actions. See
  [docs/ubt-executor.md](../docs/ubt-executor.md).
- `lex/`: the lexer, the first stage of our own frontend. See
  [docs/frontend.md](../docs/frontend.md).
- `pp/`: the preprocessor, with the directory cache and the per-file tables that translation
  units share. See [docs/frontend.md](../docs/frontend.md).
- `parse/`: the parser. Its first part recognises the whole language and builds the tree of
  declarations with their scopes. See [docs/frontend.md](../docs/frontend.md).
- `sema/`: semantic analysis, so far types, constant expressions, Microsoft record layout, the
  instantiation of class templates, the types of expressions, and overload resolution among functions that are not templates. See [docs/frontend.md](../docs/frontend.md).

- `ir/`: code generation, LLVM IR as text from what semantic analysis typed. So far functions
  of numbers, pointers and classes (constructors, destructors, virtual functions), and of
  templates' instances. See [docs/frontend.md](../docs/frontend.md).

Still to come: the rest of the per-TU pipeline (function templates, lambdas and the
rest of semantic analysis, our IR, then LLVM and later our own optimizer, x64 codegen, COFF and CodeView) and the
server's snapshot store.

Rules for all code under `src/`: no heap (arenas only), no exceptions, no RTTI, plain-data
types with no constructors or destructors, data referred to by 32-bit index or `Id<Tag>`
instead of pointer. `ctest` enforces the first four. The full list, with reasons, is in
[docs/coding-standards.md](../docs/coding-standards.md).
