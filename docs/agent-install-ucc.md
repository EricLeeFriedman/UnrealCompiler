# Agent instructions: switch an Unreal project to Compiler=Ucc

Follow these steps in order on the Windows machine that builds the project. Check the result after
every step, and stop at the first check that fails: report the step, the command, and its full
output. Do not work around a failed check by editing engine files by hand. People should read
[use-compiler-ucc.md](use-compiler-ucc.md) instead; it has the same steps with background.

## Inputs

Find these before you start, and confirm any you have to guess with the person who asked:

- `ROOT`: the folder that holds `Engine\` (for example `D:\Dev\MyGame`).
- `PROJECT`: the full path of the `.uproject` file.
- `TARGET`: the editor target to build, usually `<ProjectName>Editor`.
- `PKGDIR`: where the package goes. Default: `ROOT\ThirdParty\UnrealCompiler`. For a single
  project, use `<folder of PROJECT>\ThirdParty\UnrealCompiler` instead.

Check that:

- `ROOT\Engine\Build\Build.version` exists, with `"MajorVersion": 5` and `"MinorVersion": 8`.
- The host is Windows x64.
- `ROOT\Engine\Source\Programs\UnrealBuildTool` exists. The engine must be a source build.

## 1. Record the starting state

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT" -WriteOutdatedActions="$env:TEMP\ucc-before.json"
```

Run this from `ROOT`. It plans the build and runs no compiles.

- It must exit with 0.
- Note the compiler it reports. Rollback goes back to that compiler.

If the engine is under Perforce, run `p4 opened` and note the files already open, so that you
open nothing else by accident.

## 2. Get the package

```powershell
gh release download --repo EricLeeFriedman/UnrealCompiler --pattern UnrealCompiler-Win64.zip --dir $env:TEMP\ucc
Expand-Archive $env:TEMP\ucc\UnrealCompiler-Win64.zip -DestinationPath (Split-Path $PKGDIR) -Force
```

Don't add `PKGDIR` to Perforce or git: it is a download. If `PKGDIR` already exists, move it aside first, for example to `PKGDIR.old`. Don't merge an old
package and a new one.

Check that:

- `PKGDIR\ucc-package.txt` exists and has a `format =` line.
- `PKGDIR\Win64\toolchain\bin\ucc.exe`, `PKGDIR\Win64\toolchain\llvm\bin\clang-cl.exe` and
  `PKGDIR\Engine\install-ucc.ps1` exist.

## 3. Apply the engine change

If the engine is in Perforce, open the nine files first:

```powershell
p4 edit Engine/Source/Programs/UnrealBuildTool/Platform/Windows/UEBuildWindows.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/MicrosoftPlatformSDK.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/VCEnvironment.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/VCCompileAction.cs Engine/Source/Programs/UnrealBuildTool/Executors/ExecutorFactory.cs Engine/Source/Programs/UnrealBuildTool/System/HotReload.cs Engine/Source/Programs/UnrealBuildTool/Configuration/UEBuildTarget.cs Engine/Source/Programs/UnrealBuildTool/Configuration/Rules/TargetRules.cs Engine/Source/Programs/UnrealBuildTool/Configuration/Descriptors/TargetDescriptor.cs
```

Also open the project's `<folder of PROJECT>\Config\DefaultEngine.ini` (`p4 edit`), since the installer
sets the compiler there. Then run the installer:

```powershell
powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-ucc.ps1 -Engine $ROOT -Project $PROJECT
powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-ucc.ps1 -Engine $ROOT -Project $PROJECT -Check
```

`-Project` makes Ucc the project's compiler where Epic expects a project to choose it: `Compiler=Ucc`
under `[/Script/WindowsTargetPlatform.WindowsTargetSettings]` in `Config\DefaultEngine.ini`. The line
it replaces (often `Compiler=Default`) stays above it as a `; UnrealCompiler: was ...` comment.
Once that file is checked in, every machine, UGS and Horde build the project with Ucc, and other
projects on the same engine are unaffected.

Check that:

