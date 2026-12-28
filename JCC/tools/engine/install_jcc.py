#!/usr/bin/env python3
"""Adds JCC to an engine's Unreal Build Tool: the Jcc compiler, and a UBT executor
(JccBuildExecutor) that hands each build to jcc-build, the build scheduler. And to the editor's list of
compilers, which has to know the project's setting.

    python install_jcc.py --engine D:/Dev/MyGame             apply (idempotent)
    python install_jcc.py --engine D:/Dev/MyGame --check     report, change nothing; exit 1 if not applied
    python install_jcc.py --engine D:/Dev/MyGame --uninstall take every change out
    python install_jcc.py --engine D:/Dev/MyGame --project D:/Dev/MyGame/MyGame/MyGame.uproject   apply, and make Jcc the project's compiler

install-jcc.ps1 runs this with the engine's own Python and then rebuilds UBT. The edits are
listed below (EDITS) and in docs/ubt-compiler-jcc.md, which says how to carry them to a new engine
version. Every line added to an engine file ends with MARKER, so uninstalling deletes exactly
those lines and nothing else.

Files:
  Engine/Restricted/JCC/Source/Programs/UnrealBuildTool/  JccPackage.cs, JccBuildExecutor.cs
  (UBT's project compiles Restricted/*/Source/Programs/UnrealBuildTool/**.cs as its own.)
  With --project <.uproject>: Compiler=Jcc in the project's Config/DefaultEngine.ini, under
  [/Script/WindowsTargetPlatform.WindowsTargetSettings], where Epic expects a project to choose its
  compiler. Check it in, and every machine, UGS and Horde builds with Jcc. --uninstall --project puts
  back the line it replaced.
"""

import argparse
import os
import shutil
import stat
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

HERE = Path(__file__).resolve().parent
MARKER = "// JCC: jcc"
OLD_MARKERS = ["// UnrealCompiler: ucc"]  # installs from before the rename to JCC, taken out on every run
UBT = Path("Engine/Source/Programs/UnrealBuildTool")
EDITOR_SETTINGS = Path("Engine/Source/Developer/Windows/WindowsTargetPlatformSettings/Classes/WindowsTargetSettings.h")
RESTRICTED = Path("Engine/Restricted/JCC/Source/Programs/UnrealBuildTool")
SOURCES = ["JccPackage.cs", "JccBuildExecutor.cs"]
# What installs from before the rename put there. UBT compiles every folder under Restricted, so these
# have to go with the old edits they use.
OLD_RESTRICTED = Path("Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool")
OLD_SOURCES = ["UccPackage.cs", "UccBuildExecutor.cs"]


class Edit:
    """Insert `lines` next to the line that contains `anchor`.

    `after` inserts after the anchor line, else before it. `brace` moves past the anchor to the
    next line that is only "{" (a method's body) and inserts after that. `within` narrows the
    search to the part of the file after the first line containing it (a method or an enum),
    so an anchor only has to be unique from there on. `there` is the start of a line that does the
    edit's job where someone added it by hand, with no MARKER: the file is then left as it is."""

    def __init__(self, file, anchor, lines, *, after=True, brace=False, within=None, there=None, root=UBT, why=""):
        self.file, self.anchor, self.lines = root / file, anchor, lines
        self.after, self.brace, self.within, self.there, self.why = after, brace, within, there, why

    def by_hand(self, lines) -> bool:
        """Whether `lines`, without our own, have it already."""
        return self.there is not None and any(line.strip().startswith(self.there) for line in lines)


