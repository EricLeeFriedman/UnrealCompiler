# src

The compiler lives here, starting at M1:

- the driver shim, which accepts a clang-cl command line and forwards it over a named pipe,
- the compile server, a worker pool with per-thread arenas and a snapshot store,
- the per-TU pipeline: lex, preprocess, parse, semantic analysis, our IR, then LLVM (later our
  own optimizer), x64 codegen, COFF and CodeView.

Empty until M0 measurements are in.
