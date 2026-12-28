# Visual Studio projects (MSBuild)

`MSBuild/jcc.targets` in the [package](packaging.md) builds Visual Studio's C++ projects (`.vcxproj`, `.sln`) with our
compiler. Neither the project nor Visual Studio changes: MSBuild itself is told to import one more file.

## Using it

From a Visual Studio developer prompt:

```
msbuild <solution> /m /p:Configuration=Release /p:Platform=x64
    "/p:ForceImportAfterCppTargets=<package>\MSBuild\jcc.targets"
```

`<package>` is a full path. For every build of a folder tree, the same property goes in a `Directory.Build.props` at its
root, and then builds started inside Visual Studio use it too:

```xml
<Project>
  <PropertyGroup>
    <ForceImportAfterCppTargets>C:\Tools\JCC\MSBuild\jcc.targets</ForceImportAfterCppTargets>
  </PropertyGroup>
</Project>
```

The project keeps its MSVC toolset, whose headers, libraries and linker it uses. Build into a clean output folder the
first time: MSBuild sees that the compiler changed, but not that a precompiled header is of another one.

## Settings

Given as MSBuild properties, `/p:JccLinker=lld`:

| Property | Default | |
| --- | --- | --- |
| `JccEnabled` | `true` for x64 | `false` gives the build Visual Studio's own compiler |
| `JccToolPath` | the package's `Win64\toolchain\bin` | the folder of the compiler |
| `JccToolExe` | `jcc.exe` | its name. To compare with clang-cl: `clang-cl.exe`, with `JccToolPath` the package's `Win64\toolchain\llvm\bin` |
| `JccLinker` | MSVC's `link.exe` | `lld` links with the package's `lld-link.exe` |

## What the file changes

- **The compiler.** `CLToolPath` and `CLToolExe`, which MSBuild's `CL` task reads. Our compiler takes the task's command
  lines, in the UTF-16 response files that MSBuild writes.
- **One process for each source.** MSBuild gives `cl.exe` many sources at once, one after the other or with `/MP`. Here
  each source is a compile of its own (`UseMultiToolTask`), and over all projects no more run at once than the machine
  has cores (`EnforceProcessCountAcrossBuilds`).
- **Debug information in the objects** (`/Z7`) in place of `/Zi`, so that compiles do not wait for one program database.
  The linker writes the same `.pdb`.
- **`-msse4.2`.** MSVC compiles the intrinsics of any instruction set in any source. Clang, and we, need to be told. A
  program that must run on a processor without SSE4.2 needs its own flag instead. A source that uses AVX intrinsics
  needs `/arch:AVX` or `/arch:AVX2`, as clang-cl asks for too. (GFNI's and VNNI's on 16 bytes need no flag: each is
  called as a function of its own, so that a program that asks the processor first runs on one without them.) (`_udiv128`, `_div128`, `_mm_monitorx` and `_mm_mwaitx`,
  which clang-cl does not have or has for some processors only, need no flag. Nor do the members of MSVC's vectors, `x.m128i_u64[1]`,
  which clang-cl does not have.)

## What is not ours

- Resources and assembly go to the programs that Visual Studio has for them. C++/CLI (`/clr`) is not supported: set
  `JccEnabled` to `false` in such a project.
- A source that our compiler does not compile goes to the clang-cl of the package, and the build goes on.
  `%LOCALAPPDATA%\JCC\frontend.log` has a line for each compile that says whose it was, and why.
- MSVC's newest headers can ask for a newer clang than ours says it is ("STL1000: Unexpected compiler version"). Pin
  the toolset of an earlier one that is installed, for example `/p:VCToolsVersion=14.50.35717`.
- Libraries that come ready-made can be of a newer toolset than the one pinned, and ask for functions that only its
  runtime library has ("unresolved external symbol __std_min_element_4i"). Put the newer toolset's `lib\x64` first in
  `LibraryPath` of the project that links, in a file given as `/p:ForceImportBeforeCppTargets=<file>`.
- Whole program optimization (`/GL`, `/LTCG`) is not done: such a project is compiled and linked as one without it. For a
  fair comparison with MSVC, turn it off there too, in each project that sets it.
- A project that switches C++ exceptions off and uses `try` all the same does not compile: MSVC only warns of it (C4530),
  clang and we stop. Give it `/EHsc` (*C/C++ > Code Generation > Enable C++ Exceptions*).
- MSBuild still decides what is out of date and in what order projects build. [`jcc-build`](build-scheduler.md) has no
  part in it. A generator that can write a [build plan](build-systems.md) or a `build.ninja` ([ninja.md](ninja.md)) gets
  the scheduler as well.
  (Compiling every project first, so that none waits for another, was tried on PCSX2 with `/t:ClCompile` and with the
  build's own phases before the ordinary build: 116 to 123 s for a clean build on a laptop with 14 cores, against 112 to
  118 s without.)
