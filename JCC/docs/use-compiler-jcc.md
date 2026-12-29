# Use Compiler=Jcc in your project

How to switch an Unreal Engine 5.8 project on Windows to our compiler, and back. It takes three
steps: download the package, apply a small change to the engine's Unreal Build Tool (UBT), and set
`Compiler=Jcc`. An agent can follow [agent-install-jcc.md](agent-install-jcc.md) for the same
steps, with a check after each one. The details are in [packaging.md](packaging.md).

You need:

- Unreal Engine 5.8 built from source, with Windows x64 as the host. The UBT change was made
  against 5.8.4.
- The Windows SDK and MSVC's libraries, which every Windows build of the engine uses already.
  The package brings its own compiler and linker (LLVM 20.1.8). It does not use a Visual Studio
  or LLVM compiler installed on the machine.

## 1. Download the package

Get `JCC-Win64.zip` from this repository's
[latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest), in a browser
or with the GitHub CLI:

```powershell
gh release download --repo EricLeeFriedman/UnrealCompiler --pattern JCC-Win64.zip
```

Unzip it so that the `JCC` folder sits in one of these places (the first that exists
wins):

| Where | When |
|---|---|
| `<project>\ThirdParty\JCC` | one project |
| `<project>\Source\ThirdParty\JCC` | one project, with its other source |
| `<root>\ThirdParty\JCC` | every project of an engine; `<root>` is the folder that holds `Engine\` |
| `<root>\Engine\Source\ThirdParty\JCC` | the same, inside the engine |
| anywhere, named by the environment variable `JCC_ROOT` | testing a package |

`<project>` is the folder that holds the `.uproject` file. With the engine and the project side by
side in one folder, such as `D:\Dev\MyGame\Engine` and `D:\Dev\MyGame\MyGame`, use
`D:\Dev\MyGame\ThirdParty\JCC`.

To build the package yourself instead, see [packaging.md](packaging.md#making-a-package).

## 2. Apply the engine change, once per engine

```powershell
powershell -ExecutionPolicy Bypass -File <package>\Engine\install-jcc.ps1 -Project <path to .uproject>
```

It finds the engine in the folders above the package. If the package is not under the engine's
folder, pass `-Engine <the folder that holds Engine\>`. It runs the installer with the engine's
own Python and then rebuilds UBT.

The installer adds `Compiler=Jcc` and `jcc-build`, the build scheduler. It makes eighteen marked
edits in nine UBT files, one in the editor's list of compilers, and adds two files:

- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\UEBuildWindows.cs`
- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\MicrosoftPlatformSDK.cs`
- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\VCEnvironment.cs`
- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\VCCompileAction.cs`
- `Engine\Source\Programs\UnrealBuildTool\Executors\ExecutorFactory.cs`
- `Engine\Source\Programs\UnrealBuildTool\System\HotReload.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\UEBuildTarget.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\Rules\TargetRules.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\Descriptors\TargetDescriptor.cs`
- `Engine\Source\Developer\Windows\WindowsTargetPlatformSettings\Classes\WindowsTargetSettings.h`:
  the editor reads the project's compiler setting too, and a cook fails on a name it does not know
- new: `Engine\Restricted\JCC\Source\Programs\UnrealBuildTool\JccPackage.cs` and
  `JccBuildExecutor.cs`

With `-Project`, it also makes Jcc the project's compiler (step 3). Without it, it changes no
setting, and you choose the compiler yourself.

If the engine is in Perforce, check those ten files out first (`p4 edit`). The installer clears
the read-only flag on them anyway, so that the build works before you submit. Running it again
changes nothing. `-Check` reports whether every edit is in place; with `-Project`, it also says which
compiler the project's builds will use and which file sets it.

After an engine upgrade, run it again. If an edit no longer finds its place in the new UBT, the
installer stops, changes nothing and names the edit. [ubt-compiler-jcc.md](ubt-compiler-jcc.md)
explains how to fix it.

## 3. Choose the compiler

`-Project` in step 2 does this: in the project's `Config\DefaultEngine.ini` it sets (keeping the line
it replaces, often `Compiler=Default`, as a comment):

```ini
[/Script/WindowsTargetPlatform.WindowsTargetSettings]
Compiler=Jcc
```

This is where Epic expects a project to choose its compiler. Check it in with the engine change and
the package, and every machine, UGS and Horde build the project with Jcc, with no argument; other
projects on the same engine keep their own setting. For one build only, pass `-Compiler=Jcc`.

A `<WindowsPlatform><Compiler>` in any `BuildConfiguration.xml` (per user, or the engine's or
project's `Saved` folder) outranks the ini; `-Check -Project` names such a file if one is in the way.

## Check that it works

Build as usual, from the IDE or with `Build.bat`. UBT's log says:

```
Compiler=Jcc: using D:\Dev\MyGame\ThirdParty\JCC (version 2026-12-14-abc1234)
```

`%LOCALAPPDATA%\JCC\frontend.log` has one line per C++ file (in a build that UBA
distributes through Horde, one file per C++ file in `frontend-uba` beside it instead; see
[distributed-builds.md](distributed-builds.md)):

- `ours` means our frontend compiled the file. The line then says who made the machine code: `backend: ours`, or
  `backend: LLVM:` and why.
- `clang-cl` means the package's own LLVM compiled it, and the line says why. A file our
  frontend can't handle yet still compiles, so the build completes either way. A source file in which our
  frontend finds an error goes to that LLVM too, which decides whether it is one. So does one with a warning that `-Werror`
  or `/WX` makes an error. An error that both find is told in our words, and one that only clang has in clang's. Other
  warnings are our own, in the same form, with clang's flag name behind them.
- `error` means that nothing compiled it, for example because the machine ran out of memory. The line says why.

If you suspect our machine code of a fault, build once with `JCC_BACKEND=llvm` set in the environment, or set
`backend = llvm` in the package's `Win64\toolchain\bin\jcc.cfg`: LLVM then makes all of it, and Unreal Build Tool recompiles.

Jcc keeps its objects in folders of their own: `Intermediate\Build\Win64\x64\UnrealEditorJcc`
next to `UnrealEditor` (as IWYU builds use `UnrealEditorIWYU`). So the first build with Jcc
compiles everything once. Expect about the time of a full clean build: a real-world UE editor
(1,848 compiles, full debug info) took 60 minutes on a 14-core machine. Later builds are
incremental as usual, and switching between Jcc and your usual compiler compiles nothing again.
Each switch relinks, because both write the same binaries: about 2 minutes for that editor.

To check the result, start the editor once without a window:

```powershell
Engine\Binaries\Win64\UnrealEditor-Cmd.exe <path to .uproject> -nullrhi -unattended -nosplash -ExecCmds="QUIT_EDITOR"
```

It should exit with 0, and its log should have `Engine is initialized` and no `Error:` lines.

Then cook once, the way the project does it. A cook fails on any error the editor logs, so it finds a setting that a
build does not. [agent-install-jcc.md](agent-install-jcc.md#every-place-that-names-the-compiler) lists every place that
names the compiler, for when a cook complains about it.

If the package is missing or incomplete, UBT warns `Compiler=Jcc: ...` with the reason, then
stops because it found no Jcc toolchain.

## Switch back

- For one build, pass `-Compiler=VisualStudio2022` (or your usual compiler).
- For good, put back the project's old `Compiler=` line (the comment above `Compiler=Jcc` has
  it). You can leave the engine change in: builds without `Compiler=Jcc` don't use it. To take
  everything out, run `install-jcc.ps1 -Project <path to .uproject> -Uninstall`, which restores the
  line and rebuilds UBT.
- Switching back compiles nothing that the other compiler built before: its objects are still in
  its own folders. Every module is relinked once.
- The `UnrealEditorJcc` folders can be deleted to get the disk space back.
- `jcc-build` only schedules UBT's actions, with whatever compiler the build uses. To use UBT's
  own executor for one build, set `JCC_BUILD_DISABLE=1`.

## Updating

Download the new release and replace the `JCC` folder. If the new release's
`jcc-package.txt` has a different `format` from the old one, run `install-jcc.ps1` again. UBT's
warning says so when this is needed. Under Perforce, check the UBT files out first, as in step 2.

A new release recompiles everything the old one compiled, as a new MSVC does: UBT records the
package's `version` with each compile (`20.1.8 jcc <version>`, edit 14 in
[ubt-compiler-jcc.md](ubt-compiler-jcc.md)), and an object recorded with another version is out of date.
Format 5 added that record, so an engine installed from an earlier package needs `install-jcc.ps1`
once more. Until then UBT does not use the new package, and its warning says why. (Before format 5, a new release
recompiled nothing, and objects from the old compiler stayed in the build.)

Don't run UBT with `-WriteOutdatedActions` between replacing the package and the next build. It compiles nothing but
records the new version for every object, so that build skips them. If it happened, delete the `<Target>Jcc`
intermediate folders.

The package folder is a download, not source: replace it whole, never merge a new release into an old
folder. Check it in only so that other machines, UGS and Horde get it with the engine change; then
submit each update as one change, with added and deleted files (`p4 reconcile`).
