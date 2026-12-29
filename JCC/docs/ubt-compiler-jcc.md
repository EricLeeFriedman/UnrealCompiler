# The UBT change for Compiler=Jcc, and carrying it to a new engine

Written for whoever upgrades the engine, a person or an agent. `tools/engine/install_jcc.py`
makes this change; this page says what it is, so it can be checked and carried forward when an
engine upgrade moves the lines it anchors to. Checked against UE 5.8.4
(`EricLeeFriedman/UnrealEngine`, commit `f45729c0b6`).

## The procedure

1. Run the check against the new engine:

   ```powershell
   python tools\engine\install_jcc.py --engine <engine root> --check
   ```

   On an engine that was never patched it lists every edit as "not applied". That is expected.
   What matters is whether any line says **"no line containing ..."**: those are anchors the new
   UBT no longer has.
2. If no anchor is missing, apply and rebuild: `tools\engine\install-jcc.ps1 -Engine <engine root>`.
   Then go to [Verify](#verify).
3. If an anchor is missing, find where the new UBT does the same job, using the table below:
   search for `ClangCustom`. Our compiler copies ClangCustom everywhere, so wherever ClangCustom
   moved, Jcc's line goes beside it. Change the `Edit` in `install_jcc.py` (its `anchor`,
   `within`, or the inserted line) and run `python -m unittest discover -s tools/engine -p "test_*.py"`.
   Update the stand-in lines in `test_install_jcc.py` to the new engine's wording if they changed.
   Then commit, and go to step 2.
4. If UBT gained a new place that lists the Clang family by name (search
   `WindowsCompiler.ClangCustom` across `Engine/Source/Programs/UnrealBuildTool`, and compare with
   the list below), add an `Edit` for it.

Every inserted line ends with `// JCC: jcc`, so `grep -rn "JCC: jcc"`
shows the whole change in an engine, and `--uninstall` removes exactly those lines.

## The edits

All paths but the last are under `Engine/Source/Programs/UnrealBuildTool/`.

