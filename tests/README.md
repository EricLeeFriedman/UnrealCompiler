# tests

Correctness checks against clang-cl. Every milestone gate is an automated differential check:
the same TU compiled by clang-cl and by our compiler must agree on record layouts, mangled names,
calling convention and runtime behaviour. The input corpus is the `compile_commands.json` that
`tools\bench\bench.bat corpus` captures from UBT.

Empty until M1.
