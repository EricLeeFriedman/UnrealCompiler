# The UBT change for Compiler=Ucc, and carrying it to a new engine

Written for whoever upgrades the engine, a person or an agent. `tools/engine/install_ucc.py`
makes this change; this page says what it is, so it can be checked and carried forward when an
engine upgrade moves the lines it anchors to. Checked against UE 5.8.4
(`EricLeeFriedman/UnrealEngine`, commit `f45729c0b6`).

## The procedure

1. Run the check against the new engine:

   ```powershell
   python tools\engine\install_ucc.py --engine <engine root> --check
   ```

   On an engine that was never patched it lists every edit as "not applied". That is expected.
   What matters is whether any line says **"no line containing ..."**: those are anchors the new
   UBT no longer has.
2. If no anchor is missing, apply and rebuild: `tools\engine\install-ucc.ps1 -Engine <engine root>`.
   Then go to [Verify](#verify).
3. If an anchor is missing, find where the new UBT does the same job, using the table below:
   search for `ClangCustom`. Our compiler copies ClangCustom everywhere, so wherever ClangCustom
   moved, Ucc's line goes beside it. Change the `Edit` in `install_ucc.py` (its `anchor`,
   `within`, or the inserted line) and run `python -m unittest discover -s tools/engine -p "test_*.py"`.
   Update the stand-in lines in `test_install_ucc.py` to the new engine's wording if they changed.
   Then commit, and go to step 2.
4. If UBT gained a new place that lists the Clang family by name (search
   `WindowsCompiler.ClangCustom` across `Engine/Source/Programs/UnrealBuildTool`, and compare with
   the list below), add an `Edit` for it.

Every inserted line ends with `// UnrealCompiler: ucc`, so `grep -rn "UnrealCompiler: ucc"`
shows the whole change in an engine, and `--uninstall` removes exactly those lines.

## The edits

All paths are under `Engine/Source/Programs/UnrealBuildTool/`.

| # | File | Find (`within`, then `anchor`) | Insert | Why |
|---|---|---|---|---|
| 1 | `Platform/Windows/UEBuildWindows.cs` | in `public enum WindowsCompiler`, the line `ClangCustom,` | after it: `Ucc,` (with a `<summary>` line) | the compiler's name. It must come before `VisualStudio2022`: `IsMSVC()` is `Compiler >= VisualStudio2022`, and `VisualStudioUnsupported` must stay last |
| 2 | same | `public static bool IsClang(this WindowsCompiler Compiler)` | first line of its body: `if (Compiler == WindowsCompiler.Ucc) { return true; }` | UBT writes clang-cl's arguments, makes clang PCHs, adds clang's runtime libraries and `-resource-dir` |
| 3 | same | in `GetVisualStudioCompilerVersionName()`, `case WindowsCompiler.ClangCustom:` | after it: `case WindowsCompiler.Ucc:` | that switch throws for a compiler it does not list |
| 4 | `Platform/Windows/MicrosoftPlatformSDK.cs` | in `FindToolChainInstallations(`, `else if (Compiler == WindowsCompiler.Intel)` | before it: `else if (Compiler == WindowsCompiler.Ucc) { ... UccPackage.FindToolChainDirectory(Logger) ... AddClangToolChain(UccDir, UccPackage.CompilerFile(UccDir), ...) }` | where the toolchain is. `AddClangToolChain` reads `bin\ucc.exe`'s file version (our frontend reports 20.1.8) and checks it is an x64 program |
| 5 | `Platform/Windows/VCEnvironment.cs` | in `GetCompilerToolPath(`, `else if (Compiler == WindowsCompiler.ClangCustom)` | before it: `else if (Compiler == WindowsCompiler.Ucc) { return UccPackage.CompilerFile(CompilerDir); }` (`bin\ucc.exe`) | the compiler UBT runs, by its own name |
| 6 | same | in `GetLinkerToolPath(`, the line ending `WindowsCompiler.ClangCustom) && bAllowClangLinker)` | before it: `else if (Compiler == WindowsCompiler.Ucc && bAllowClangLinker) { return <bin>\lld-link.exe; }` | the linker, when UBT links Clang builds with lld-link (its default) |
| 7 | `System/HotReload.cs` | in `IsLiveCodingAction(`, in `PatchActionGraphForLiveCoding(` and after `// Update dependency file path for cl or clang-cl`: the first line with `"clang-cl.exe"` | after each: the same test for `UccPackage.CompilerFileName` (`ucc.exe`), with the same `\|\|` or `&& !` | live coding patches only compiles of compilers it knows by file name |
| 8 | `Configuration/UEBuildTarget.cs` | in `public enum UnrealIntermediateEnvironment`, `ProfilingCompile,` | after it: `Ucc,` (with a `<summary>` line) | Ucc's own intermediate environment, as IWYU and non-unity builds have theirs |
| 9 | same | in `GetTargetIntermediateFolderName(`, `case UnrealIntermediateEnvironment.ProfilingCompile:` | before it: `case UnrealIntermediateEnvironment.Ucc: TargetFolderName += "Ucc"; break;` | its folders: `Intermediate/Build/Win64/x64/UnrealEditorUcc`, so Ucc and MSVC objects never overwrite each other |
| 10 | `Configuration/Rules/TargetRules.cs` | `else if (IntermediateEnvironment == UnrealIntermediateEnvironment.Default)` | first line of its body: `if (Platform == UnrealTargetPlatform.Win64 && WindowsPlatform.Compiler == WindowsCompiler.Ucc) { IntermediateEnvironment = UnrealIntermediateEnvironment.Ucc; }` | the target uses it when its compiler is Ucc; IWYU and non-unity, set just after, still win |
| 11 | `Configuration/Descriptors/TargetDescriptor.cs` | in `public UnrealIntermediateEnvironment IntermediateEnvironment`, `return UnrealIntermediateEnvironment.Default;` | before it: `if (UccPackage.UsesUcc(this)) { return UnrealIntermediateEnvironment.Ucc; }` | UBT finds a target's makefile with the descriptor's environment, before the rules exist. `UsesUcc` reads the compiler as `WindowsTargetRules` does: the command line, then BuildConfiguration.xml, then the project's Engine ini |
| 12 | `Executors/ExecutorFactory.cs` | `public ActionExecutor GetExecutor(` | first line of its body: `{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(targetDescriptors, logger); if (uccBuild != null) { return uccBuild; } }` | the ucc-build executor, when a package is found |
| 13 | same | `public ActionExecutor? PrecreateExecutor(` | the same line | UBT asks here first for most builds |
| 14 | `Platform/Windows/VCCompileAction.cs` | in `public VCCompileAction(VCEnvironment environment)`, `CompilerVersion = environment.CompilerVersion.ToString();` | after it: `if (CompilerType == WindowsCompiler.Ucc) { CompilerVersion = UccPackage.CompileVersion(CompilerVersion, environment.CompilerPath); }` | UBT recompiles an object when the command's recorded version changes. `ucc.exe`'s file version is always clang's (20.1.8), so this adds the package's own version (`20.1.8 ucc 2026-12-20-25d7dd36`): moving to another package recompiles everything the old one compiled, as moving to another MSVC does |
| 15 | `Platform/Windows/UEBuildWindows.cs` | `base.GetExternalBuildMetadata(ProjectFile, Metadata);` | after it: `Metadata.Append(UccPackage.BuildMetadata(ProjectFile));` | the versions of edit 14 are only worked out when UBT makes a target's makefile, and it uses the makefile again for as long as this text is the same. With the package's version and the backend in the text, a changed `ucc.cfg`, `UCC_BACKEND` or package is seen by the next build. Without a package nothing is added |

