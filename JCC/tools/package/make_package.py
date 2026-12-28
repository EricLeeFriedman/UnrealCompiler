#!/usr/bin/env python3
"""Makes the JCC package: the folder a project or engine puts in ThirdParty.

    python tools/package/make_package.py --dest D:/Dev/MyGame/ThirdParty/JCC
    python tools/package/make_package.py --zip dist/JCC.zip

    JCC/
      jcc-package.txt                 format, version, commit, LLVM version; UBT checks the format
      README.md                       how to install, use, update and remove it
      LICENSE.md                      JCC's license (MIT)
      Win64/jcc-build.exe             the build scheduler UBT hands each build to
      Win64/jcc-ninja.exe             runs CMake's Ninja builds with that scheduler (docs/ninja.md)
      MSBuild/jcc.targets             builds Visual Studio's projects with our compiler (docs/msbuild.md)
      Win64/toolchain/                Compiler=Jcc: laid out as an LLVM install, as UBT expects
        bin/jcc.exe                   our frontend (jcc-shim); UBT runs it as the Jcc compiler
        bin/jcc.cfg                   its settings: paths relative to it, cache under %LOCALAPPDATA%
        bin/lld-link.exe              LLVM's linker (UBT links Clang builds with it)
        llvm/bin/clang-cl.exe         LLVM's compiler: what ours cannot compile, and our backend
        lib/clang/20/include          clang's own headers (UBT passes -resource-dir here)
        lib/clang/20/lib/windows      clang's runtime libraries
        LICENSE-LLVM.TXT              LLVM's license (Apache 2.0 with LLVM exceptions)
      Engine/                         the engine change: install-jcc.ps1, install_jcc.py and the
                                      C# files they add to UBT

LLVM comes from an LLVM install (--llvm), with its license; nothing from Microsoft is included.
See docs/packaging.md.
"""

import argparse
import datetime
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
FORMAT = 6  # JccPackage.Format: change both together
OLD_FORMAT = 5  # old-names/UccPackage.cs's
LLVM_MAJOR = "20"  # the LLVM our IR text is written for
ENGINE_FILES = ["tools/engine/install-jcc.ps1", "tools/engine/install_jcc.py",
                "tools/engine/ubt/JccPackage.cs", "tools/engine/ubt/JccBuildExecutor.cs"]

SHIM_CONFIG = """\
# Settings of our frontend, toolchain\\bin\\jcc.exe (src/server/config.h in the JCC
# repository). Paths are relative to this folder; %NAME% is an environment variable.
real_compiler = ..\\llvm\\bin\\clang-cl.exe
clang = ..\\llvm\\bin\\clang-cl.exe
resource_dir = ..\\lib\\clang\\20
frontend = 1
pch_debug_info = 1
frontend_debug_info = 1
backend = auto
cache_dir = %LOCALAPPDATA%\\JCC\\cache
frontend_log = %LOCALAPPDATA%\\JCC\\frontend.log
"""

# The package under the names from before the rename to JCC (--old-names, docs/packaging.md#the-old-names): the
# same programs, for engines that have the old engine change.
OLD_ENGINE_FILES = ["tools/package/old-names/" + name for name in ("install-ucc.ps1", "install_ucc.py", "UccPackage.cs", "UccBuildExecutor.cs")]
OLD_SHIM_CONFIG = SHIM_CONFIG.replace("jcc.exe", "ucc.exe").replace("%LOCALAPPDATA%\\JCC\\", "%LOCALAPPDATA%\\UnrealCompiler\\")


def package_name(old_names: bool) -> str:
    return "UnrealCompiler" if old_names else "JCC"


def manifest_name(old_names: bool) -> str:
    return "ucc-package.txt" if old_names else "jcc-package.txt"


