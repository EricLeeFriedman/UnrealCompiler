#!/usr/bin/env python3
"""Adds UnrealCompiler to an engine's Unreal Build Tool: the Ucc compiler, and a UBT executor
(UccBuildExecutor) that hands each build to ucc-build, the build scheduler.

    python install_ucc.py --engine D:/Dev/MyGame             apply (idempotent)
    python install_ucc.py --engine D:/Dev/MyGame --check     report, change nothing; exit 1 if not applied
    python install_ucc.py --engine D:/Dev/MyGame --uninstall take every change out
    python install_ucc.py --engine D:/Dev/MyGame --no-compiler-setting   apply, but leave the compiler as it is

install-ucc.ps1 runs this with the engine's own Python and then rebuilds UBT. The edits are
listed below (EDITS) and in docs/ubt-compiler-ucc.md, which says how to carry them to a new engine
version. Every line added to an engine file ends with MARKER, so uninstalling deletes exactly
those lines and nothing else.

Files:
  Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/  UccPackage.cs, UccBuildExecutor.cs
  (UBT's project compiles Restricted/*/Source/Programs/UnrealBuildTool/**.cs as its own.)
  Engine/Saved/UnrealBuildTool/BuildConfiguration.xml  <WindowsPlatform><Compiler>Ucc</Compiler>, merged
  into what is there, so every build of the engine (UGS, the IDE, Build.bat) uses Ucc with no
  -Compiler= argument. BuildConfiguration.xml outranks the ini's Compiler setting. Uninstalling puts
  back the value it replaced. --no-compiler-setting leaves it alone.
"""

import argparse
import os
import shutil
import stat
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

HERE = Path(__file__).resolve().parent
MARKER = "// UnrealCompiler: ucc"
OLD_MARKERS = ["// UnrealCompiler: ucc-build executor"]  # earlier installs, taken out on every run
UBT = Path("Engine/Source/Programs/UnrealBuildTool")
RESTRICTED = Path("Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool")
SOURCES = ["UccPackage.cs", "UccBuildExecutor.cs"]


class Edit:
    """Insert `lines` next to the line that contains `anchor`.

    `after` inserts after the anchor line, else before it. `brace` moves past the anchor to the
    next line that is only "{" (a method's body) and inserts after that. `within` narrows the
    search to the part of the file after the first line containing it (a method or an enum),
    so an anchor only has to be unique from there on."""

    def __init__(self, file, anchor, lines, *, after=True, brace=False, within=None, why=""):
        self.file, self.anchor, self.lines = UBT / file, anchor, lines
        self.after, self.brace, self.within, self.why = after, brace, within, why