And two files, copied to `Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/`
(UBT's project compiles `Restricted/*/Source/Programs/UnrealBuildTool/**/*.cs`):

- `UccPackage.cs`: finding and checking the package, the compiler's name, and whether a target
  builds with Ucc, and the package's version for each compile (used by edits 4, 5, 7, 11, 12, 13, 14 and 15).
- `UccBuildExecutor.cs`: the UBT executor that hands each build's actions to `ucc-build`, the
  build scheduler.

If a new UBT stops compiling the Restricted folder, check `UnrealBuildTool.csproj` for the
`Restricted/*/Source/Programs/UnrealBuildTool/**/*.cs` include; the two files can also go
anywhere under `Engine/Source/Programs/UnrealBuildTool/` instead (adjust `RESTRICTED` in
`install_ucc.py`).

Places that need nothing, because they go through `IsClang()` or treat ClangCustom no
differently from Clang: `VCToolChain.cs` (arguments, PCH, the resource directory),
`VCEnvironment.cs`'s include and library paths, and project file generation. Two lines in
`VCToolChain.cs` test `Compiler == WindowsCompiler.Clang` alone for linker details; ClangCustom
does not get them either.

## Verify

The installer edits no config on its own. With `--project` it sets `Compiler=Ucc` in the project's
`Config/DefaultEngine.ini` (keeping the replaced line as a `; UnrealCompiler: was` comment;
`--uninstall --project` restores it). That is project config, not engine source, and needs nothing
on an upgrade. UBT applies BuildConfiguration.xml after the ini (`TargetRules.cs`:
`ConfigCache.ReadSettings`, then `XmlConfig.ApplyTo`), and `-Compiler=` after both, so either can
override the project's choice; `--check --project` prints the compiler a build will use and the
file that sets it.

CI's "UBT with Compiler=Ucc" job applies the change to the pinned engine's UBT
(`tools/engine/engine.lock.json`) and compiles it, on every change to `tools/engine/`. It needs the
repository secret `UE_FORK_TOKEN`, a token that can read the engine fork; without it the job warns
and passes. When moving to a new engine version, update the lock file first and let that job
show what no longer applies or compiles. On a machine:

After applying and rebuilding UBT:

1. `install_ucc.py --check` prints `applied`.
2. With the package in place, plan a build with `Compiler=Ucc` without running it:

   ```powershell
   Engine\Build\BatchFiles\Build.bat <Project>Editor Win64 Development -Project=<path>.uproject -Compiler=Ucc -WriteOutdatedActions=ucc-check.json
   ```

   UBT's log has `Compiler=Ucc: using <package> (version ...)`, and every compile in
   `ucc-check.json` has `CommandPath` `<package>\Win64\toolchain\bin\ucc.exe`.
3. Build one module, then look at `%LOCALAPPDATA%\UnrealCompiler\frontend.log`: lines starting
   `ours` are files our frontend compiled.
4. Without the package (rename the folder), the same command warns
   `Compiler=Ucc: no package found in ...` and UBT stops with no Ucc toolchain; a build without
   `Compiler=Ucc` is unaffected and `UccBuildExecutor` reports `not used`.

## Why an engine change and not a plugin

UBT chooses compilers from the `WindowsCompiler` enum and executors from a fixed list, and
neither has an extension point a plugin or a Restricted folder can add to. ClangCustom with
`LLVM_CUSTOM_PATH` would need no engine change, but it needs an environment variable on every
machine and in every IDE and build agent, and it presents our compiler as another LLVM. A
compiler of our own is named in the project's own config and found next to the project.
