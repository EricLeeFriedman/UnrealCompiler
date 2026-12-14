#!/usr/bin/env python3
"""Checks make_package.py's layout against what UccBuildExecutor.cs requires of a package.

Runs on any host with stand-in programs, so it needs no Windows build:
    python -m unittest discover -s tools/package
"""

import os
import re
import subprocess
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
EXECUTOR = (REPO / "tools/engine/ubt/UccBuildExecutor.cs").read_text()


def make(build_dir: Path, *args: str) -> subprocess.CompletedProcess:
    return subprocess.run([sys.executable, str(HERE / "make_package.py"), "--build-dir", str(build_dir),
                           "--version", "test", *args], capture_output=True, text=True, timeout=60)


class MakePackage(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="ucc package test ")
        self.root = Path(self._temp.name)
        self.build = self.root / "build"
        suffix = ".exe" if os.name == "nt" else ""
        for sub, name in (("src/exec", "ucc-build"), ("src/server", "ucc-shim"), ("src/server", "ucc-server")):
            (self.build / sub).mkdir(parents=True, exist_ok=True)
            (self.build / sub / (name + suffix)).write_bytes(name.encode())

    def tearDown(self):
        self._temp.cleanup()

    def test_layout_is_what_the_executor_checks(self):
        dest = self.root / "ThirdParty" / "UnrealCompiler"
        result = make(self.build, "--dest", str(dest))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

        # Every file the executor requires, by the names it uses.
        required = re.search(r'new\[\] \{ ([^}]*) \}', EXECUTOR).group(1)
        for name in re.findall(r'"([^"]+)"', required):
            self.assertTrue((dest / "Win64" / name).is_file(), name)
        self.assertEqual((dest / "Win64" / "ucc-shim.exe").read_bytes(), b"ucc-shim")

        # The format the executor reads, and the version it reports.
        fields = dict(line.split(" = ", 1) for line in (dest / "ucc-package.txt").read_text().splitlines()
                      if not line.startswith("#"))
        executor_format = re.search(r"const int PackageFormat = (\d+);", EXECUTOR).group(1)
        self.assertEqual(fields["format"], executor_format)
        self.assertEqual(fields["version"], "test")

        # The shim compiles with our frontend; the real compiler comes from ucc-build.
        config = (dest / "Win64" / "ucc.cfg").read_text()
        self.assertIn("frontend = 1", config)
        settings = [line for line in config.splitlines() if line and not line.startswith("#")]
        self.assertEqual(settings, ["frontend = 1"])
        self.assertTrue((dest / "Engine" / "UccBuildExecutor.cs").is_file())
        self.assertTrue((dest / "Engine" / "install-ucc-executor.ps1").is_file())
        self.assertTrue((dest / "README.md").is_file())
        # Nothing from LLVM or Microsoft.
        names = {p.name.lower() for p in dest.rglob("*")}
        self.assertFalse(names & {"clang-cl.exe", "clang.exe", "lld-link.exe", "link.exe", "cl.exe"})

        # Made again over itself: replaced, even with a read-only file left by source control.
        (dest / "Win64" / "ucc.cfg").chmod(0o444)
        (dest / "stale.txt").write_text("x")
        result = make(self.build, "--dest", str(dest))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertFalse((dest / "stale.txt").exists())

    def test_never_replaces_another_folder(self):
        dest = self.root / "ThirdParty" / "UnrealCompiler"
        dest.mkdir(parents=True)
        (dest / "precious.txt").write_text("keep")
        result = make(self.build, "--dest", str(dest))
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual((dest / "precious.txt").read_text(), "keep")

    def test_zip(self):
        zip_path = self.root / "out" / "UnrealCompiler.zip"
        result = make(self.build, "--zip", str(zip_path))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        with zipfile.ZipFile(zip_path) as z:
            names = set(z.namelist())
        self.assertIn("UnrealCompiler/ucc-package.txt", names)
        self.assertIn("UnrealCompiler/Win64/ucc-build.exe", names)

    def test_missing_program(self):
        for exe in self.build.rglob("ucc-shim*"):
            exe.unlink()
        result = make(self.build, "--dest", str(self.root / "UnrealCompiler"))
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("ucc-shim", result.stderr)


if __name__ == "__main__":
    unittest.main()
