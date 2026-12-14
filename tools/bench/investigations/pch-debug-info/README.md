# PCH debug info: where the numbers came from

Scripts behind the "PCH debug info" section of [docs/compile-server.md](../../../../docs/compile-server.md).
Run them with the engine's Python on the benchmark machine, after `bench.bat quick` has captured
the `ucc` toolchain. They are investigation tools, not part of the benchmark.

| Script | What it does |
|---|---|
| `trace_all.py <out> [flags]` | Compiles the 72 sample files directly with clang-cl plus `-ftime-trace` and any extra flags. Used to try a flag without touching the shim. |
| `trace_totals.py <dir>` | Sums clang's "Total ..." trace events over those compiles: Frontend, Backend, DebugType and so on. |
| `save_objects.py <out>` | Copies the sample's objects out of the quick cache before the next run overwrites them. |
| `compare_code.py <a> <b>` | Compares two sets of objects with the debug sections left out: section names, flags, sizes, contents, relocations by symbol name, and external symbols. |
| `compare_pdb_types.py ...` | Links one module's sample objects and its PCH object into a PDB for each of two variants and compares the complete class, struct, union and enum definitions. |

## What was found (i9-12900HK laptop, clang-cl 20.1.8, 2026-12-02)

Time traces of the unchanged commands, summed over the 72 compiles (597 s in all): `DebugType`
305 s and `DebugGlobalVariable` 264 s (largely the same time, nested), against `Frontend` 160 s and
`Backend` 134 s. Each compile starts by describing the global variables of its PCH, which drags
in the types they reach.

Flags tried on the translation units alone, same PCHs:

| Extra flags | Sum of compiles |
|---|---|
| none | 597 s |
| `-fno-standalone-debug` | 588 s |
| `-fno-standalone-debug -feliminate-unused-debug-types` | 434 s |
| PCHs rebuilt with `-fpch-debuginfo`, translation units unchanged | 324 s |

The last one keeps UBT's debug settings and is what the shim now does. The second and third drop
debug info for good and were not taken.

`compare_code.py` between objects built before and after: all 72 identical outside the debug
sections. `compare_pdb_types.py` on CoreUObject and UnrealEd: every type that is complete in both
PDBs has the same kind, size and member count. Types complete before but not after: 34 of 4,680
and 5 of 17,396, all implicit template instantiations that a PCH type mentions in a declaration
and that no compiled code holds a value of (`TMap<FString, FStringFormatArg>` and its parts,
several `std::initializer_list<...>`). Anonymous structs and unions also show up as differences,
but only because clang numbers them per object file (`<unnamed-type-$S474>`); before, the same
union appeared under one name per translation unit, and now it appears once. Core and Engine
could not be compared: the forced link of a partial module fails on thread-local relocations
before a PDB is written, with or without the change.