EDITS = [
    # 1. The compiler's name. Before Intel and the Visual Studio values: IsMSVC() is
    #    "Compiler >= VisualStudio2022", and VisualStudioUnsupported must stay last.
    Edit("Platform/Windows/UEBuildWindows.cs", "ClangCustom,",
         ["\t\t/// <summary>JCC's frontend in a clang-cl compatible toolchain, from a ThirdParty package</summary> " + MARKER,
          "\t\tJcc, " + MARKER],
         within="public enum WindowsCompiler", why="the WindowsCompiler value"),
    # 2. It is a Clang: UBT writes clang-cl's arguments and makes clang PCHs for it.
    Edit("Platform/Windows/UEBuildWindows.cs", "public static bool IsClang(this WindowsCompiler Compiler)",
         ["\t\t\tif (Compiler == WindowsCompiler.Jcc) { return true; } " + MARKER],
         brace=True, why="IsClang() is true for it"),
    # 3. The Visual Studio version name UBT asks every compiler for.
    Edit("Platform/Windows/UEBuildWindows.cs", "case WindowsCompiler.ClangCustom:",
         ["\t\t\t\tcase WindowsCompiler.Jcc: " + MARKER],
         within="public string GetVisualStudioCompilerVersionName()", why="GetVisualStudioCompilerVersionName"),
    # 4. Where its toolchain is: the package's Win64/toolchain, found by JccPackage.
    Edit("Platform/Windows/MicrosoftPlatformSDK.cs", "else if (Compiler == WindowsCompiler.Intel)",
         ["\t\t\t\t\telse if (Compiler == WindowsCompiler.Jcc) { DirectoryReference? JccDir = JccPackage.FindToolChainDirectory(Logger); if (JccDir != null) { AddClangToolChain(JccDir, JccPackage.CompilerFile(JccDir), ToolChains, IsAutoSdk: false, Logger); } } " + MARKER],
         after=False, within="static List<ToolChainInstallation> FindToolChainInstallations(", why="toolchain discovery"),
    # 5. Its compiler: bin/jcc.exe in the toolchain (JccPackage.CompilerFile).
    Edit("Platform/Windows/VCEnvironment.cs", "else if (Compiler == WindowsCompiler.ClangCustom)",
         ["\t\t\telse if (Compiler == WindowsCompiler.Jcc) { return JccPackage.CompilerFile(CompilerDir); } " + MARKER],
         after=False, within="static FileReference GetCompilerToolPath(", why="the compiler's path"),
    # 6. Its linker: lld-link.exe beside it, when UBT links with the Clang linker (the default).
    Edit("Platform/Windows/VCEnvironment.cs", "WindowsCompiler.ClangCustom) && bAllowClangLinker)",
         ["\t\t\telse if (Compiler == WindowsCompiler.Jcc && bAllowClangLinker) { return FileReference.Combine(GetClangToolPath(CompilerDir), \"lld-link.exe\"); } " + MARKER],
         after=False, within="FileReference GetLinkerToolPath(", why="the linker's path"),
    # 7. Live coding: it patches only the compiles of compilers it knows by file name, and ours is
    #    jcc.exe. Each line goes after the matching clang-cl.exe line.
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t|| Action.CommandPath.GetFileName().Equals(JccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="static bool IsLiveCodingAction(", why="live coding compiles"),
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t\t&& !Action.CommandPath.GetFileName().Equals(JccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="public static void PatchActionGraphForLiveCoding(", why="live coding patches its compiles"),
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t\t|| Action.CommandPath.GetFileName().Equals(JccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="// Update dependency file path for cl or clang-cl", why="live coding's dependency files"),
    # 14 in docs/ubt-compiler-jcc.md. What UBT records for each compile (its "producing attributes", with the command line):
    #    jcc.exe reports clang's version (20.1.8) whatever the package, so without the package's own
    #    version a new package would recompile nothing and the old package's objects would stay.
    Edit("Platform/Windows/VCCompileAction.cs", "CompilerVersion = environment.CompilerVersion.ToString();",
         ["\t\t\tif (CompilerType == WindowsCompiler.Jcc) { CompilerVersion = JccPackage.CompileVersion(CompilerVersion, environment.CompilerPath); } " + MARKER],
         within="public VCCompileAction(VCEnvironment environment)", why="a new package recompiles"),
    # 15. That is only looked at when UBT makes a target's makefile, and a makefile is used again for as long as what
    #    this function returns is the same: with the package and the backend in it, a change of either is seen.
    Edit("Platform/Windows/UEBuildWindows.cs", "base.GetExternalBuildMetadata(ProjectFile, Metadata);",
         ["\t\t\tMetadata.Append(JccPackage.BuildMetadata(ProjectFile)); " + MARKER],
         why="a change of jcc.cfg or JCC_BACKEND is seen"),
    # 8. Its own intermediate folders (<Target>Jcc, as IWYU builds get <Target>IWYU), so Jcc and
    #    MSVC objects never overwrite each other and switching compilers rebuilds nothing.
    Edit("Configuration/UEBuildTarget.cs", "ProfilingCompile,",
         ["\t\t/// <summary>Compiler=Jcc: its objects in folders of their own</summary> " + MARKER,
          "\t\tJcc, " + MARKER],
         within="public enum UnrealIntermediateEnvironment", why="the Jcc intermediate environment"),
    Edit("Configuration/UEBuildTarget.cs", "case UnrealIntermediateEnvironment.ProfilingCompile:",
         ["\t\t\t\tcase UnrealIntermediateEnvironment.Jcc: TargetFolderName += \"Jcc\"; break; " + MARKER],
         after=False, within="public static string GetTargetIntermediateFolderName(", why="the Jcc intermediate folder name"),
    #    The target's rules pick it when the compiler is Jcc; IWYU and non-unity builds keep theirs.
    Edit("Configuration/Rules/TargetRules.cs", "else if (IntermediateEnvironment == UnrealIntermediateEnvironment.Default)",
         ["\t\t\t\tif (Platform == UnrealTargetPlatform.Win64 && WindowsPlatform.Compiler == WindowsCompiler.Jcc) { IntermediateEnvironment = UnrealIntermediateEnvironment.Jcc; } " + MARKER],
         brace=True, why="the target picks the Jcc environment"),
    #    The descriptor too: UBT finds the target's makefile with it, before the rules exist.
    Edit("Configuration/Descriptors/TargetDescriptor.cs", "return UnrealIntermediateEnvironment.Default;",
         ["\t\t\t\tif (JccPackage.UsesJcc(this)) { return UnrealIntermediateEnvironment.Jcc; } " + MARKER],
         after=False, within="public UnrealIntermediateEnvironment IntermediateEnvironment", why="the descriptor picks the Jcc environment"),
    # 9. JccBuildExecutor, the UBT executor that hands builds to jcc-build: the first thing both
    # factory methods try.
    Edit("Executors/ExecutorFactory.cs", "public ActionExecutor GetExecutor(",
         ["\t\t{ ActionExecutor? jccBuild = JccBuildExecutor.TryCreate(targetDescriptors, logger); if (jccBuild != null) { return jccBuild; } } " + MARKER],
         brace=True, why="the executor in GetExecutor"),
    Edit("Executors/ExecutorFactory.cs", "public ActionExecutor? PrecreateExecutor(",
         ["\t\t{ ActionExecutor? jccBuild = JccBuildExecutor.TryCreate(targetDescriptors, logger); if (jccBuild != null) { return jccBuild; } } " + MARKER],
         brace=True, why="the executor in PrecreateExecutor"),
    # 16. The editor reads the project's Compiler= too, as an enum of its own. A name it does not know is
    #    an error in its log, and one such error fails every cook. (The number is only a value no other has.)
    Edit("", "Default = 0,", ["\tJcc = 200 UMETA(DisplayName = \"JCC\"), " + MARKER],
         within="enum class ECompilerVersion", there="Jcc =", root=EDITOR_SETTINGS, why="the editor knows the project's compiler setting"),
]