def find_program(build_dir: Path, name: str, config: str) -> Path:
    """The newest build of `name`, preferring the given configuration's folder."""
    exe = name + (".exe" if os.name == "nt" else "")
    hits = sorted(build_dir.rglob(exe), key=lambda p: p.stat().st_mtime, reverse=True)
    hits = [h for h in hits if h.is_file()]
    if not hits:
        sys.exit(f"make_package: {exe} not found under {build_dir}; build first (python build.py --config release)")
    preferred = [h for h in hits if h.parent.name == config]
    return (preferred or hits)[0]


def git(*args: str) -> str:
    try:
        return subprocess.run(["git", *args], cwd=REPO, capture_output=True, text=True, check=True).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        return ""


def make_writable(path: Path) -> None:
    for root, dirs, files in os.walk(path):
        for name in dirs + files:
            p = os.path.join(root, name)
            os.chmod(p, os.stat(p).st_mode | stat.S_IWRITE)


def default_llvm() -> Path:
    if os.name == "nt":
        return Path(os.environ.get("ProgramFiles", r"C:\Program Files")) / "LLVM"
    clang = shutil.which("clang")
    return Path(clang).resolve().parents[1] if clang else Path("/usr")


def llvm_file(llvm: Path, *parts: str) -> Path:
    """A file of the LLVM install, with .exe where the install has it."""
    path = llvm.joinpath(*parts)
    return path.with_name(path.name + ".exe") if path.with_name(path.name + ".exe").exists() else path


def copy_llvm(llvm: Path, license_file: Path, toolchain: Path) -> str:
    """LLVM's clang-cl, lld-link, headers, runtime libraries and license into the toolchain folder.
    Returns the LLVM version."""
    clang_cl = llvm_file(llvm, "bin", "clang-cl")
    lld_link = llvm_file(llvm, "bin", "lld-link")
    for tool in (clang_cl, lld_link):
        if not tool.is_file():
            sys.exit(f"make_package: no {tool.name} in {llvm / 'bin'}; install LLVM {LLVM_MAJOR} or pass --llvm")
    # The version is the name of clang's resource folder: LLVM 20 keeps its headers in
    # lib/clang/20. (Running clang-cl to ask would need a program for this host; a Windows
    # package can be made on Linux, and a broken program on Windows can wait on an error box.)
    versions = sorted(p.name for p in (llvm / "lib" / "clang").glob("*") if p.is_dir())
    if LLVM_MAJOR not in versions:
        found = ", ".join(versions) or "none"
        sys.exit(f"make_package: {llvm} is not LLVM {LLVM_MAJOR} (clang resource folders: {found}); the package needs LLVM {LLVM_MAJOR}")
    version = LLVM_MAJOR
    resource = llvm / "lib" / "clang" / LLVM_MAJOR
    if not (resource / "include").is_dir():
        sys.exit(f"make_package: no {resource / 'include'}")
    if not license_file.is_file():
        sys.exit(f"make_package: LLVM's license is not at {license_file}; pass --llvm-license <LICENSE.TXT> "
                 "(llvm/LICENSE.TXT of the llvm-project release): it must ship with LLVM's files")
    (toolchain / "bin").mkdir(parents=True)
    (toolchain / "llvm" / "bin").mkdir(parents=True)
    shutil.copy2(clang_cl, toolchain / "llvm" / "bin" / "clang-cl.exe")
    shutil.copy2(lld_link, toolchain / "bin" / "lld-link.exe")
    shutil.copytree(resource / "include", toolchain / "lib" / "clang" / LLVM_MAJOR / "include")
    if (resource / "lib" / "windows").is_dir():
        shutil.copytree(resource / "lib" / "windows", toolchain / "lib" / "clang" / LLVM_MAJOR / "lib" / "windows")
    shutil.copy2(license_file, toolchain / "LICENSE-LLVM.TXT")
    return version


