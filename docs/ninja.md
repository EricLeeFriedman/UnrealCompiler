# CMake projects (`jcc-ninja`)

`jcc-ninja` runs a `build.ninja`, the build file that CMake and other generators write for
[Ninja](https://ninja-build.org), with the scheduler of [`jcc-build`](build-scheduler.md). It takes
Ninja's command line, so whatever runs Ninja can run it instead. Neither CMake nor the project changes.
For a build system that cannot write a `build.ninja`, see [build-systems.md](build-systems.md).

The gain over Ninja is what `jcc-build` has over Unreal Build Tool's executor: the whole build is known
before the first command starts.

- Commands that the most work waits on run first, by the times an earlier build took.
- The number of commands at once follows how busy the CPU and the memory are.
- Our compiler's compiles run in processes that stay for the build ([Workers](build-scheduler.md#workers)).

## Using it

From a Visual Studio developer prompt, in a new build folder:

```
cmake -G Ninja -S <project> -B <build>
    -DCMAKE_MAKE_PROGRAM=<package>/Win64/jcc-ninja.exe
    -DCMAKE_C_COMPILER=<package>/Win64/toolchain/bin/jcc.exe
    -DCMAKE_CXX_COMPILER=<package>/Win64/toolchain/bin/jcc.exe
    -DCMAKE_LINKER=<package>/Win64/toolchain/bin/lld-link.exe
cmake --build <build>
```

CMake takes `jcc.exe` for `clang-cl`, whose command line it has. Each part works without the others:
`jcc-ninja` runs builds of any compiler, and Ninja itself runs builds of ours.

A build made with Ninja can be continued with `jcc-ninja` and the other way round, but each keeps its own
log of what it did, so the first build after a change of tool runs everything again.

## Options

Ninja's `-C`, `-f`, `-j`, `-k`, `-n`, `-v`, `--quiet` and `-d explain|keeprsp|keepdepfile` do what they do in
Ninja. `-l` and `-w` are taken and do nothing. `-j` given a number fixes the number of commands at once. Without
it, or with 0, the number adapts. `--report <file>` writes each command's times as JSON.

The tools (`-t`) are `clean`, `cleandead`, `recompact`, `restat`, `targets`, `commands` and `deps`.

## What runs

Ninja's rules decide what is out of date, so that a build does the same work whichever of the two runs it. A
command runs when an output is missing, when an input or a header that the compiler named is newer, or when the
command itself has changed. With `restat = 1`, a command that leaves its output as it was stops the build of what
follows. `tests/exec/ninja_test.py` runs random build files and random edits with both tools, where Ninja is
installed, and compares the commands that ran and the files they left.

Headers come from `/showIncludes` (`deps = msvc`) or from a depfile (`deps = gcc`). What earlier builds did is in
`.jcc_ninja_log`, in the build folder. It does the work of `.ninja_log` and `.ninja_deps`. A build that is stopped
loses nothing it finished.

When CMake's own files have changed, the build file is made again first, as Ninja does.

## Limits

- Dyndep files, which CMake writes for C++20 modules, are not read. `jcc-ninja` says it is Ninja 1.10.2, the last
  version for which CMake writes none.
- Of Ninja's tools, the ones that only look at the graph (`browse`, `graph`, `query`, `compdb`) are not there. CMake
  writes `compile_commands.json` itself.
- Compiles are not sent to other machines.

## Code

| File | What it does |
|---|---|
| `src/exec/ninja_file.*` | Reads `build.ninja` into nodes, rules and edges |
| `src/exec/ninja_log.*` | `.jcc_ninja_log`: commands, times and headers of earlier builds |
| `src/exec/ninja_deps.*` | Headers from a depfile or from `/showIncludes` |
| `src/exec/ninja_plan.*` | What is out of date, and the graph of it for the scheduler |
| `src/exec/ninja_run.*` | One command: folders, response file, headers, log |
| `src/exec/ninja_main.cpp` | The command line and the tools |
