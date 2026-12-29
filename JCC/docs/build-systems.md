# Connecting a build system

How to make any build system build with our compiler and our scheduler. This page is the interface: what
the programs take, what they give back, and what stays the build system's own work. It is written so that a
person or an agent can connect a build system with this page alone.

There are two programs, and each works without the other:

- **The compiler**, `jcc.exe`, takes clang-cl's command line and writes the same kind of object.
- **The scheduler**, `jcc-build.exe`, takes a whole build as one file, the *build plan*, and runs its commands, by
  any compiler. It starts the work that the most other work waits on first, and runs as many commands at
  once as the CPU and the memory have room for.

Both come in the [package](packaging.md#layout), as `Win64\toolchain\bin\jcc.exe` and `Win64\jcc-build.exe`.

## Choose a way in

| Your build system | What to do |
|---|---|
| can write `build.ninja` (CMake, Meson, GN, Premake, SCons and others) | Nothing to write. Set its compiler to `jcc.exe`, and run `jcc-ninja.exe` in place of Ninja: [ninja.md](ninja.md) |
| lets you replace what runs its commands, or tell it to list them | Write a build plan and run `jcc-build`: the rest of this page |
| only lets you name another compiler | Set the compiler to `jcc.exe` and the linker to `lld-link.exe`: [The compiler](#the-compiler). The build system runs the commands as before |
| MSBuild (Visual Studio's `.vcxproj`) | Nothing to write. Give the build the package's `jcc.targets`: [msbuild.md](msbuild.md). MSBuild keeps its own scheduler |
| is Unreal Build Tool | It is connected already: [use-compiler-jcc.md](use-compiler-jcc.md) |

The first two differ in who decides what is out of date. `jcc-ninja` works that out itself. `jcc-build` does not:
**it runs every action in the plan**, so the build system lists only what has to run. If yours cannot tell what is out of
date, write a `build.ninja`.

Start with the compiler alone even if you want both. It shows whether the commands are right before the
scheduler comes into it.

## The compiler

`jcc.exe` takes the arguments that [clang-cl](https://clang.llvm.org/docs/UsersManual.html#clang-cl) takes, which are those of
MSVC's `cl.exe` and some of clang's. It makes code for 64-bit Windows, in COFF objects that link with
objects from MSVC and clang-cl.

**It never refuses a command that clang-cl takes.** Whatever our own compiler does not do, `jcc.exe` hands to the clang-cl
in the package: another form of command, C++ it does not know yet, and every file it finds an error in. So a command in
the wrong form still works, and is slower.

A compile is ours when its arguments:

- have `/c` and name **one** source file: `.cpp`, `.cc`, `.cxx`, `.cp`, `.c++` or `.c`, or any name with `/TP` or `/TC`. Split a
  command that compiles several files into one for each;
- name the object with `/Fo`: a file that ends in `.obj` (`/Foout\main.obj`), or a folder that ends in a slash or backslash (`/Foout\`),
  where the object gets the source's name;
- do nothing else: no preprocessing (`/E`, `/EP`, `/P`), listing (`/FA`, `/Fa`, `/Fi`) or `/analyze`, and no `/Tc<file>` or
  `/Tp<file>`.

`jcc-build analyze` counts the compiles in a plan that miss one of these, and says which rule. For a build
without a plan, look in the log: the package's `jcc.cfg` names it in `frontend_log`
(`%LOCALAPPDATA%\JCC\frontend.log`). It has a line for each compile, which starts with `ours`, or with `clang-cl` and ends with the reason. One that starts with
`error` was compiled by neither, for example because the machine ran out of memory.

What else a build system needs to know:

| | |
|---|---|
| Response files | `@file` anywhere in the arguments, UTF-8 (or UTF-16 with a byte order mark), quoted as on a Windows command line |
| System headers | From `/imsvc <folder>` or `/external:I <folder>` arguments, or the `INCLUDE` environment variable, as clang-cl has them |
| Headers it read | `/clang:-MD /clang:-MF<file>` writes them to a file, as a Makefile rule. `/showIncludes` prints them. Use the file: a compile with `/showIncludes` cannot share a [process with others](build-scheduler.md#workers) |
| Debug information | Always in the object, as with `/Z7`. `/Zi` means the same here, and no two compiles share a program database (`/Fd`) |
| Linking | `lld-link.exe` beside `jcc.exe`, or MSVC's `link.exe`. The LLVM libraries that clang needs are in `lib\clang\20\lib\windows` |
| Precompiled headers | [Below](#precompiled-headers) |
| Exit code | 0, or clang-cl's. 1 also when the compile ran out of memory, which clang-cl does not try again. 125 is the driver's own failure, such as a broken `jcc.cfg` |
| Messages | In clang's form, on standard error. Warnings, and errors that clang-cl finds too, are in our words ([frontend.md](frontend.md#diagnostics)) |

### Precompiled headers

There are two ways, and both save the time of reading the header again.

**As Visual Studio's projects do it**, with the `.pch` anywhere: create it with `/Yc<header> /Fp<file>.pch /Fo<object>`, and use it with
`/Yu<header> /Fp<file>.pch`, where `<header>` is spelled the same way in both. The source includes the header before anything else, or `/FI<header>` names
it, first and spelled the same. The source of the `/Yc` compile may have code of its own after the header.

**With the debug information shared too**, which makes smaller objects and faster compiles: create one with `/Yc<header> /Fp<header's path>.pch /Fo<object>`, from a source file that includes the header and nothing else. Use it
with `/Yu<header> /Fp<header's path>.pch /FI<header's path>`. Three rules:

- The `.pch` lies beside the header and has its name with `.pch` after it: `out\all.h` and `out\all.h.pch`. The header there
  can be one line that includes the real one.
- The `/FI` of that header comes before any other `/FI`.
- **Link the object of the `/Yc` compile into every program and DLL that uses the header.** It holds the debug
  information of the header's types, which the other objects refer to.

## The build plan

A UTF-8 JSON file, of any name:

```json
{
  "version": 1,
  "directory": "C:/game",
  "environment": { "INCLUDE": "C:/VS/include;C:/SDK/include", "LIB": "C:/VS/lib;C:/SDK/lib" },
  "pools": { "links": 2 },
  "actions": [
    {
      "id": 0,
      "description": "main.cpp",
      "kind": "compile",
      "program": "C:/tools/toolchain/bin/jcc.exe",
      "arguments": ["/nologo", "/c", "/O2", "/Isrc", "/Foout/main.obj", "/clang:-MD", "/clang:-MFout/main.d", "src/main.cpp"],
      "outputs": ["out/main.obj", "out/main.d"]
    },
    {
      "id": 1,
      "description": "game.exe",
      "kind": "link",
      "program": "C:/tools/toolchain/bin/lld-link.exe",
      "arguments": ["/nologo", "/out:out/game.exe", "out/main.obj"],
      "response_file": "out/game.exe.rsp",
      "outputs": ["out/game.exe"],
      "after": [0],
      "pool": "links"
    }
  ]
}
```

A key that is not in these tables is an error, so a misspelt one is found. Keys may come in any order.

### The plan's keys

| Key | | Meaning |
|---|---|---|
| `version` | required | `1` |
| `actions` | required | The commands to run, all of them. An empty list is a build with nothing to do |
| `directory` | a path | Where relative paths start, and the folder the commands run in. Default: the folder `jcc-build` was started in |
| `environment` | names and values | Variables for every command, on top of the environment `jcc-build` has |
| `environments` | names, each with names and values | Sets of variables for some actions, on top of `environment`. An action picks one with its own `environment` |
| `pools` | names and numbers | How many actions of a kind may run at once. An action joins one with `pool` |

### An action's keys

An action is one command. Compiles, links, code generators, resource compilers and copies are all actions.

| Key | | Meaning |
|---|---|---|
| `program` | required | The program to start: a path, or a name alone, which is looked for in the `PATH` that `jcc-build` has (not the plan's). Built-in commands and scripts need their interpreter: `cmd.exe` with `["/c", "copy", ...]` |
| `arguments` | a list, or one string | A list has one argument in each element, without quotes of your own: `jcc-build` quotes them. A string is the command line exactly as the program gets it, for programs with their own rules, such as `cmd.exe` |
| `outputs` | paths | **Every** file the command writes that anything else reads or that the build system looks at. No two actions may have the same one |
| `after` | ids | The actions that must succeed before this one starts |
| `id` | a whole number | What `after` and the report call this action. Default: its place in the list, from 0 |
| `kind` | `"compile"`, `"link"` or `"other"` | `compile` for anything that compiles one source file, `link` for what makes a program or a DLL. Default: `other`, which is always safe and only has the action scheduled with less knowledge |
| `description` | text | What the progress line shows. Default: the first output's name |
| `response_file` | a path | `jcc-build` writes `arguments` to this file, one on each line, and starts the program with `@<this file>` alone. For command lines that may pass Windows' limit of 32,767 characters, so for every link. Needs `arguments` as a list. The file stays after the build |
| `directory` | a path | The folder this command runs in, and where its relative paths start. Default: the plan's |
| `environment` | a name | One of the plan's `environments` |
| `pool` | a name | One of the plan's `pools` |
| `keep_outputs_on_error` | `true` | When the command fails its outputs are deleted, so that half a file never looks finished. This keeps them |
| `remote` | `true` | Another machine may run this ([distributed builds](distributed-builds.md)). Not for actions with an `environment` of their own |

Paths may use `/` or `\` (`\\` in JSON). `jcc-build` turns relative paths into full ones in `program`, `outputs`, `response_file` and
`directory`. It does not touch `arguments`.

`jcc-build` creates the folders of all outputs before the first command.

### What a plan does not say

- **Inputs.** `jcc-build` does not ask what an action reads, only what it waits for. `jcc-build analyze` compares the command lines
  with the outputs to find a dependency you left out.
- **What is up to date.** Leave those actions out, and leave their ids out of `after`.

## Running a plan

```
jcc-build run [options] <plan.json>        run it
jcc-build analyze [options] <plan.json>    describe it and look for mistakes, run nothing
```

| Option | Use it |
|---|---|
| `--history <file>` | **Always**, with one file for each build folder. It keeps how long each action took and how much memory it used, and the next build is ordered by that. The file need not exist, and can be deleted |
| `--report <file>` | To learn what happened to each action: [The report](#the-report) |
| `--parent <pid>` | With the build system's own process id, so that the build ends if the build system is killed (Windows) |
| `--stop-on-error` | To start nothing new after the first failure. Without it, everything that does not depend on the failure still runs |
| `--jobs <n>` | To fix how many actions run at once. Without it the number follows the load |
| `--quiet` | To print only failures and the summary |

`jcc-build` with no arguments lists the rest. None of them is needed.

**Exit codes:** 0 when every action succeeded. 1 when one failed, or when `analyze` found a mistake. 2 when nothing ran, because of
the options or the plan; standard error says what is wrong, and where.

**Output:** a line for each action as it ends, with what the command printed after it. The lines of two actions never mix.

```
[1/2] main.cpp
[2/2] game.exe
jcc-build: 2 succeeded, 0 failed, 0 skipped in 0.056 s (0.077 CPU s, 2 jobs, 1.7 running on average, 2 at most)
```

An action that fails prints whatever it printed, and then a line that ends in `failed with exit code <n>`. Read results from the
report and not from this text, which can change.

**Stopping a build:** end the `jcc-build` process. On Windows everything it started ends with it.

### The report

`--report` writes JSON when the build ends, also when it failed. These keys stay as they are; there are others, for people who
study a build, that may change:

```json
{
  "version": 1,
  "run": { "succeeded": 1, "failed": 1, "skipped": 0, "wall_ms": 56 },
  "action_list": [
    { "id": 0, "state": "ok", "exit_code": 0, "start_ms": 0, "wall_ms": 40 },
    { "id": 1, "state": "failed", "exit_code": 1, "start_ms": 41, "wall_ms": 15 }
  ]
}
```

`state` is `ok`, `failed`, or `skipped` when something it waits for failed or the build was stopping. A skipped action has no
`exit_code` or times. `start_ms` counts from the start of the build.

There is no report when `jcc-build` ended early (exit code 2, or killed). Take every action of that plan as not done.

## What the build system has to do

1. **List what is outdated.** An action has to run when one of its outputs is missing, when its command has changed, when anything it
   reads is newer than its last run, or when an action it waits for runs. Compare with when it last *started*, not with when its output
   was written, so that an edit during a build is not missed.
2. **Know the headers.** Ask for them with `/clang:-MD /clang:-MF<file>`, list the file in `outputs`, and read it after the build for each
   compile that is `ok`. It is a Makefile rule: the object, a colon, then the files, with `\` at the end of a line that goes on and `\ ` for
   a space in a path. Do not rely on watching which files the processes open: many compiles share one process.
3. **Count the compiler as an input.** Compile again when one of these changes: `jcc.exe`, `jcc.cfg` beside it, `llvm\bin\clang-cl.exe`
   in the package, or the environment variables `JCC_BACKEND` and `JCC_BACKEND_OPT`.
4. **Write the plan, run it, read the report.** Record an action as done only when its state is `ok`. Do this after a failed build too, or
   the next one repeats what did succeed.
5. **Clean** by deleting outputs. `jcc-build` keeps nothing of its own but the history file.

## A complete example

[examples/small_build.py](examples/small_build.py) is a whole build system in about a hundred lines of Python: it finds the sources, works out what is
outdated, writes the plan, runs it and remembers the results. The five steps above are marked in it. The tests build a project with it
on every change, so it works as it stands.

```
python docs\examples\small_build.py <project> --compiler <package>\Win64\toolchain\bin\jcc.exe
    --linker <package>\Win64\toolchain\bin\lld-link.exe --scheduler <package>\Win64\jcc-build.exe
```

## Converting a build system, step by step

Each step ends with a check. Do not go on until it holds.

1. **Pick a project that builds today** and that has a test or a program to run. Build it clean and keep the log with every command.
   *Check: you have the command, the folder and the environment of each step.*
2. **Swap the compiler only.** Set the compiler to `jcc.exe` and the linker to `lld-link.exe`, and build with the build system's own runner.
   *Check: it builds and its tests pass. In the frontend log nearly every line starts with `ours`. For lines that start with `clang-cl` because of
   their arguments, change the arguments.*
3. **Write a plan for a clean build.** List every action, in any order.
   *Check: `jcc-build analyze` exits with 0. Its first line counts the compiles and links, and the numbers are those of step 1.*
4. **Run it** in a clean folder. *Check: it exits with 0, the tests pass, and the set of files in the output folder is that of step 2.*
5. **Run it with `--jobs 1`, and with as many jobs as the machine has cores, each from a clean folder.** *Check: both succeed. One that fails now and
   then is missing an `after`.*
6. **Add what is outdated.** *Check each: a second build has an empty plan. After an edit of one source file, it has that compile and what
   depends on it. After an edit of a header, the files that include it. After a changed flag, the commands that have it. After a compile
   error is fixed, only what was left.*
7. **Install it** as the build system's runner, with a way to turn it off. *Check: with it off, the build system works as before.*

## Where things go

| In your build system | In the plan |
|---|---|
| One step that compiles many files with the same flags | An action for each file, each with its own `/Fo<file>.obj` and `/clang:-MF<file>` |
| Phases: "compile, then link", or projects in a fixed order | `after`, on the actions really needed. Waiting for a whole phase wastes most of the gain |
| A generated header | An action with the header in `outputs`, and its id in `after` of every compile that may include it |
| A step with several outputs | One action with all of them in `outputs` |
| A step with no output, such as a test | An action without `outputs` |
| A phony or group target | Nothing: name its members in `after` |
| A static library | An action with `lib.exe`, or `lld-link.exe` with `/lib` first. `kind` is `other` |
| Projects with different toolsets | One plan, with an entry in `environments` for each. When all are the same, use `environment`: actions with a set of their own cannot [share processes](build-scheduler.md#workers). Folders given by `/imsvc` and `/libpath:` need neither |
| "At most n links at a time" | A pool |
| `/MP`, `-j`, or one process for many files | Leave it out |
| A shared program database (`/Zi` with `/Fd`) | `/Z7` |

## Mistakes that are easy to make

- **Up-to-date actions in the plan.** They run again. The build is right, and does everything each time.
- **A missing `after`.** The build works when the timing is lucky. `analyze` finds it when the file is named on the command line, and cannot see
  a generated header that a source includes.
- **A missing output.** Its folder is not created, it is not deleted after a failure, and `analyze` cannot find who needs it.
- **Quotes inside an argument list.** `["/I\"my folder\""]` passes the quotes on to the compiler. Write `["/Imy folder"]`.
- **An action that starts a build of its own.** Its commands compete with ours, which do not know of them. Put them in the plan.

## Versions

`version` changes only when a plan that worked would mean something else or stop working. New keys can come without that, and an older
`jcc-build` refuses a plan that has one, by the key's place in the file. So write a key only if you use it, and an older `jcc-build` keeps
working.

`jcc-build` also reads the action file of Unreal Build Tool's `-WriteOutdatedActions`, which it tells apart by its keys. That format is Epic's: do not
write it for anything else.

## Limits

- 64-bit Windows, as host and as target.
- `jcc-build` does not find out by itself what is out of date, and does not cache results.
- Standard input is empty for every command, and no command has the console to itself.
- Other machines help only through Unreal Build Accelerator, whose files come with Unreal Engine
  ([distributed-builds.md](distributed-builds.md)).