def build_package(out: Path, build_dir: Path, config: str, version: str, llvm: Path, license_file: Path, old_names: bool) -> None:
    ours = "ucc" if old_names else "jcc"
    toolchain = out / "Win64" / "toolchain"
    llvm_version = copy_llvm(llvm, license_file, toolchain)
    for name in ("build", "ninja"):
        shutil.copy2(find_program(build_dir, "jcc-" + name, config), out / "Win64" / f"{ours}-{name}.exe")
    shutil.copy2(find_program(build_dir, "jcc-shim", config), toolchain / "bin" / (ours + ".exe"))
    (toolchain / "bin" / (ours + ".cfg")).write_text(OLD_SHIM_CONFIG if old_names else SHIM_CONFIG, newline="\r\n")
    (out / "Engine").mkdir()
    for name in OLD_ENGINE_FILES if old_names else ENGINE_FILES:
        shutil.copy2(REPO / name, out / "Engine")
    if not old_names:
        (out / "MSBuild").mkdir()
        shutil.copy2(REPO / "tools/msbuild/jcc.targets", out / "MSBuild")
    shutil.copy2(REPO / ("tools/package/old-names/README-package.md" if old_names else "tools/package/README-package.md"), out / "README.md")
    shutil.copy2(REPO / "LICENSE.md", out / "LICENSE.md")
    built = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    manifest = [
        f"# {package_name(old_names)} package (docs/packaging.md). UBT reads format and version.",
        f"format = {OLD_FORMAT if old_names else FORMAT}",
        f"version = {version}",
        f"commit = {git('rev-parse', 'HEAD') or 'unknown'}",
        f"built = {built}",
        f"llvm = {llvm_version}",
    ]
    (out / manifest_name(old_names)).write_text("\n".join(manifest) + "\n", newline="\r\n")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--build-dir", type=Path, default=REPO / "build", help="where build.py built the programs (searched for the newest of each)")
    parser.add_argument("--config", default="Release", help="folder name to prefer where the build folder holds several builds")
    parser.add_argument("--dest", type=Path, help="the package folder to create or replace, ending in JCC")
    parser.add_argument("--zip", type=Path, help="also write the package as a zip with one JCC folder")
    parser.add_argument("--old-names", action="store_true", help="the package under the names from before the rename: UnrealCompiler, ucc.exe, Compiler=Ucc")
    parser.add_argument("--version", help="default: the commit's short hash and date")
    parser.add_argument("--llvm", type=Path, default=None, help=f"an LLVM {LLVM_MAJOR} install (default: %%ProgramFiles%%\\LLVM)")
    parser.add_argument("--llvm-license", type=Path, help="LLVM's LICENSE.TXT (default: <llvm>/LICENSE.TXT)")
    args = parser.parse_args()
    if not args.dest and not args.zip:
        parser.error("give --dest, --zip or both")

    version = args.version or "{}-{}".format(git("log", "-1", "--format=%cs") or "0000-00-00", git("rev-parse", "--short", "HEAD") or "local")
    with tempfile.TemporaryDirectory(prefix="jcc-package-") as temp:
        staged = Path(temp) / package_name(args.old_names)
        llvm = (args.llvm or default_llvm()).resolve()
        build_package(staged, args.build_dir.resolve(), args.config, version, llvm, (args.llvm_license or llvm / "LICENSE.TXT").resolve(), args.old_names)
        if args.dest:
            dest = args.dest.resolve()
            if dest.exists():
                # Only ever replace a package: never a folder that holds something else.
                if not (dest / manifest_name(args.old_names)).is_file():
                    sys.exit(f"make_package: {dest} exists and is not a {package_name(args.old_names)} package; not replacing it")
                make_writable(dest)  # source control may have made it read-only
                shutil.rmtree(dest)
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copytree(staged, dest)
            print(f"make_package: package {version} in {dest}")
        if args.zip:
            zip_path = args.zip.resolve()
            zip_path.parent.mkdir(parents=True, exist_ok=True)
            with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
                for path in sorted(staged.rglob("*")):
                    if path.is_file():
                        z.write(path, Path(package_name(args.old_names)) / path.relative_to(staged))
            print(f"make_package: package {version} in {zip_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
