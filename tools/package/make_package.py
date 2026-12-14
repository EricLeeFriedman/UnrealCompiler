#!/usr/bin/env python3
"""Makes the UnrealCompiler package: the folder a project or engine puts in ThirdParty.

    python tools/package/make_package.py --dest D:/Dev/HOSSMain/ThirdParty/UnrealCompiler
    python tools/package/make_package.py --zip dist/UnrealCompiler.zip

The package holds our programs and the engine-side executor, nothing else:

    UnrealCompiler/
      ucc-package.txt            format, version and commit; the executor checks the format
      README.md                  how to install, use and remove it
      Win64/ucc-build.exe        the executor UBT hands each build to
      Win64/ucc-shim.exe         our frontend; hands what it cannot compile to the build's clang-cl
      Win64/ucc-server.exe       the compile server (optional, UCC_BUILD_ARGS=--server ...)
      Win64/ucc.cfg              the shim's settings: frontend on
      Engine/UccBuildExecutor.cs        the executor's source, compiled into UBT
      Engine/install-ucc-executor.ps1   puts it into an engine (once per engine)

No LLVM or Microsoft files: the clang-cl, clang and lld-link a build uses are the ones UBT
already chose (an LLVM install), and our objects are made by that clang. See docs/packaging.md.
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
FORMAT = 1  # UccBuildExecutor.PackageFormat: change both together
PROGRAMS = ["ucc-build", "ucc-shim", "ucc-server"]

SHIM_CONFIG = """\
# Settings of ucc-shim.exe (src/server/config.h in the UnrealCompiler repository).
# ucc-build names the real compiler (the clang-cl UBT chose) in UCC_REAL_COMPILER, and the
# executor puts the cache and frontend.log under the build's Intermediate/UccBuild folder.
frontend = 1
"""


def find_program(build_dir: Path, name: str, config: str) -> Path:
    """The newest build of `name`, preferring the given configuration's folder."""
    exe = name + (".exe" if os.name == "nt" else "")
    hits = sorted(build_dir.rglob(exe), key=lambda p: p.stat().st_mtime, reverse=True)
    hits = [h for h in hits if h.is_file()]
    if not hits:
        sys.exit(f"make_package: {exe} not found under {build_dir}; build first (cmake --build ... --config {config})")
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


def build_package(out: Path, build_dir: Path, config: str, version: str) -> None:
    (out / "Win64").mkdir(parents=True)
    (out / "Engine").mkdir()
    for name in PROGRAMS:
        shutil.copy2(find_program(build_dir, name, config), out / "Win64" / (name + ".exe"))
    (out / "Win64" / "ucc.cfg").write_text(SHIM_CONFIG, newline="\r\n")
    shutil.copy2(REPO / "tools/engine/ubt/UccBuildExecutor.cs", out / "Engine")
    shutil.copy2(REPO / "tools/engine/install-ucc-executor.ps1", out / "Engine")
    shutil.copy2(REPO / "tools/package/README-package.md", out / "README.md")
    built = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    manifest = [
        "# UnrealCompiler package (docs/packaging.md). The executor reads format and version.",
        f"format = {FORMAT}",
        f"version = {version}",
        f"commit = {git('rev-parse', 'HEAD') or 'unknown'}",
        f"built = {built}",
        "tested_clang_cl = 20.1.8",
    ]
    (out / "ucc-package.txt").write_text("\n".join(manifest) + "\n", newline="\r\n")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--build-dir", type=Path, default=REPO / "build", help="where CMake built the programs")
    parser.add_argument("--config", default="Release", help="configuration folder to prefer (Visual Studio generators)")
    parser.add_argument("--dest", type=Path, help="the package folder to create or replace, ending in UnrealCompiler")
    parser.add_argument("--zip", type=Path, help="also write the package as a zip with one UnrealCompiler folder")
    parser.add_argument("--version", help="default: the commit's short hash and date")
    args = parser.parse_args()
    if not args.dest and not args.zip:
        parser.error("give --dest, --zip or both")

    version = args.version or "{}-{}".format(git("log", "-1", "--format=%cs") or "0000-00-00", git("rev-parse", "--short", "HEAD") or "local")
    with tempfile.TemporaryDirectory(prefix="ucc-package-") as temp:
        staged = Path(temp) / "UnrealCompiler"
        build_package(staged, args.build_dir.resolve(), args.config, version)
        if args.dest:
            dest = args.dest.resolve()
            if dest.exists():
                # Only ever replace a package: never a folder that holds something else.
                if not (dest / "ucc-package.txt").is_file():
                    sys.exit(f"make_package: {dest} exists and is not an UnrealCompiler package; not replacing it")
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
                        z.write(path, Path("UnrealCompiler") / path.relative_to(staged))
            print(f"make_package: package {version} in {zip_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