- The first command prints `install_ucc: installed into <ROOT>`, then "Rebuilding UnrealBuildTool"
  with no error after it. Nothing else is needed for distributed builds through Horde: the
  executor signs in to Horde the way UBT does ([distributed-builds.md](distributed-builds.md)).
- The first command also prints `install_ucc: <...>\Config\DefaultEngine.ini: Compiler=Ucc`.
- The second prints `install_ucc: <ROOT>: applied`, then
  `install_ucc: compiler: Ucc, set in <...>\Config\DefaultEngine.ini`, and exits with 0.

If `-Check` instead reports another compiler `set in` a `BuildConfiguration.xml` (under AppData,
Documents, ProgramData, `Engine\Saved` or the project's `Saved`), that file outranks the ini and builds
will not use Ucc. Report the file and its setting and ask the person before changing it.

If the installer says an edit's anchor was not found, the engine's UBT differs from the one it
knows. The installer has changed nothing, so stop and report its message. The fix is in
[ubt-compiler-ucc.md](ubt-compiler-ucc.md).

If UBT fails to compile, report the C# errors as they are. Then roll back (below) and stop.

## 4. Plan a build with Compiler=Ucc

The same command as step 1, with no `-Compiler=` argument: the build must pick Ucc by itself.

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT" -WriteOutdatedActions="$env:TEMP\ucc-check.json"
```

Check that:

- The log has `Compiler=Ucc: using <PKGDIR> (version ...)`.
- In `ucc-check.json`, the `CommandPath` of compile actions is
  `<PKGDIR>\Win64\toolchain\bin\ucc.exe`.

- Compile outputs (`ProducedItems`) are under `Intermediate\Build\Win64\x64\<Target>Ucc\`,
  for example `UnrealEditorUcc`: Ucc's own folders, apart from the other compiler's.

Expect `ucc-check.json` to list every compile and link of the target on the first install: its
folders start empty. That is not a failure. After an update to a new package, this list can be
longer than what the build then runs.

## 5. Build once with Compiler=Ucc

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT"
```

This is a full build: plan for roughly a clean build's time (a real-world UE editor, 1,848 compiles
with full debug info, took 60 minutes on 14 cores). Run it in the background and wait for it.

Report:

- The exit code and the build time.
- From `%LOCALAPPDATA%\UnrealCompiler\frontend.log`: the number of lines that start with `ours`,
  the number of other lines, and the five most common reasons on the other lines.

A build error that the normal compiler does not give is a finding. Report the file and the error
message.

Then start the editor once without a window, from `ROOT`:

```powershell
Engine\Binaries\Win64\UnrealEditor-Cmd.exe "$PROJECT" -nullrhi -unattended -nosplash -ExecCmds="QUIT_EDITOR" -abslog="$env:TEMP\ucc-editor.log"
```

It must exit with 0, and `ucc-editor.log` must have `Engine is initialized` and no `Error:` lines.
A crash or an error here that a build with the normal compiler does not have is a finding.

## 6. Submitting

Don't submit or commit anything unless the person asks you to. When they do, submit together: the
nine UBT files, `Engine\Restricted\UnrealCompiler\`, the package folder (`PKGDIR`) and the
project's `DefaultEngine.ini`. A machine that syncs the ini without the engine change fails to
read `Compiler=Ucc`.

## Rollback

Undo only the steps that you did, in reverse order:

1. Run `powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-ucc.ps1 -Engine $ROOT -Project $PROJECT -Uninstall`.
   It prints `install_ucc: removed from <ROOT>`, puts back the project's `Compiler=` line it
   replaced (`... Compiler=Ucc taken out`), and rebuilds UBT. Under Perforce, `p4 revert` of the ini
   does the same. Then the same command with
   `-Check` must list every edit as `not applied`. Under Perforce, also `p4 revert` the nine
   files you opened in step 3.
2. Delete `PKGDIR`, and put `PKGDIR.old` back if you moved one aside.
3. Repeat step 1 (record the starting state). It must report the same compiler as before.

The next build with the old compiler relinks every module, but its objects are untouched in its
own folders, so it compiles only what changed meanwhile. The `<Target>Ucc` intermediate folders
can be deleted.
