# src

The compiler lives here.

- `base/`: the memory core. Arenas, per-thread scratch arenas, arena-backed arrays, hash
  tables and string interning, and the guard that proves nothing uses the heap. Everything
  else builds on it. See [docs/memory.md](../docs/memory.md).
- `server/`: the compile server and the driver shim UBT runs (`ucc.exe` under
  `Compiler=Ucc`, `clang-cl.exe` in the drop-in toolchain). See
  [docs/compile-server.md](../docs/compile-server.md).
- `exec/`: the build scheduler, `ucc-build`. It takes every action of an Unreal Build Tool build
  up front, groups translation units with identical settings, and runs the actions. See
  [docs/build-scheduler.md](../docs/build-scheduler.md).
- `lex/`: the lexer, the first stage of our own frontend. See
  [docs/frontend.md](../docs/frontend.md).
- `pp/`: the preprocessor, with the directory cache and the per-file tables that translation
  units share. See [docs/frontend.md](../docs/frontend.md).
- `parse/`: the parser. Its first part recognises the whole language and builds the tree of
  declarations with their scopes. See [docs/frontend.md](../docs/frontend.md).
- `sema/`: semantic analysis: types, constant expressions, Microsoft record layout, templates
  and their instances, the types of expressions, and overload resolution. See
  [docs/frontend.md](../docs/frontend.md).
- `ir/`: code generation, LLVM IR as text from what semantic analysis typed, with CodeView debug
  info. LLVM then optimizes the module and writes the object. See
  [docs/frontend.md](../docs/frontend.md).

Together these compile whole Unreal Engine 5.8 editor builds ([docs/full-build.md](../docs/full-build.md)).
Still to come: our own IR and optimizer in place of LLVM, and the server's snapshot store.

Rules for all code under `src/`: no heap (arenas only), no exceptions, no RTTI, plain-data
types with no constructors or destructors, data referred to by 32-bit index or `Id<Tag>`
instead of pointer. `python build.py test` enforces the first four. The full list, with reasons, is in
[docs/coding-standards.md](../docs/coding-standards.md).