def read(path: Path):
    data = path.read_bytes()
    bom = data.startswith(b"\xef\xbb\xbf")
    text = data[3 if bom else 0:].decode("utf-8")
    newline = "\r\n" if "\r\n" in text else "\n"
    return text.split(newline), newline, bom


def write(path: Path, lines, newline, bom):
    path.chmod(path.stat().st_mode | stat.S_IWRITE)  # Perforce leaves files read-only
    path.write_bytes((b"\xef\xbb\xbf" if bom else b"") + newline.join(lines).encode("utf-8"))


def strip(lines):
    return [line for line in lines if MARKER not in line and not any(m in line for m in OLD_MARKERS)]


def place(lines, edit: Edit):
    """The index to insert at, or an error message."""
    start = 0
    if edit.within:
        start = next((i for i, line in enumerate(lines) if edit.within in line), -1)
        if start < 0:
            return f"no line containing {edit.within!r}"
    at = next((i for i in range(start, len(lines)) if edit.anchor in lines[i]), -1)
    if at < 0:
        return f"no line containing {edit.anchor!r}" + (f" after {edit.within!r}" if edit.within else "")
    if edit.brace:
        while at < len(lines) and lines[at].strip() != "{":
            at += 1
        if at == len(lines):
            return f"no opening brace after {edit.anchor!r}"
        return at + 1
    return at + 1 if edit.after else at


