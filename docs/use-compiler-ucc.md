# Use Compiler=Ucc in your project

How to switch an Unreal Engine 5.8 project on Windows to our compiler, and back. It takes three
steps: download the package, apply a small change to the engine's Unreal Build Tool (UBT), and set
`Compiler=Ucc`. An agent can follow [agent-install-ucc.md](agent-install-ucc.md) for the same
steps, with a check after each one. The details are in [packaging.md](packaging.md).

You need:

- Unreal Engine 5.8 built from source, with Windows x64 as the host. The UBT change was made
  against 5.8.4.
- The Windows SDK and MSVC's libraries, which every Windows build of the engine uses already.
  The package brings its own compiler and linker (LLVM 20.1.8). It does not use a Visual Studio
  or LLVM compiler installed on the machine.

## 1. Download the package

Get `UnrealCompiler-Win64.zip` from this repository's
[latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest), in a browser
or with the GitHub CLI:

```powershell
gh release download --repo EricLeeFriedman/UnrealCompiler --pattern UnrealCompiler-Win64.zip
```

Unzip it so that the `UnrealCompiler` folder sits in one of these places (the first that exists
wins):

| Where | When |
|---|---|
| `<project>\ThirdParty\UnrealCompiler` | one project |
| `<project>\Source\ThirdParty\UnrealCompiler` | one project, with its other source |
| `<root>\ThirdParty\UnrealCompiler` | every project of an engine; `<root>` is the folder that holds `Engine\` |
| `<root>\Engine\Source\ThirdParty\UnrealCompiler` | the same, inside the engine |
| anywhere, named by the environment variable `UCC_ROOT` | testing a package |

`<project>` is the folder that holds the `.uproject` file. With the engine and the project side by
side in one folder, such as `D:\Dev\MyGame\Engine` and `D:\Dev\MyGame\MyGame`, use
`D:\Dev\MyGame\ThirdParty\UnrealCompiler`.

To build the package yourself instead, see [packaging.md](packaging.md#making-a-package).

## 2. Apply the engine change, once per engine

```powershell
powershell -ExecutionPolicy Bypass -File <package>\Engine\install-ucc.ps1
```

It finds the engine in the folders above the package. If the package is not under the engine's
folder, pass `-Engine <the folder that holds Engine\>`. It runs the installer with the engine's
own Python and then rebuilds UBT.

The installer adds `Compiler=Ucc` and `ucc-build`, the build scheduler. It makes fifteen marked
edits in eight UBT files and adds two files:

- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\UEBuildWindows.cs`
- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\MicrosoftPlatformSDK.cs`
- `Engine\Source\Programs\UnrealBuildTool\Platform\Windows\VCEnvironment.cs`
- `Engine\Source\Programs\UnrealBuildTool\Executors\ExecutorFactory.cs`
- `Engine\Source\Programs\UnrealBuildTool\System\HotReload.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\UEBuildTarget.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\Rules\TargetRules.cs`
- `Engine\Source\Programs\UnrealBuildTool\Configuration\Descriptors\TargetDescriptor.cs`
- new: `Engine\Restricted\UnrealCompiler\Source\Programs\UnrealBuildTool\UccPackage.cs` and
  `UccBuildExecutor.cs`

It also makes Ucc the compiler for every build of this engine on this machine, by setting
`<WindowsPlatform><Compiler>Ucc</Compiler></WindowsPlatform>` in
`Engine\Saved\UnrealBuildTool\BuildConfiguration.xml`, merged into whatever that file already holds.
That file outranks the project's ini, so UGS, the IDE and `Build.bat` all use Ucc with nothing else
to set. Pass `-NoCompilerSetting` to leave the compiler alone and choose it yourself (step 3).

If the engine is in Perforce, check those eight files out first (`p4 edit`). The installer clears
the read-only flag on them anyway, so that the build works before you submit. Running it again
changes nothing. `-Check` reports whether every edit is in place, and which compiler builds will
use and which file sets it. A per-user `BuildConfiguration.xml` (in AppData or Documents) outranks
the engine's, so if `-Check` names one with another compiler, change or remove that setting.

After an engine upgrade, run it again. If an edit no longer finds its place in the new UBT, the
installer stops, changes nothing and names the edit. [ubt-compiler-ucc.md](ubt-compiler-ucc.md)
explains how to fix it.

## 3. Choose the compiler (optional)

Step 2 already did this for this machine. To share the choice with everyone who builds the project
instead, or after `-NoCompilerSetting`, set it in the project's `Config\DefaultEngine.ini`:

```ini
[/Script/WindowsTargetPlatform.WindowsTargetSettings]
Compiler=Ucc
```

Alternatively, set `<WindowsPlatform><Compiler>Ucc</Compiler></WindowsPlatform>` in
`BuildConfiguration.xml`, which applies to every project on the machine, or pass `-Compiler=Ucc`
on one build's command line.

## Check that it works

Build as usual, from the IDE or with `Build.bat`. UBT's log says:

```
Compiler=Ucc: using D:\Dev\MyGame\ThirdParty\UnrealCompiler (version 2026-12-14-abc1234)
```

`%LOCALAPPDATA%\UnrealCompiler\frontend.log` has one line per C++ file (in a build that UBA
distributes through Horde, one file per C++ file in `frontend-uba` beside it instead; see
[distributed-builds.md](distributed-builds.md)):

- `ours` means our frontend compiled the file.
- Any other line means the package's own LLVM compiled it, and the line says why. A file our
  frontend can't handle yet still compiles, so the build completes either way.

Ucc keeps its objects in folders of their own: `Intermediate\Build\Win64\x64\UnrealEditorUcc`
next to `UnrealEditor` (as IWYU builds use `UnrealEditorIWYU`). So the first build with Ucc
compiles everything once. Expect about the time of a full clean build: a real-world UE editor
(1,848 compiles, full debug info) took 60 minutes on a 14-core machine. Later builds are
incremental as usual, and switching between Ucc and your usual compiler compiles nothing again.
Each switch relinks, because both write the same binaries: about 2 minutes for that editor.

To check the result, start the editor once without a window:

```powershell
Engine\Binaries\Win64\UnrealEditor-Cmd.exe <path to .uproject> -nullrhi -unattended -nosplash -ExecCmds="QUIT_EDITOR"
```

It should exit with 0, and its log should have `Engine is initialized` and no `Error:` lines.

If the package is missing or incomplete, UBT warns `Compiler=Ucc: ...` with the reason, then
stops because it found no Ucc toolchain.

## Switch back

- For one build, pass `-Compiler=VisualStudio2022` (or your usual compiler).
- For good, run `install-ucc.ps1 -Uninstall`. It takes the engine change out, puts back the
  compiler setting `Engine\Saved\UnrealBuildTool\BuildConfiguration.xml` had before, and rebuilds
  UBT. To keep the engine change but stop using Ucc, change `Compiler` in that file instead (and
  take `Compiler=Ucc` out of `DefaultEngine.ini` if you set it there).
- Switching back compiles nothing that the other compiler built before: its objects are still in
  its own folders. Every module is relinked once.
- The `UnrealEditorUcc` folders can be deleted to get the disk space back.
- `ucc-build` only schedules UBT's actions, with whatever compiler the build uses. To use UBT's
  own executor for one build, set `UCC_BUILD_DISABLE=1`.

## Updating

Download the new release and replace the `UnrealCompiler` folder. If the new release's
`ucc-package.txt` has a different `format` from the old one, run `install-ucc.ps1` again. UBT's
warning says so when this is needed. Under Perforce, check the UBT files out first, as in step 2.

A new release usually costs only the files it compiles differently. A release that changes the
compiler's path (format 4 renamed it from `bin\clang-cl.exe` to `bin\ucc.exe`) relinks every
module once.

The package folder is a download, not source: don't add it to Perforce or git.