EDITS = [
    # 1. The compiler's name. Before Intel and the Visual Studio values: IsMSVC() is
    #    "Compiler >= VisualStudio2022", and VisualStudioUnsupported must stay last.
    Edit("Platform/Windows/UEBuildWindows.cs", "ClangCustom,",
         ["\t\t/// <summary>UnrealCompiler's frontend in a clang-cl compatible toolchain, from a ThirdParty package</summary> " + MARKER,
          "\t\tUcc, " + MARKER],
         within="public enum WindowsCompiler", why="the WindowsCompiler value"),
    # 2. It is a Clang: UBT writes clang-cl's arguments and makes clang PCHs for it.
    Edit("Platform/Windows/UEBuildWindows.cs", "public static bool IsClang(this WindowsCompiler Compiler)",
         ["\t\t\tif (Compiler == WindowsCompiler.Ucc) { return true; } " + MARKER],
         brace=True, why="IsClang() is true for it"),
    # 3. The Visual Studio version name UBT asks every compiler for.
    Edit("Platform/Windows/UEBuildWindows.cs", "case WindowsCompiler.ClangCustom:",
         ["\t\t\t\tcase WindowsCompiler.Ucc: " + MARKER],
         within="public string GetVisualStudioCompilerVersionName()", why="GetVisualStudioCompilerVersionName"),
    # 4. Where its toolchain is: the package's Win64/toolchain, found by UccPackage.
    Edit("Platform/Windows/MicrosoftPlatformSDK.cs", "else if (Compiler == WindowsCompiler.Intel)",
         ["\t\t\t\t\telse if (Compiler == WindowsCompiler.Ucc) { DirectoryReference? UccDir = UccPackage.FindToolChainDirectory(Logger); if (UccDir != null) { AddClangToolChain(UccDir, UccPackage.CompilerFile(UccDir), ToolChains, IsAutoSdk: false, Logger); } } " + MARKER],
         after=False, within="static List<ToolChainInstallation> FindToolChainInstallations(", why="toolchain discovery"),
    # 5. Its compiler: bin/ucc.exe in the toolchain (UccPackage.CompilerFile).
    Edit("Platform/Windows/VCEnvironment.cs", "else if (Compiler == WindowsCompiler.ClangCustom)",
         ["\t\t\telse if (Compiler == WindowsCompiler.Ucc) { return UccPackage.CompilerFile(CompilerDir); } " + MARKER],
         after=False, within="static FileReference GetCompilerToolPath(", why="the compiler's path"),
    # 6. Its linker: lld-link.exe beside it, when UBT links with the Clang linker (the default).
    Edit("Platform/Windows/VCEnvironment.cs", "WindowsCompiler.ClangCustom) && bAllowClangLinker)",
         ["\t\t\telse if (Compiler == WindowsCompiler.Ucc && bAllowClangLinker) { return FileReference.Combine(GetClangToolPath(CompilerDir), \"lld-link.exe\"); } " + MARKER],
         after=False, within="FileReference GetLinkerToolPath(", why="the linker's path"),
    # 7. Live coding: it patches only the compiles of compilers it knows by file name, and ours is
    #    ucc.exe. Each line goes after the matching clang-cl.exe line.
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t|| Action.CommandPath.GetFileName().Equals(UccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="static bool IsLiveCodingAction(", why="live coding compiles"),
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t\t&& !Action.CommandPath.GetFileName().Equals(UccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="public static void PatchActionGraphForLiveCoding(", why="live coding patches its compiles"),
    Edit("System/HotReload.cs", '"clang-cl.exe"',
         ["\t\t\t\t\t\t|| Action.CommandPath.GetFileName().Equals(UccPackage.CompilerFileName, StringComparison.OrdinalIgnoreCase) " + MARKER],
         within="// Update dependency file path for cl or clang-cl", why="live coding's dependency files"),
    # 8. Its own intermediate folders (<Target>Ucc, as IWYU builds get <Target>IWYU), so Ucc and
    #    MSVC objects never overwrite each other and switching compilers rebuilds nothing.
    Edit("Configuration/UEBuildTarget.cs", "ProfilingCompile,",
         ["\t\t/// <summary>Compiler=Ucc: its objects in folders of their own</summary> " + MARKER,
          "\t\tUcc, " + MARKER],
         within="public enum UnrealIntermediateEnvironment", why="the Ucc intermediate environment"),
    Edit("Configuration/UEBuildTarget.cs", "case UnrealIntermediateEnvironment.ProfilingCompile:",
         ["\t\t\t\tcase UnrealIntermediateEnvironment.Ucc: TargetFolderName += \"Ucc\"; break; " + MARKER],
         after=False, within="public static string GetTargetIntermediateFolderName(", why="the Ucc intermediate folder name"),
    #    The target's rules pick it when the compiler is Ucc; IWYU and non-unity builds keep theirs.
    Edit("Configuration/Rules/TargetRules.cs", "else if (IntermediateEnvironment == UnrealIntermediateEnvironment.Default)",
         ["\t\t\t\tif (Platform == UnrealTargetPlatform.Win64 && WindowsPlatform.Compiler == WindowsCompiler.Ucc) { IntermediateEnvironment = UnrealIntermediateEnvironment.Ucc; } " + MARKER],
         brace=True, why="the target picks the Ucc environment"),
    #    The descriptor too: UBT finds the target's makefile with it, before the rules exist.
    Edit("Configuration/Descriptors/TargetDescriptor.cs", "return UnrealIntermediateEnvironment.Default;",
         ["\t\t\t\tif (UccPackage.UsesUcc(this)) { return UnrealIntermediateEnvironment.Ucc; } " + MARKER],
         after=False, within="public UnrealIntermediateEnvironment IntermediateEnvironment", why="the descriptor picks the Ucc environment"),
    # 9. UccBuildExecutor, the UBT executor that hands builds to ucc-build: the first thing both
    # factory methods try.
    Edit("Executors/ExecutorFactory.cs", "public ActionExecutor GetExecutor(",
         ["\t\t{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(targetDescriptors, logger); if (uccBuild != null) { return uccBuild; } } " + MARKER],
         brace=True, why="the executor in GetExecutor"),
    Edit("Executors/ExecutorFactory.cs", "public ActionExecutor? PrecreateExecutor(",
         ["\t\t{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(targetDescriptors, logger); if (uccBuild != null) { return uccBuild; } } " + MARKER],
         brace=True, why="the executor in PrecreateExecutor"),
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
        shutil.rmtree(engine / "Engine/Restricted/UnrealCompiler", ignore_errors=True)
    else:
        target.mkdir(parents=True, exist_ok=True)
        for name in SOURCES:
            source = HERE / name if (HERE / name).exists() else HERE / "ubt" / name
            if (target / name).exists():
                (target / name).chmod((target / name).stat().st_mode | stat.S_IWRITE)
            shutil.copyfile(source, target / name)
    # Earlier installs copied the binaries into the engine; the package replaces that.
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
    return problems


# ---------------------------------------------------------------- the compiler setting

ENGINE_CONFIG = Path("Engine/Saved/UnrealBuildTool/BuildConfiguration.xml")
NS = "https://www.unrealengine.com/BuildConfiguration"
WAS = "UnrealCompiler: was "        # comment before our Compiler element: the value it replaced
CREATED = "UnrealCompiler: created"  # comment in a file this script made
NEW_CONFIG = f"""<?xml version="1.0" encoding="utf-8"?>
<Configuration xmlns="{NS}">
	<!--{CREATED}-->
	<WindowsPlatform>
		<Compiler>Ucc</Compiler>
	</WindowsPlatform>
</Configuration>
"""


def tag(name: str) -> str:
    return f"{{{NS}}}{name}"


def read_config(path: Path):
    """The parsed file (comments kept), or an error message."""
    try:
        parser = ET.XMLParser(target=ET.TreeBuilder(insert_comments=True))
        root = ET.fromstring(path.read_bytes(), parser=parser)
    except (OSError, ET.ParseError) as e:
        return f"{path} could not be read: {e}"
    if root.tag != tag("Configuration"):
        return f"{path} is not a BuildConfiguration.xml (its root is {root.tag})"
    return root


def write_config(path: Path, root) -> None:
    ET.register_namespace("", NS)
    ET.indent(root, space="\t")
    if path.exists():
        path.chmod(path.stat().st_mode | stat.S_IWRITE)
    path.write_bytes(ET.tostring(root, encoding="utf-8", xml_declaration=True) + b"\n")


def is_comment(e) -> bool:
    return e.tag is ET.Comment


def set_compiler(engine: Path):
    """Makes Ucc the compiler in the engine's BuildConfiguration.xml. None, or an error message."""
    path = engine / ENGINE_CONFIG
    if not path.exists():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(NEW_CONFIG, encoding="utf-8")
        return None
    root = read_config(path)
    if isinstance(root, str):
        return root
    platform = root.find(tag("WindowsPlatform"))
    if platform is None:
        platform = ET.SubElement(root, tag("WindowsPlatform"))
    compiler = platform.find(tag("Compiler"))
    if compiler is not None and (compiler.text or "").strip() == "Ucc":
        return None
    if compiler is None:
        compiler = ET.SubElement(platform, tag("Compiler"))
    else:
        index = list(platform).index(compiler)
        platform.insert(index, ET.Comment(WAS + (compiler.text or "").strip()))
    compiler.text = "Ucc"
    write_config(path, root)
    return None


def unset_compiler(engine: Path):
    """Takes our Compiler setting out again, putting back the value it replaced. None, or an error."""
    path = engine / ENGINE_CONFIG
    if not path.exists():
        return None
    root = read_config(path)
    if isinstance(root, str):
        return root
    platform = root.find(tag("WindowsPlatform"))
    compiler = platform.find(tag("Compiler")) if platform is not None else None
    if compiler is None or (compiler.text or "").strip() != "Ucc":
        return None  # someone changed it since: theirs now
    children = list(platform)
    index = children.index(compiler)
    before = children[index - 1] if index > 0 else None
    if before is not None and is_comment(before) and (before.text or "").startswith(WAS):
        compiler.text = before.text[len(WAS):]
        platform.remove(before)
    else:
        platform.remove(compiler)
        if not list(platform):
            root.remove(platform)
    left = [e for e in root if not (is_comment(e) and e.text == CREATED)]
    if not left and any(is_comment(e) and e.text == CREATED for e in root):
        path.chmod(path.stat().st_mode | stat.S_IWRITE)
        path.unlink()
        return None
    write_config(path, root)
    return None


def config_files(engine: Path, project: Path | None) -> list:
    """The BuildConfiguration.xml files UBT reads, lowest priority first (XmlConfig.cs, UE 5.8)."""
    files = [(engine / "Engine/Restricted/NotForLicensees/Programs/UnrealBuildTool/BuildConfiguration.xml"),
             engine / ENGINE_CONFIG]
    for var in ("PROGRAMDATA", "APPDATA", "LOCALAPPDATA"):
        if os.environ.get(var):
            files.append(Path(os.environ[var]) / "Unreal Engine/UnrealBuildTool/BuildConfiguration.xml")
    if os.environ.get("USERPROFILE"):
        files.append(Path(os.environ["USERPROFILE"]) / "Documents/Unreal Engine/UnrealBuildTool/BuildConfiguration.xml")
    if project is not None:
        files.append(project / "Saved/UnrealBuildTool/BuildConfiguration.xml")
    return files


def active_compiler(engine: Path, project: Path | None = None):
    """(compiler, the file that sets it), from the last BuildConfiguration.xml that sets one;
    (None, None) when none does, and then the ini's Compiler setting or UBT's default decides."""
    found = (None, None)
    for path in config_files(engine, project):
        if not path.is_file():
            continue
        root = read_config(path)
        if isinstance(root, str):
            continue
        compiler = root.find(f"{tag('WindowsPlatform')}/{tag('Compiler')}")
        if compiler is not None and (compiler.text or "").strip():
            found = ((compiler.text or "").strip(), path)
    return found


def compiler_line(engine: Path, project: Path | None = None) -> str:
    compiler, source = active_compiler(engine, project)
    if compiler == "Ucc":
        return f"compiler: Ucc, set in {source}"
    if compiler:
        return (f"compiler: {compiler}, set in {source}; builds use Ucc only with -Compiler=Ucc "
                "(that file outranks the engine's own BuildConfiguration.xml)")
    return ("compiler: not set in any BuildConfiguration.xml; the project's DefaultEngine.ini or UBT's "
            "default decides, so builds use Ucc only with Compiler=Ucc there or -Compiler=Ucc")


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
    parser.add_argument("--no-compiler-setting", action="store_true",
                        help=f"do not make Ucc the compiler in {ENGINE_CONFIG.as_posix()}")
    parser.add_argument("--project", type=Path, help="with --check: the .uproject or its folder, to include its own BuildConfiguration.xml")
    args = parser.parse_args()
    engine = (args.engine or find_engine()).resolve()
    if not (engine / UBT).is_dir():
        print(f"install_ucc: no UnrealBuildTool source under {engine}; pass --engine <the folder that holds Engine/>", file=sys.stderr)
        return 2
    if args.check:
        problems = check(engine)
        for p in problems:
            print(f"install_ucc: {p}")
        print(f"install_ucc: {engine}: " + ("applied" if not problems else f"{len(problems)} problem(s)"))
        project = args.project
        if project is not None and project.suffix == ".uproject":
            project = project.parent
        print(f"install_ucc: {compiler_line(engine, project)}")
        return 1 if problems else 0
    problems = apply(engine, args.uninstall)
    if problems:
        for p in problems:
            print(f"install_ucc: {p}", file=sys.stderr)
        print("install_ucc: nothing changed; see docs/ubt-compiler-ucc.md for carrying the edits to this engine version", file=sys.stderr)
        return 1
    print(f"install_ucc: {'removed from' if args.uninstall else 'installed into'} {engine}")
    if args.uninstall:
        error = unset_compiler(engine)
    elif not args.no_compiler_setting:
        error = set_compiler(engine)
    else:
        error = None
    if error:
        print(f"install_ucc: {error}; set <WindowsPlatform><Compiler>Ucc</Compiler></WindowsPlatform> there by hand", file=sys.stderr)
        return 1
    print(f"install_ucc: {compiler_line(engine)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