def remove_sources(engine: Path, folder: Path, names) -> None:
    """Deletes an install's files, and its folders under Restricted that are then empty. Anything else
    in them stays. Raises OSError for a file that can't be deleted: UBT would still compile it."""
    for name in names:
        path = engine / folder / name
        if path.is_file():
            path.chmod(path.stat().st_mode | stat.S_IWRITE)  # Windows does not delete read-only files
            path.unlink()
    while folder.name != "Restricted":
        if (engine / folder).is_dir():
            if any((engine / folder).iterdir()):
                return
            (engine / folder).rmdir()
        folder = folder.parent


def apply(engine: Path, uninstall: bool) -> list:
    """Applies (or removes) every edit. Returns the problems; nothing is written if there are any."""
    problems, results = [], {}
    for edit in EDITS:
        path = engine / edit.file
        if path not in results:
            if not path.is_file():
                problems.append(f"{edit.file}: missing")
                continue
            lines, newline, bom = read(path)
            results[path] = [lines, strip(lines), newline, bom]
        if uninstall:
            continue
        lines = results[path][1]
        if edit.by_hand(lines):
            continue
        at = place(lines, edit)
        if isinstance(at, str):
            problems.append(f"{edit.file} ({edit.why}): {at}")
            continue
        lines[at:at] = edit.lines
    if problems:
        return problems
    for path, (old, new, newline, bom) in results.items():
        if new != old:
            write(path, new, newline, bom)
    target = engine / RESTRICTED
    if uninstall:
        remove_sources(engine, RESTRICTED, SOURCES)
    else:
        target.mkdir(parents=True, exist_ok=True)
        for name in SOURCES:
            source = HERE / name if (HERE / name).exists() else HERE / "ubt" / name
            if (target / name).exists():
                (target / name).chmod((target / name).stat().st_mode | stat.S_IWRITE)
            shutil.copyfile(source, target / name)
    remove_sources(engine, OLD_RESTRICTED, OLD_SOURCES)
    # The binaries that the first installs copied into the engine. Nothing reads them.
    shutil.rmtree(engine / "Engine/Binaries/Win64/UnrealCompiler", ignore_errors=True)
    return []


def check(engine: Path) -> list:
    """What is missing or out of date; empty when everything is applied as this script would."""
    problems = []
    seen = {}
    for edit in EDITS:
        path = engine / edit.file
        if not path.is_file():
            problems.append(f"{edit.file}: missing")
            continue
        if path not in seen:
            lines, _, _ = read(path)
            stripped = strip(lines)
            seen[path] = (lines, stripped)
        lines, stripped = seen[path]
        if edit.by_hand(stripped):
            continue
        at = place(list(stripped), edit)
        if isinstance(at, str):
            problems.append(f"{edit.file} ({edit.why}): {at}")
        elif not all(line in lines for line in edit.lines):
            problems.append(f"{edit.file} ({edit.why}): not applied")
    for name in SOURCES:
        installed = engine / RESTRICTED / name
        source = HERE / name if (HERE / name).exists() else HERE / "ubt" / name
        if not installed.is_file():
            problems.append(f"{RESTRICTED / name}: not installed")
        elif installed.read_bytes().replace(b"\r\n", b"\n") != source.read_bytes().replace(b"\r\n", b"\n"):
            problems.append(f"{RESTRICTED / name}: differs from {source}")
    for name in OLD_SOURCES:
        if (engine / OLD_RESTRICTED / name).exists():
            problems.append(f"{OLD_RESTRICTED / name}: left from before the rename to JCC; UBT does not compile with it")
    return problems


# ---------------------------------------------------------------- the compiler setting
#
# Which compiler a build uses is the project's choice, made where Epic expects it: Compiler= under
# [/Script/WindowsTargetPlatform.WindowsTargetSettings] in the project's Config/DefaultEngine.ini,
# checked in, so every machine, UGS and Horde build the same way. --project sets it there; the line
# it replaced is kept as a comment, and --uninstall --project puts it back.

SECTION = "[/Script/WindowsTargetPlatform.WindowsTargetSettings]"
WAS = "; JCC: was "  # the line before ours: the Compiler= line it replaced
OLD_WAS = "; UnrealCompiler: was "  # the same, before the rename to JCC
NS = "https://www.unrealengine.com/BuildConfiguration"


def project_dir(project: Path) -> Path:
    return project.parent if project.suffix.lower() == ".uproject" else project