| # | File | Find (`within`, then `anchor`) | Insert | Why |
|---|---|---|---|---|
| 1 | `Platform/Windows/UEBuildWindows.cs` | in `public enum WindowsCompiler`, the line `ClangCustom,` | after it: `Jcc,` (with a `<summary>` line) | the compiler's name. It must come before `VisualStudio2022`: `IsMSVC()` is `Compiler >= VisualStudio2022`, and `VisualStudioUnsupported` must stay last |
| 2 | same | `public static bool IsClang(this WindowsCompiler Compiler)` | first line of its body: `if (Compiler == WindowsCompiler.Jcc) { return true; }` | UBT writes clang-cl's arguments, makes clang PCHs, adds clang's runtime libraries and `-resource-dir` |
| 3 | same | in `GetVisualStudioCompilerVersionName()`, `case WindowsCompiler.ClangCustom:` | after it: `case WindowsCompiler.Jcc:` | that switch throws for a compiler it does not list |
| 4 | `Platform/Windows/MicrosoftPlatformSDK.cs` | in `FindToolChainInstallations(`, `else if (Compiler == WindowsCompiler.Intel)` | before it: `else if (Compiler == WindowsCompiler.Jcc) { ... JccPackage.FindToolChainDirectory(Logger) ... AddClangToolChain(JccDir, JccPackage.CompilerFile(JccDir), ...) }` | where the toolchain is. `AddClangToolChain` reads `bin\jcc.exe`'s file version (our frontend reports 20.1.8) and checks it is an x64 program |
| 5 | `Platform/Windows/VCEnvironment.cs` | in `GetCompilerToolPath(`, `else if (Compiler == WindowsCompiler.ClangCustom)` | before it: `else if (Compiler == WindowsCompiler.Jcc) { return JccPackage.CompilerFile(CompilerDir); }` (`bin\jcc.exe`) | the compiler UBT runs, by its own name |
| 6 | same | in `GetLinkerToolPath(`, the line ending `WindowsCompiler.ClangCustom) && bAllowClangLinker)` | before it: `else if (Compiler == WindowsCompiler.Jcc && bAllowClangLinker) { return <bin>\lld-link.exe; }` | the linker, when UBT links Clang builds with lld-link (its default) |
| 7 | `System/HotReload.cs` | in `IsLiveCodingAction(`, in `PatchActionGraphForLiveCoding(` and after `// Update dependency file path for cl or clang-cl`: the first line with `"clang-cl.exe"` | after each: the same test for `JccPackage.CompilerFileName` (`jcc.exe`), with the same `\|\|` or `&& !` | live coding patches only compiles of compilers it knows by file name |
| 8 | `Configuration/UEBuildTarget.cs` | in `public enum UnrealIntermediateEnvironment`, `ProfilingCompile,` | after it: `Jcc,` (with a `<summary>` line) | Jcc's own intermediate environment, as IWYU and non-unity builds have theirs |
| 9 | same | in `GetTargetIntermediateFolderName(`, `case UnrealIntermediateEnvironment.ProfilingCompile:` | before it: `case UnrealIntermediateEnvironment.Jcc: TargetFolderName += "Jcc"; break;` | its folders: `Intermediate/Build/Win64/x64/UnrealEditorJcc`, so Jcc and MSVC objects never overwrite each other |
| 10 | `Configuration/Rules/TargetRules.cs` | `else if (IntermediateEnvironment == UnrealIntermediateEnvironment.Default)` | first line of its body: `if (Platform == UnrealTargetPlatform.Win64 && WindowsPlatform.Compiler == WindowsCompiler.Jcc) { IntermediateEnvironment = UnrealIntermediateEnvironment.Jcc; }` | the target uses it when its compiler is Jcc; IWYU and non-unity, set just after, still win |
| 11 | `Configuration/Descriptors/TargetDescriptor.cs` | in `public UnrealIntermediateEnvironment IntermediateEnvironment`, `return UnrealIntermediateEnvironment.Default;` | before it: `if (JccPackage.UsesJcc(this)) { return UnrealIntermediateEnvironment.Jcc; }` | UBT finds a target's makefile with the descriptor's environment, before the rules exist. `UsesJcc` reads the compiler as `WindowsTargetRules` does: the command line, then BuildConfiguration.xml, then the project's Engine ini |
| 12 | `Executors/ExecutorFactory.cs` | `public ActionExecutor GetExecutor(` | first line of its body: `{ ActionExecutor? jccBuild = JccBuildExecutor.TryCreate(targetDescriptors, logger); if (jccBuild != null) { return jccBuild; } }` | the jcc-build executor, when a package is found |
| 13 | same | `public ActionExecutor? PrecreateExecutor(` | the same line | UBT asks here first for most builds |
| 14 | `Platform/Windows/VCCompileAction.cs` | in `public VCCompileAction(VCEnvironment environment)`, `CompilerVersion = environment.CompilerVersion.ToString();` | after it: `if (CompilerType == WindowsCompiler.Jcc) { CompilerVersion = JccPackage.CompileVersion(CompilerVersion, environment.CompilerPath); }` | UBT recompiles an object when the command's recorded version changes. `jcc.exe`'s file version is always clang's (20.1.8), so this adds the package's own version (`20.1.8 jcc 2026-12-20-25d7dd36`): moving to another package recompiles everything the old one compiled, as moving to another MSVC does |
| 15 | `Platform/Windows/UEBuildWindows.cs` | `base.GetExternalBuildMetadata(ProjectFile, Metadata);` | after it: `Metadata.Append(JccPackage.BuildMetadata(ProjectFile));` | the versions of edit 14 are only worked out when UBT makes a target's makefile, and it uses the makefile again for as long as this text is the same. With the package's version and the backend in the text, a changed `jcc.cfg`, `JCC_BACKEND` or package is seen by the next build. Without a package nothing is added |
| 16 | `Engine/Source/Developer/Windows/WindowsTargetPlatformSettings/Classes/WindowsTargetSettings.h` (from the top of the engine) | in `enum class ECompilerVersion`, `Default = 0,` | after it: `Jcc = 200 UMETA(DisplayName = "JCC"),` | the editor reads the project's `Compiler=` as this enum. It logs a name it does not know as an error ("import failed for Compiler"), and that error fails every cook. A `Jcc =` line that is already there, added by hand, is left alone and counts as applied |

