# Agent instructions: switch an Unreal project to Compiler=Jcc

Follow these steps in order on the Windows machine that builds the project. Check the result after
every step, and stop at the first check that fails: report the step, the command, and its full
output. Do not work around a failed check by editing engine files by hand. People should read
[use-compiler-jcc.md](use-compiler-jcc.md) instead; it has the same steps with background.

If the project already builds with Jcc (`PKGDIR\jcc-package.txt` exists and `install-jcc.ps1 -Check`
reports `compiler: Jcc`), you are updating to a new release: follow [Updating](#updating) instead of
steps 1 to 6. If it still builds with `Compiler=Ucc`, the compiler's old name, follow
[Moving from the old names](#moving-from-the-old-names).

## Inputs

Find these before you start, and confirm any you have to guess with the person who asked:

- `ROOT`: the folder that holds `Engine\` (for example `D:\Dev\MyGame`).
- `PROJECT`: the full path of the `.uproject` file.
- `TARGET`: the editor target to build, usually `<ProjectName>Editor`.
- `PKGDIR`: where the package goes. Default: `ROOT\ThirdParty\JCC`. For a single
  project, use `<folder of PROJECT>\ThirdParty\JCC` instead.

Check that:

- `ROOT\Engine\Build\Build.version` exists, with `"MajorVersion": 5` and `"MinorVersion": 8`.
- The host is Windows x64.
- `ROOT\Engine\Source\Programs\UnrealBuildTool` exists. The engine must be a source build.

## 1. Record the starting state

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT" -WriteOutdatedActions="$env:TEMP\jcc-before.json"
```

Run this from `ROOT`. It plans the build and runs no compiles.

- It must exit with 0.
- Note the compiler it reports. Rollback goes back to that compiler.

If the engine is under Perforce, run `p4 opened` and note the files already open, so that you
open nothing else by accident.

## 2. Get the package

```powershell
gh release download --repo EricLeeFriedman/UnrealCompiler --pattern JCC-Win64.zip --dir $env:TEMP\jcc
Expand-Archive $env:TEMP\jcc\JCC-Win64.zip -DestinationPath (Split-Path $PKGDIR) -Force
```

Don't add `PKGDIR` to Perforce or git now: step 6 says when it is submitted. If `PKGDIR` already
exists, move it aside first, for example to `PKGDIR.old`. Don't merge an old package and a new one.

Check that:

- `PKGDIR\jcc-package.txt` exists and has a `format =` line.
- `PKGDIR\Win64\toolchain\bin\jcc.exe`, `PKGDIR\Win64\toolchain\llvm\bin\clang-cl.exe` and
  `PKGDIR\Engine\install-jcc.ps1` exist.

## 3. Apply the engine change

If the engine is in Perforce, open the ten files first:

```powershell
p4 edit Engine/Source/Programs/UnrealBuildTool/Platform/Windows/UEBuildWindows.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/MicrosoftPlatformSDK.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/VCEnvironment.cs Engine/Source/Programs/UnrealBuildTool/Platform/Windows/VCCompileAction.cs Engine/Source/Programs/UnrealBuildTool/Executors/ExecutorFactory.cs Engine/Source/Programs/UnrealBuildTool/System/HotReload.cs Engine/Source/Programs/UnrealBuildTool/Configuration/UEBuildTarget.cs Engine/Source/Programs/UnrealBuildTool/Configuration/Rules/TargetRules.cs Engine/Source/Programs/UnrealBuildTool/Configuration/Descriptors/TargetDescriptor.cs Engine/Source/Developer/Windows/WindowsTargetPlatformSettings/Classes/WindowsTargetSettings.h
```

Also open the project's `<folder of PROJECT>\Config\DefaultEngine.ini` (`p4 edit`), since the installer
sets the compiler there. Then run the installer:

```powershell
powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-jcc.ps1 -Engine $ROOT -Project $PROJECT
powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-jcc.ps1 -Engine $ROOT -Project $PROJECT -Check
```

`-Project` makes Jcc the project's compiler where Epic expects a project to choose it: `Compiler=Jcc`
under `[/Script/WindowsTargetPlatform.WindowsTargetSettings]` in `Config\DefaultEngine.ini`. The line
it replaces (often `Compiler=Default`) stays above it as a `; JCC: was ...` comment.
Once that file is checked in, every machine, UGS and Horde build the project with Jcc, and other
projects on the same engine are unaffected.

Check that:

- The first command prints `install_jcc: installed into <ROOT>`, then "Rebuilding UnrealBuildTool"
  with no error after it. Nothing else is needed for distributed builds through Horde: the
  executor signs in to Horde the way UBT does ([distributed-builds.md](distributed-builds.md)).
- The first command also prints `install_jcc: <...>\Config\DefaultEngine.ini: Compiler=Jcc`.
- The second prints `install_jcc: <ROOT>: applied`, then
  `install_jcc: compiler: Jcc, set in <...>\Config\DefaultEngine.ini`, and exits with 0.

If `-Check` instead reports another compiler `set in` a `BuildConfiguration.xml` (under AppData,
Documents, ProgramData, `Engine\Saved` or the project's `Saved`), that file outranks the ini and builds
will not use Jcc. Report the file and its setting and ask the person before changing it.

### Every place that names the compiler

A name that one place has and another does not know can pass a build and still fail a cook, so check them all, in
every update too. This needs no build:

```powershell
Select-String -Path "$(Split-Path $PROJECT)\Config\*.ini", "$(Split-Path $PROJECT)\Config\Windows\*.ini" -Pattern '^\s*Compiler\s*='
Select-String -Path Engine\Source\Programs\UnrealBuildTool\Platform\Windows\UEBuildWindows.cs, Engine\Source\Developer\Windows\WindowsTargetPlatformSettings\Classes\WindowsTargetSettings.h -Pattern '^\s*Jcc\b'
```

| Place | What it must say |
|---|---|
| The project's `Config\DefaultEngine.ini`, and any other `.ini` with a `Compiler=` under the same heading | `Compiler=Jcc` |
| UBT's list, `enum WindowsCompiler` in `UEBuildWindows.cs` | an entry `Jcc` |
| The editor's list, `enum class ECompilerVersion` in `WindowsTargetSettings.h` | an entry `Jcc` |
| Every `BuildConfiguration.xml` (above) | no `Compiler`, or `Jcc` |
| The project's own build scripts and CI jobs, where they pass `-Compiler=` or name the package's folder | `Jcc`, and `PKGDIR` |

Report a place that says something else. If an entry `Jcc` is missing from one of the two lists, `-Check` of an older
package may still say `applied`: use the newest package's installer. The editor reads its list when it is compiled, so
build the editor (step 5) after a change to it.

If the installer says an edit's anchor was not found, the engine's UBT differs from the one it
knows. The installer has changed nothing, so stop and report its message. The fix is in
[ubt-compiler-jcc.md](ubt-compiler-jcc.md).

If UBT fails to compile, report the C# errors as they are. Then roll back (below) and stop.

## 4. Plan a build with Compiler=Jcc

The same command as step 1, with no `-Compiler=` argument: the build must pick Jcc by itself.

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT" -WriteOutdatedActions="$env:TEMP\jcc-check.json"
```

Check that:

- The log has `Compiler=Jcc: using <PKGDIR> (version ...)`.
- In `jcc-check.json`, the `CommandPath` of compile actions is
  `<PKGDIR>\Win64\toolchain\bin\jcc.exe`.

- Compile outputs (`ProducedItems`) are under `Intermediate\Build\Win64\x64\<Target>Jcc\`,
  for example `UnrealEditorJcc`: Jcc's own folders, apart from the other compiler's.

Expect `jcc-check.json` to list every compile and link of the target on the first install: its
folders start empty. That is not a failure. Don't plan a build after an update to a
new package: [Updating](#updating) says why.

## 5. Build once with Compiler=Jcc

```powershell
Engine\Build\BatchFiles\Build.bat $TARGET Win64 Development -Project="$PROJECT"
```

This is a full build: plan for roughly a clean build's time (a real-world UE editor, 1,848 compiles
with full debug info, took 60 minutes on 14 cores). Run it in the background and wait for it.

Report:

- The exit code and the build time.
- From `%LOCALAPPDATA%\JCC\frontend.log`: the number of lines that start with `ours`,
  the number of other lines, and the five most common reasons on the other lines.

A build error that the normal compiler does not give is a finding. Report the file and the error
message.

Then start the editor once without a window, from `ROOT`:

```powershell
Engine\Binaries\Win64\UnrealEditor-Cmd.exe "$PROJECT" -nullrhi -unattended -nosplash -ExecCmds="QUIT_EDITOR" -abslog="$env:TEMP\jcc-editor.log"
```

It must exit with 0, and `jcc-editor.log` must have `Engine is initialized` and no `Error:` lines.
A crash or an error here that a build with the normal compiler does not have is a finding.

Then cook once. A build that passes does not show that a cook does: any error the editor logs while it cooks, also one
about the project's settings, makes the cook fail.

```powershell
Engine\Binaries\Win64\UnrealEditor-Cmd.exe "$PROJECT" -run=Cook -TargetPlatform=Windows -unattended -nosplash -abslog="$env:TEMP\jcc-cook.log"
```

Use the target platform that the project ships: `WindowsClient` or `WindowsServer` for a project with those targets. If
the project has its own cook or package script, run that instead. A first cook can take long, so run it in the
background and wait for it. It must exit with 0. If it doesn't, report every `Error:` line of the log. One that names
the compiler or `ECompilerVersion` means that the places in step 3 don't agree. An error in the project's content that
a cook with the normal compiler has too is not a finding.

## 6. Submitting

Don't submit or commit anything unless the person asks you to. When they do, submit together: the
nine UBT files, the editor's `WindowsTargetSettings.h`, `Engine\Restricted\JCC\`, the package folder (`PKGDIR`) and the
project's `DefaultEngine.ini`. A machine that syncs the ini without the engine change fails to
read `Compiler=Jcc`.

## Updating

Use this when the project already builds with Jcc and you are moving it to a new release. Each
step has the same checks as the install step it names. Run every command from `ROOT`, and stop at
the first check that fails, as above.

1. **Note the old package.** Note the `format =` and `version =` lines of `PKGDIR\jcc-package.txt`.
   If the engine is under Perforce, run `p4 opened` as in step 1, and check whether `PKGDIR` is
   in the depot (`p4 files "$PKGDIR\..."`). If it is, `p4 edit` its files before you replace them.
2. **Swap the package.** Move `PKGDIR` to `PKGDIR.old`, then download and expand the new release
   as in step 2, with the same checks. Note the new `format =` and `version =` lines. If the
   version is the one you noted in 1, the project already has this release: put `PKGDIR.old`
   back and stop.
3. **Check the engine change with the new package's installer.** Use the installer in the new
   `PKGDIR`, not the old one: it compares the engine with the new release's edits.

   ```powershell
   powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-jcc.ps1 -Engine $ROOT -Project $PROJECT -Check
   ```

   - If it prints `install_jcc: <ROOT>: applied` and `compiler: Jcc, set in ...`, and exits with
     0, the engine change is current. Skip to 4. This is the usual case.
   - If it lists problems (an edit `not applied`, or a file under `Engine\Restricted\JCC\`
     that `differs from` the package), the new release changed the engine change. Run step 3 in
     full: under Perforce, open the ten engine files of step 3, the project's `DefaultEngine.ini` and the files
     under `Engine\Restricted\JCC\` first, then run the installer and `-Check` again.
     A `format =` that changed between 1 and 2 always means this.
   - A `BuildConfiguration.xml` or a missing anchor is handled as in step 3.
   - In every case, check [every place that names the compiler](#every-place-that-names-the-compiler).
4. **Don't plan a build.** `-WriteOutdatedActions` runs no compiles, but UBT saves the new version as the one that
   made each object, and leaves the old objects where they are. The next build then takes them for current and skips
   them, so objects of two releases end up in one program. If a plan has run since the package was replaced, delete
   the `<Target>Jcc` folders under `Intermediate\Build\Win64\x64` of the project, its plugins and the engine before
   you build.
5. **Build and cook only where it is needed.** An ordinary update, in which 3 found nothing to change, needs neither
   before it is submitted: the next build, on any machine, recompiles everything the old release compiled. That
   build's log must name the new version: `Compiler=Jcc: using <PKGDIR> (version <new version>)`. A `Compiler=Jcc:`
   warning instead says why UBT can't use the package, for example a format the engine doesn't read: go back to 3.
   If the installer changed `WindowsTargetSettings.h` or `UEBuildWindows.cs` in 3, or a name changed, build, start the
   editor and cook as in step 5 first. Do that in a workspace that nobody builds in for their own work, or let the
   project's CI do it, and look at its result.
6. **Submit** only if the person asks, as in step 6. Submit the new package (under Perforce,
   `p4 reconcile` the `PKGDIR` folder so added and deleted files are included), and, only if you
   ran the installer in 3, the files it changed. Delete `PKGDIR.old` once the update is done (or
   submitted).

To roll back an update, put `PKGDIR.old` back as `PKGDIR`. If you ran the installer in 3, run the
old package's installer (`PKGDIR.old\Engine\install-jcc.ps1` before you move it back), or under
Perforce `p4 revert` the files you opened. The next build's log must
name the old version.

## Moving from the old names

For a project that builds with `Compiler=Ucc`. The steps are in [packaging.md](packaging.md#the-old-names); run them
with these checks:

1. Do steps 1 and 2 above, with the new package in `ThirdParty\JCC` beside the old one.
2. Do step 3. The installer takes the old engine change out and renames the project's setting. Then check
   [every place that names the compiler](#every-place-that-names-the-compiler), and search the project's scripts, CI
   jobs and instructions for the old names: `Compiler=Ucc`, `ThirdParty\UnrealCompiler`, `install-ucc`, `ucc-package.txt`.
   Someone may have added `Ucc` to one of the two lists by hand, and the installer doesn't rename that entry.
3. Do steps 4 and 5, with the cook.
4. Submit as in step 6, with the deletion of the old files in `Engine\Restricted\UnrealCompiler`.

## Rollback

Undo only the steps that you did, in reverse order:

1. Run `powershell -ExecutionPolicy Bypass -File $PKGDIR\Engine\install-jcc.ps1 -Engine $ROOT -Project $PROJECT -Uninstall`.
   It prints `install_jcc: removed from <ROOT>`, puts back the project's `Compiler=` line it
   replaced (`... Compiler=Jcc taken out`), and rebuilds UBT. Under Perforce, `p4 revert` of the ini
   does the same. Then the same command with
   `-Check` must list every edit as `not applied`. Under Perforce, also `p4 revert` the ten
   files you opened in step 3.
2. Delete `PKGDIR`, and put `PKGDIR.old` back if you moved one aside.
3. Repeat step 1 (record the starting state). It must report the same compiler as before.

The next build with the old compiler relinks every module, but its objects are untouched in its
own folders, so it compiles only what changed meanwhile. The `<Target>Jcc` intermediate folders
can be deleted.