def read_ini(path: Path):
    data = path.read_bytes() if path.is_file() else b""
    bom = data.startswith(b"\xef\xbb\xbf")
    text = data[3 if bom else 0:].decode("utf-8", errors="replace")
    newline = "\r\n" if "\r\n" in text or not text else "\n"
    lines = text.split(newline) if text else []
    if lines and lines[-1] == "":
        lines.pop()
    return lines, newline, bom


def write_ini(path: Path, lines, newline, bom) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists():
        path.chmod(path.stat().st_mode | stat.S_IWRITE)  # Perforce leaves files read-only
    path.write_bytes((b"\xef\xbb\xbf" if bom else b"") + (newline.join(lines) + newline).encode("utf-8"))


def section_range(lines, section: str):
    """(start, end) of the section's lines after its header, or None."""
    start = next((i for i, line in enumerate(lines) if line.strip().lower() == section.lower()), -1)
    if start < 0:
        return None
    end = next((i for i in range(start + 1, len(lines)) if lines[i].strip().startswith("[")), len(lines))
    return start + 1, end


def ini_value(lines, section: str, key: str):
    """The last value of key in section, as UBT reads it (later lines win), or None."""
    span = section_range(lines, section)
    if span is None:
        return None
    value = None
    for line in lines[span[0]:span[1]]:
        name, sep, rest = line.strip().partition("=")
        if sep and name.strip().lstrip("+").lower() == key.lower():
            value = rest.strip()
    return value


def set_project_compiler(project: Path) -> str:
    """Sets Compiler=Jcc in the project's DefaultEngine.ini. Returns what it did."""
    path = project_dir(project) / "Config" / "DefaultEngine.ini"
    lines, newline, bom = read_ini(path)
    span = section_range(lines, SECTION)
    if span is None:
        if lines and lines[-1].strip():
            lines.append("")
        lines += [SECTION, "Compiler=Jcc"]
    else:
        start, end = span
        at = [i for i in range(start, end) if lines[i].strip().partition("=")[0].strip().lstrip("+").lower() == "compiler"
              and "=" in lines[i]]
        if at and lines[at[-1]].strip().partition("=")[2].strip() == "Jcc":
            return f"{path}: Compiler=Jcc already"
        if at and lines[at[-1]].strip() == "Compiler=Ucc":  # our name before the rename
            i = at[-1]
            lines[i] = "Compiler=Jcc"
            if i > 0 and lines[i - 1].startswith(OLD_WAS):
                lines[i - 1] = WAS + lines[i - 1][len(OLD_WAS):]
            write_ini(path, lines, newline, bom)
            return f"{path}: Compiler=Ucc is now Compiler=Jcc"
        if at:
            old = lines[at[-1]]
            lines[at[-1]:at[-1] + 1] = [WAS + old.strip(), "Compiler=Jcc"]
        else:
            lines.insert(start, "Compiler=Jcc")
    write_ini(path, lines, newline, bom)
    return f"{path}: Compiler=Jcc"


def unset_project_compiler(project: Path) -> str:
    """Puts back the Compiler= line set_project_compiler replaced, or removes ours."""
    path = project_dir(project) / "Config" / "DefaultEngine.ini"
    lines, newline, bom = read_ini(path)
    span = section_range(lines, SECTION)
    if span is None:
        return f"{path}: no Compiler=Jcc"
    start, end = span
    ours = [i for i in range(start, end) if lines[i].strip() == "Compiler=Jcc"]
    if not ours:
        return f"{path}: no Compiler=Jcc"
    i = ours[-1]
    if i > 0 and lines[i - 1].startswith(WAS):
        lines[i - 1:i + 1] = [lines[i - 1][len(WAS):]]
    else:
        del lines[i]
    write_ini(path, lines, newline, bom)
    return f"{path}: Compiler=Jcc taken out"


def xml_files(engine: Path, project: Path | None) -> list:
    """The BuildConfiguration.xml files UBT reads, lowest priority first (XmlConfig.cs, UE 5.8)."""
    files = [engine / "Engine/Restricted/NotForLicensees/Programs/UnrealBuildTool/BuildConfiguration.xml",
             engine / "Engine/Saved/UnrealBuildTool/BuildConfiguration.xml"]
    for var in ("PROGRAMDATA", "APPDATA", "LOCALAPPDATA"):
        if os.environ.get(var):
            files.append(Path(os.environ[var]) / "Unreal Engine/UnrealBuildTool/BuildConfiguration.xml")
    if os.environ.get("USERPROFILE"):
        files.append(Path(os.environ["USERPROFILE"]) / "Documents/Unreal Engine/UnrealBuildTool/BuildConfiguration.xml")
    if project is not None:
        files.append(project_dir(project) / "Saved/UnrealBuildTool/BuildConfiguration.xml")
    return files