And two files, copied to `Engine/Restricted/JCC/Source/Programs/UnrealBuildTool/`
(UBT's project compiles `Restricted/*/Source/Programs/UnrealBuildTool/**/*.cs`):

- `JccPackage.cs`: finding and checking the package, the compiler's name, and whether a target
  builds with Jcc, and the package's version for each compile (used by edits 4, 5, 7, 11, 12, 13, 14 and 15).
- `JccBuildExecutor.cs`: the UBT executor that hands each build's actions to `jcc-build`, the
  build scheduler.

If a new UBT stops compiling the Restricted folder, check `UnrealBuildTool.csproj` for the
`Restricted/*/Source/Programs/UnrealBuildTool/**/*.cs` include; the two files can also go
anywhere under `Engine/Source/Programs/UnrealBuildTool/` instead (adjust `RESTRICTED` in
`install_jcc.py`).

Places that need nothing, because they go through `IsClang()` or treat ClangCustom no
differently from Clang: `VCToolChain.cs` (arguments, PCH, the resource directory),
`VCEnvironment.cs`'s include and library paths, and project file generation. Two lines in
`VCToolChain.cs` test `Compiler == WindowsCompiler.Clang` alone for linker details; ClangCustom
does not get them either.

## Verify

The installer edits no config on its own. With `--project` it sets `Compiler=Jcc` in the project's
`Config/DefaultEngine.ini` (keeping the replaced line as a `; JCC: was` comment;
`--uninstall --project` restores it). That is project config, not engine source, and needs nothing
on an upgrade. UBT applies BuildConfiguration.xml after the ini (`TargetRules.cs`:
`ConfigCache.ReadSettings`, then `XmlConfig.ApplyTo`), and `-Compiler=` after both, so either can
override the project's choice; `--check --project` prints the compiler a build will use and the
file that sets it.

CI's "UBT with Compiler=Jcc" job applies the change to the pinned engine's UBT
(`tools/engine/engine.lock.json`) and compiles it, on every change to `tools/engine/`. It needs the
repository secret `UE_FORK_TOKEN`, a token that can read the engine fork; without it the job is
skipped. When moving to a new engine version, update the lock file first and let that job
show what no longer applies or compiles. On a machine:

After applying and rebuilding UBT:

1. `install_jcc.py --check` prints `applied`.
2. With the package in place, plan a build with `Compiler=Jcc` without running it:

   ```powershell
   Engine\Build\BatchFiles\Build.bat <Project>Editor Win64 Development -Project=<path>.uproject -Compiler=Jcc -WriteOutdatedActions=jcc-check.json
   ```

   UBT's log has `Compiler=Jcc: using <package> (version ...)`, and every compile in
   `jcc-check.json` has `CommandPath` `<package>\Win64\toolchain\bin\jcc.exe`. Do this only where the target has no
   objects of an older package yet: planning records the new version for them, and the next build skips them.
3. Build one module, then look at `%LOCALAPPDATA%\JCC\frontend.log`: lines starting
   `ours` are files our frontend compiled.
4. Without the package (rename the folder), the same command warns
   `Compiler=Jcc: no package found in ...` and UBT stops with no Jcc toolchain; a build without
   `Compiler=Jcc` is unaffected and `JccBuildExecutor` reports `not used`.

## Why an engine change and not a plugin

UBT chooses compilers from the `WindowsCompiler` enum and executors from a fixed list, and
neither has an extension point a plugin or a Restricted folder can add to. ClangCustom with
`LLVM_CUSTOM_PATH` would need no engine change, but it needs an environment variable on every
machine and in every IDE and build agent, and it presents our compiler as another LLVM. A
compiler of our own is named in the project's own config and found next to the project.
