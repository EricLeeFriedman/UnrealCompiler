# The compile server and the UBT hook

UBT runs our driver shim in place of the compiler. The shim can hand each compile to a compile
server that stays up between builds. The server passes every compile it gets through to the real
clang-cl, so the outputs are the ones clang-cl would have produced. What it proves is the
plumbing, and what it measures is the cost of going through the server.

Our frontend does not run in the server. With `frontend = 1` in `ucc.cfg` (set in the release
package for `Compiler=Ucc`, and by `install-toolchain.ps1 -Frontend` for the drop-in toolchain)
the shim compiles C++ files with our frontend itself, and only the rest reaches the server or
clang-cl: see [build-scheduler.md](build-scheduler.md#our-frontend-in-a-stock-ubt-build) and
[packaging.md](packaging.md).

There is one deliberate exception, on by default: compiles that create a precompiled header get
one extra flag, which moves type debug info out of every translation unit and into the PCH's
object file. See [PCH debug info](#pch-debug-info).

```
UBT ── spawns ──> clang-cl.exe (our shim) ── named pipe ──> ucc-server ── spawns ──> real clang-cl
                       │                                                                  │
                       └── exit code <────────────── response <───────────────────────────┘
          UBT's stdout/stderr pipes <──────────── written directly by the real clang-cl
```

## How it works

**The shim** (`src/server/shim_main.cpp`) does no compiling. It sends the server its command line
as UBT wrote it (plus the one flag described under [PCH debug info](#pch-debug-info)), its working
directory, its environment block, its priority class and the handle values of its stdout and stderr. Then it waits and exits with the
compiler's exit code. Settings come from `ucc.cfg` beside the executable.

**The server** (`src/server/server_main.cpp`) owns a named pipe, `\\.\pipe\ucc-v2-<user>`. A fixed
set of worker threads each own one pipe instance and one arena. For a compile, a worker:

1. reads the request into its arena,
2. duplicates the shim's stdout and stderr handles into itself,
3. starts the real compiler with that command line, working directory, environment and priority,
   inheriting only those handles,
4. waits for the compiler, or for the shim to disappear,
5. replies with the exit code and resets the arena.

Because the compiler writes straight into UBT's pipes, no output is copied through the server and
its bytes and ordering are exactly those of a direct run.

**Identical by construction.** The server never rewrites the command line or the environment. The
only difference the compiler can observe is its parent process and `argv[0]`, which is the real
compiler's path, as it would be in a direct run. With `pch_debug_info` off the same is true of the
shim, and every output is byte-identical to a direct run.

**Failure behaviour.**

| Situation | What happens |
|---|---|
| No server running | The shim starts one (detached, outside UBT's job object) and retries. |
| Server cannot be reached or dies mid-compile | The shim runs the real compiler itself. A build never fails because of the server. |
| Shim and server from different builds | The pipe name carries the protocol version, so they do not meet; the shim starts a matching server. |
| UBT cancels a build | The shim dies, the server sees the pipe close and kills that compiler. |
| Server is killed | Its compilers are in a kill-on-close job object and die with it. |
| All workers busy | The shim waits for a free one. |

**Memory.** After startup the server makes no heap allocations: `heap_seal()` is called once the
workers exist, and each request lives in its worker's arena. The shim allocates from one arena.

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

Server commands, all optional because the shim starts it on demand:

```bat
ucc-toolchain\bin\ucc-server.exe --ping     exit 0 if running
ucc-toolchain\bin\ucc-server.exe --stats    counters: compiles, cancelled, time and CPU in compilers, overhead
ucc-toolchain\bin\ucc-server.exe --stop     ask it to exit (the install script does this before replacing it)
```

Shim switches, as environment variables:

| Variable | Effect |
|---|---|
| `UCC_DISABLE=1` | Skip the server; the shim runs the real compiler itself. |
| `UCC_REQUIRE_SERVER=1` | Fail instead of falling back. The benchmark sets it so a fallback cannot pass as a server measurement. |
| `UCC_ENDPOINT=<pipe>` | Use another pipe name. |
| `UCC_BACKEND_OPT=1` | With `UCC_BACKEND=ours` (`auto` needs no telling; 0 turns it off there): our optimizer runs on compiles without `/Od` ([self-host.md](self-host.md#the-switch)). |
| `UCC_BACKEND=ours` | In place of `backend` in `ucc.cfg`: `auto`, `llvm`, `ours` or `ours-only`. Our own backend makes the objects of the compiles our frontend takes ([self-host.md](self-host.md#the-switch)). Read by the compile's own process, never by the server. |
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

Two tools, at two levels.

**Per compile:** `tools/ubt/passthrough_check.py` takes commands from a UBT compile database and
runs each one directly, through the shim alone, and through the server. It compares exit code,
stdout, stderr and every file the compiler wrote, then times repeated runs.

```bat
tools\bench\bench.bat compile-db --projects blank --toolchains clang --unity off
python tools\ubt\passthrough_check.py --commands bench-results\<compile-db>\blank\clang-unity-off\compile_commands.json --sample 50 --out bench-results\passthrough
```

With `pch_debug_info` on, a compile that creates a PCH is expected to differ from a direct run (its
object file holds the extra debug info); compiles that only use a PCH are not changed by the shim.

It reports results per command as `identical`, `timestamp-only` (clang-cl stamps the build time
into the COFF header unless `/Brepro` is set; everything else matched) or `not-reproducible` (two
direct runs already differ, so nothing can be concluded), and `MISMATCH` for a real difference. The
overhead is reported per compile for the shim alone and for the full server path, plus the time
spent inside the server that is not the compiler.

**Per build:** the benchmark has two toolchains for this, neither in the default matrix:

| Toolchain | Compiler UBT runs | Purpose |
|---|---|---|
| `clang-custom` | the real clang-cl 20.1.8 | Baseline. Selected through `LLVM_CUSTOM_PATH` like `ucc`, without UBA, so UBT writes the same command lines. |
| `ucc` | our shim, then the server, then the real clang-cl | The server path. |

```bat
tools\bench\bench.bat run --projects blank,lyra --toolchains clang-custom,ucc --unity on --label server-overhead
```

The difference between the two rows in `summary.md` is the server's cost on a whole build. Each
`ucc` step also saves `server-stats.txt`. `child_cpu_ms_total` in it is the CPU time of the
compilers alone, so the server path's CPU can be split into compilers, server and shims.

## Measured overhead (open question)

Measured on the i9-12900HK laptop on 2026-12-01 and 02. The investigation is paused, not
finished. The scripts are in [tools/bench/investigations/server-overhead](../tools/bench/investigations/server-overhead/README.md).

- **Quick mode** (`bench.bat quick --toolchains clang-custom,ucc --repeat 5`, 72 files, 6 jobs on
  the P-cores): ucc +3.1 % wall, +3.5 % CPU, cv about 1.5 %, slower in all 5 pairs. Outputs were
  byte-identical (72 objects and their .d files). Part of that gap comes from the two toolchains
  using separate caches.
- **Same commands, same PCHs** (both modes replay the ucc capture; only the program differs): about
  +1.5 to 3 % CPU at 6 jobs, and about 0 (+0.6 %, within noise) when compiling one file at a time.
- **Where it goes:** the shim and the server together cost about 0.2 % (the server process about
  0.5 s and the shims about 0.5 s per 72 compiles). The rest is the clang-cl processes themselves
  using more user-mode CPU when the server starts them. Kernel time and page faults rise by only
  about 1 %. On an empty file, a compile costs 47 ms CPU directly and 75 ms through the server:
  shim 6 ms, server process 17 ms, clang-cl 4 ms more.
- **Ruled out**, each with an A/B run: clock speed (cycles per CPU second identical), hyperthread
  sharing (one thread per P-core still shows it), run order, the child having no console
  (`CREATE_NO_WINDOW` on a direct run changes nothing), the server's job object and job sharing in
  general, power throttling (opting the children out changes nothing), and the shim's start-up
  delay (delaying direct compiles by 50 ms changes nothing). A clang-cl started by the server
  matches a direct one in environment, command line, working directory, priority class, memory
  and I/O priority, affinity, priority boost and mitigation policies. Defender is unlikely: the
  repository folder is excluded, and both modes run the same clang-cl from `C:\Program Files\LLVM`.
- **Next step:** profile clang-cl in both modes with the Windows Performance Toolkit (WPR/WPA), to
  see where the extra user-mode cycles go.

Side finding: on this machine one compile per P-core (affinity 0x555, so no two compiles share a
core's hyperthreads) was about 8 % faster than using all 12 P-core threads (0xfff), at 6 jobs, in
both modes.

## Limits

- **No UBA.** UBA tracks the file I/O of each process it spawns, and a compiler started by the
  server is not one of them. Both toolchains above pass `-NoUBA`, and under UBA the shim never
  uses the server ([distributed-builds.md](distributed-builds.md)). `ucc-build`, the build scheduler,
  removes the per-action process altogether.
- **clang-cl only through UBT.** The server will run any compiler it is given, including MSVC's
  `cl.exe`, but UBT only lets the Clang toolchain be redirected without engine changes. MSVC through
  the server needs the custom toolchain step.
- **Rebuilding the shim rebuilds everything.** UBT treats the compiler executable as an input of
  every action.
- **Optional.** `Compiler=Ucc` builds do not start the server. CI tests the server and shim on
  Windows and Linux against a fake compiler, and a full unity editor build has gone through it
  under `ucc-build` ([build-scheduler.md](build-scheduler.md#through-the-compile-server)).

## Tests

| Test | Covers |
|---|---|
| `ucc_protocol` | Wire format round trips, every header rejection, config parsing. |
| `ucc_end_to_end` | Shim and server against a fake compiler: quoting, Unicode, environment, working directory, exit codes, large and merged output, 64 parallel compiles, cancel, fallbacks, stop. |
| `ucc_backend_switch` | `UCC_BACKEND`: our frontend and backend for real, with the fake compiler as LLVM. |
| `ucc_passthrough_check` | The checker itself, including timestamp-only and non-reproducible outputs. |

The test sources are in `tests/server/`. All of them run on Windows and Linux. The Linux build uses Unix sockets and `posix_spawn` behind the
same interface (`src/server/os.h`), so the server and shim logic is exercised wherever CI runs.
