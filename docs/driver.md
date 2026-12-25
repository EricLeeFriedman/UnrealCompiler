# The driver shim and the UBT hook

UBT runs our driver shim in place of the compiler: `ucc.exe` under `Compiler=Ucc`, or `clang-cl.exe`
in the drop-in toolchain. With `frontend = 1` in `ucc.cfg` (set in the release
package for `Compiler=Ucc`, and by `install-toolchain.ps1 -Frontend` for the drop-in toolchain)
the shim compiles C++ files with our frontend itself, and only the rest reaches the real
clang-cl: see [build-scheduler.md](build-scheduler.md#our-frontend-in-a-stock-ubt-build) and
[packaging.md](packaging.md). This page is about how a compile is passed on.

```
UBT ── spawns ──> our shim ── spawns ──> real clang-cl
```

The shim (`src/server/shim_main.cpp`) starts the real compiler as its child, with the command line UBT
wrote, and exits with its exit code. The compiler inherits the shim's working directory, environment
and output handles, so its output is that of a direct run, byte for byte. There are two exceptions
to "the command line UBT wrote":

- With `pch_debug_info = 1`, compiles that create a precompiled header get one extra flag. See
  [PCH debug info](#pch-debug-info).
- A forced include with a `.pch` our frontend wrote beside it, which clang cannot read, is passed so
  that clang reads the header itself.

Settings come from `ucc.cfg` beside the executable (`src/server/config.h` lists them).

## Build, install, run

From an "x64 Native Tools Command Prompt for VS" (see [memory.md](memory.md) for other compilers):

```bat
python build.py all
powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1
```

`install-toolchain.ps1` creates `ucc-toolchain\`, a folder laid out like an LLVM install with our
shim as `bin\clang-cl.exe`. See [tools/ubt/README.md](../tools/ubt/README.md) for why that is all
UBT needs. Then build anything through it:

```bat
tools\bench\bench.bat run --projects blank --toolchains ucc --unity on --label ucc-smoke
```

or by hand:

```bat
set LLVM_CUSTOM_PATH=D:\Dev\UnrealCompiler\ucc-toolchain
UnrealBuildTool.exe BlankCppEditor Win64 Development -Project=... -Compiler=ClangCustom -CompilerVersion=20.1.8 -NoUBA
```

Shim switches, as environment variables (the comment at the top of `shim_main.cpp` lists them all):

| Variable | Effect |
|---|---|
| `UCC_FRONTEND=0` | Our frontend compiles nothing; every compile goes to the real compiler. |
| `UCC_BACKEND_OPT=1` | With `UCC_BACKEND=ours` (`auto` needs no telling; 0 turns it off there): our optimizer runs on compiles without `/Od` ([self-host.md](self-host.md#the-switch)). |
| `UCC_BACKEND=ours` | In place of `backend` in `ucc.cfg`: `auto`, `llvm`, `ours` or `ours-only`. Our own backend makes the objects of the compiles our frontend takes ([self-host.md](self-host.md#the-switch)). |
| `UCC_VERBOSE=1` | One line per compile on stderr, with timings. |

## PCH debug info

UBT's clang-cl command lines ask for complete debug info for every type (`/Z7 -fstandalone-debug
-fno-eliminate-unused-debug-types`). Each translation unit therefore describes every type in its
PCH again, used or not. Time traces of the 72 quick-mode compiles put that at about half of all
compile time: PCH.Core.h alone brings in thousands of types, and Engine and UnrealEd many more.

When `ucc.cfg` has `pch_debug_info = 1` (`install-toolchain.ps1` writes it unless given
`-NoPchDebugInfo`), the shim adds `/clang:-fpch-debuginfo` to every compile that creates a PCH: one
whose command line, or a response file named on it, has an argument starting with `/Yc`. Nothing
else is changed. clang-cl then writes the debug info of all types in the PCH once, into the PCH's
object file, and translation units that use the PCH refer to those types by name. UBT already
links the PCH's object file into every module that uses the PCH, so the linker finds the full
descriptions when it builds the PDB.

What changes and what does not, measured on the quick sample (clang-cl 20.1.8):

- **CPU time, quick mode** (72 files, 3 repetitions each, same session): MSVC 457 CPU s, clang-cl
  574 CPU s, ucc 253 CPU s (cv 2.3 %). Wall time 55 s, 101 s and 44 s. Before the change ucc
  measured 653 CPU s.
- **The PCH compiles cost more**, because they now write that debug info: 246 CPU s for the seven
  PCHs and the other setup actions, against 200 for clang-cl. Quick mode does not count setup. A
  build pays this once per PCH and saves on every file that uses one.
- **Object files shrink**: the 72 objects went from 973 MB to 142 MB, and the seven PCH objects
  from 82 MB to 350 MB.
- **Machine code is unchanged.** All 72 objects are identical to the earlier ones outside their
  debug sections: same sections, contents, relocations and symbols.
- **Debug info after linking is nearly the same.** Linking the sample objects of CoreUObject and of
  UnrealEd with their PCH object, before and after, every type described in both PDBs has the same
  kind, size and member count. 34 of 4,680 types (CoreUObject) and 5 of 17,396 (UnrealEd) are
  complete before and only declared after. All are template instantiations that a PCH type names
  in a declaration and that no compiled code holds a value of, such as `TMap<FString,
  FStringFormatArg>`. The PDBs grow (10 to 23 MB, 29 to 79 MB for these partial links), because
  the PCH object describes every type in the PCH and not only the ones the module uses.
- **Not yet checked:** a full UBT build and a debugger session on its output, and linking with
  MSVC's `link.exe` (UBT links clang-cl objects with `lld-link` by default).

To turn it off, reinstall with `-NoPchDebugInfo` and rebuild the PCHs (UBT does not know the
setting changed; for quick mode pass `--rebuild-setup`). A PCH built one way and translation units
built the other still compile and link, because only the PCH compile takes the flag.

`tools/bench/investigations/pch-debug-info` has the scripts behind these numbers.

## Checking identical output and measuring overhead

**Per compile:** `tools/ubt/passthrough_check.py` takes commands from a UBT compile database and
runs each one directly and through the shim. It compares exit code,
stdout, stderr and every file the compiler wrote, then times repeated runs.

```bat
tools\bench\bench.bat compile-db --projects blank --toolchains clang --unity off
python tools\ubt\passthrough_check.py --commands bench-results\<compile-db>\blank\clang-unity-off\compile_commands.json --sample 50 --out bench-results\passthrough
```

With `pch_debug_info` on, a compile that creates a PCH is expected to differ from a direct run (its
object file holds the extra debug info); compiles that only use a PCH are not changed by the shim.

It reports results per command as `identical`, `timestamp-only` (clang-cl stamps the build time
into the COFF header unless `/Brepro` is set; everything else matched) or `not-reproducible` (two
direct runs already differ, so nothing can be concluded), and `MISMATCH` for a real difference.

**Per build:** the benchmark has two toolchains for this, neither in the default matrix:

| Toolchain | Compiler UBT runs | Purpose |
|---|---|---|
| `clang-custom` | the real clang-cl 20.1.8 | Baseline. Selected through `LLVM_CUSTOM_PATH` like `ucc`, without UBA, so UBT writes the same command lines. |
| `ucc` | our shim, then the real clang-cl | The shim's cost. |

```bat
tools\bench\bench.bat run --projects blank,lyra --toolchains clang-custom,ucc --unity on --label shim-overhead
```

## The compile server that was here

Until December 2026 the shim, and `ucc-build --server`, could hand compiles to `ucc-server`, a process
that stayed up between builds. It was meant to keep parsed headers in memory from one compile to the
next, which was never built: it only started clang-cl, and our frontend never ran in it. A full
unity editor build took 3,436 s with it and 3,394 s without, within the spread between runs, so it
was removed. A `ucc.cfg` that still has `server`, `endpoint` or `start_timeout_ms` works; they are
ignored. `ucc-build`'s [workers](build-scheduler.md#workers) are something else: processes of our own
compiler that live for one build.

## Limits

- **Rebuilding the shim rebuilds everything.** UBT treats the compiler executable as an input of
  every action.

## Tests

| Test | Covers |
|---|---|
| `ucc_args` | Config parsing, and the reading of clang-cl arguments and response files. |
| `ucc_end_to_end` | The shim against a fake compiler: quoting, Unicode, environment, working directory, exit codes, large and merged output, 64 parallel compiles, `pch_debug_info`, UBA. |
| `ucc_backend_switch` | `UCC_BACKEND`: our frontend and backend for real, with the fake compiler as LLVM. |
| `ucc_passthrough_check` | The checker itself, including timestamp-only and non-reproducible outputs. |

The test sources are in `tests/server/`. All of them run on Windows and Linux.