def ini_files(engine: Path, project: Path | None) -> list:
    """The engine config files that can set Compiler, lowest priority first."""
    files = [engine / "Engine/Config/BaseEngine.ini", engine / "Engine/Config/Windows/BaseWindowsEngine.ini",
             engine / "Engine/Config/Windows/WindowsEngine.ini"]
    if project is not None:
        files += [project_dir(project) / "Config/DefaultEngine.ini", project_dir(project) / "Config/Windows/WindowsEngine.ini"]
    return files


def active_compiler(engine: Path, project: Path | None = None):
    """(compiler, the file that sets it) as UBT resolves it: the ini files, then
    BuildConfiguration.xml, which UBT applies after them (TargetRules.cs). (None, None) if unset."""
    found = (None, None)
    for path in ini_files(engine, project):
        if path.is_file():
            value = ini_value(read_ini(path)[0], SECTION, "Compiler")
            if value:
                found = (value, path)
    for path in xml_files(engine, project):
        if not path.is_file():
            continue
        try:
            root = ET.parse(path).getroot()
        except (OSError, ET.ParseError):
            continue
        compiler = root.find(f"{{{NS}}}WindowsPlatform/{{{NS}}}Compiler")
        if compiler is not None and (compiler.text or "").strip():
            found = ((compiler.text or "").strip(), path)
    return found


def compiler_line(engine: Path, project: Path | None) -> str:
    if project is None:
        return "compiler: pass --project <.uproject> to see which compiler its builds use"
    compiler, source = active_compiler(engine, project)
    if compiler is None:
        return "compiler: not set, so UBT's default (Visual Studio); set Compiler=Jcc with --project"
    if compiler.lower() == "jcc":
        return f"compiler: Jcc, set in {source}"
    if compiler.lower() == "ucc":
        return f"compiler: Ucc, set in {source}: the name before the rename, which this engine change does not know; set Jcc there"
    return f"compiler: {compiler}, set in {source}; builds use Jcc only with -Compiler=Jcc"


def find_engine() -> Path:
    for folder in [HERE, *HERE.parents]:
        if (folder / UBT / "Executors" / "ExecutorFactory.cs").is_file():
            return folder
    return HERE.parents[1] / "engine"  # this repository's engine/ checkout


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--engine", type=Path, help="the folder that holds Engine/ (default: the first above this script)")
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--uninstall", action="store_true")
    parser.add_argument("--project", type=Path,
                        help="the .uproject (or its folder): set Compiler=Jcc in its DefaultEngine.ini; with --check, report its compiler")
    args = parser.parse_args()
    engine = (args.engine or find_engine()).resolve()
    if not (engine / UBT).is_dir():
        print(f"install_jcc: no UnrealBuildTool source under {engine}; pass --engine <the folder that holds Engine/>", file=sys.stderr)
        return 2
    if args.check:
        problems = check(engine)
        for p in problems:
            print(f"install_jcc: {p}")
        print(f"install_jcc: {engine}: " + ("applied" if not problems else f"{len(problems)} problem(s)"))
        print(f"install_jcc: {compiler_line(engine, args.project)}")
        return 1 if problems else 0
    try:
        problems = apply(engine, args.uninstall)
    except OSError as error:
        print(f"install_jcc: {error}", file=sys.stderr)
        print("install_jcc: not finished; close what has that file open, then run this again", file=sys.stderr)
        return 1
    if problems:
        for p in problems:
            print(f"install_jcc: {p}", file=sys.stderr)
        print("install_jcc: nothing changed; see docs/ubt-compiler-jcc.md for carrying the edits to this engine version", file=sys.stderr)
        return 1
    print(f"install_jcc: {'removed from' if args.uninstall else 'installed into'} {engine}")
    if args.project is not None:
        did = unset_project_compiler(args.project) if args.uninstall else set_project_compiler(args.project)
        print(f"install_jcc: {did}")
        if not args.uninstall:
            print(f"install_jcc: {compiler_line(engine, args.project)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
