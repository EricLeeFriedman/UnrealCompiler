#!/usr/bin/env python3
"""Checks make_package.py's layout against what JccBuildExecutor.cs requires of a package.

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
PACKAGE_CS = (REPO / "tools/engine/ubt/JccPackage.cs").read_text()


def make(build_dir: Path, *args: str) -> subprocess.CompletedProcess:
    llvm = build_dir.parent / "llvm"
    return subprocess.run([sys.executable, str(HERE / "make_package.py"), "--build-dir", str(build_dir),
                           "--version", "test", "--llvm", str(llvm), *args], capture_output=True, text=True, timeout=60)


class MakePackage(unittest.TestCase):
    def setUp(self):
        self._temp = tempfile.TemporaryDirectory(prefix="jcc package test ")
        self.root = Path(self._temp.name)
        self.build = self.root / "build"
        suffix = ".exe" if os.name == "nt" else ""
        for sub, name in (("src/exec", "jcc-build"), ("src/exec", "jcc-ninja"), ("src/server", "jcc-shim")):
            (self.build / sub).mkdir(parents=True, exist_ok=True)
            (self.build / sub / (name + suffix)).write_bytes(name.encode())
        # A stand-in LLVM 20 install (not runnable here): clang-cl, lld-link, headers, runtime
        # libraries and its license.
        llvm = self.root / "llvm"
        (llvm / "bin").mkdir(parents=True)
        (llvm / "bin" / "clang-cl.exe").write_bytes(b"clang-cl")
        (llvm / "bin" / "lld-link.exe").write_bytes(b"lld-link")
        (llvm / "bin" / "clang.exe").write_bytes(b"clang")
        (llvm / "lib" / "clang" / "20" / "include").mkdir(parents=True)
        (llvm / "lib" / "clang" / "20" / "include" / "intrin.h").write_text("// clang's")
        (llvm / "lib" / "clang" / "20" / "lib" / "windows").mkdir(parents=True)
        (llvm / "lib" / "clang" / "20" / "lib" / "windows" / "clang_rt.builtins-x86_64.lib").write_bytes(b"lib")
        (llvm / "LICENSE.TXT").write_text("Apache License v2.0 with LLVM Exceptions")

    def tearDown(self):
        self._temp.cleanup()

    def test_layout_is_what_the_executor_checks(self):
        dest = self.root / "ThirdParty" / "JCC"
        result = make(self.build, "--dest", str(dest))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

        # Every file UBT's side requires (JccPackage.RequiredFiles), and the format it reads.
        required = re.search(r"RequiredFiles =\s*\{([^}]*)\}", PACKAGE_CS).group(1)
        names = re.findall(r'"([^"]+)"', required)
        self.assertGreaterEqual(len(names), 5)
        for name in names:
            self.assertTrue((dest / name).is_file(), name)
        fields = dict(line.split(" = ", 1) for line in (dest / "jcc-package.txt").read_text().splitlines()
                      if not line.startswith("#"))
        self.assertEqual(fields["format"], re.search(r"public const int Format = (\d+);", PACKAGE_CS).group(1))
        self.assertEqual(fields["version"], "test")
        self.assertEqual(fields["llvm"], "20")

        # The toolchain: our frontend as clang-cl, LLVM's clang-cl behind it, laid out as UBT
        # expects an LLVM install (bin, lib/clang/<major>).
        toolchain = dest / "Win64" / "toolchain"
        self.assertEqual((toolchain / "bin" / "jcc.exe").read_bytes(), b"jcc-shim")
        self.assertFalse((toolchain / "bin" / "clang-cl.exe").exists())  # UBT runs ours by its own name
        self.assertEqual((toolchain / "llvm" / "bin" / "clang-cl.exe").read_bytes(), b"clang-cl")
        self.assertEqual((toolchain / "bin" / "lld-link.exe").read_bytes(), b"lld-link")
        self.assertTrue((toolchain / "lib" / "clang" / "20" / "include" / "intrin.h").is_file())
        self.assertTrue((toolchain / "lib" / "clang" / "20" / "lib" / "windows" / "clang_rt.builtins-x86_64.lib").is_file())
        self.assertIn("LLVM Exceptions", (toolchain / "LICENSE-LLVM.TXT").read_text())
        settings = dict(line.split(" = ", 1) for line in (toolchain / "bin" / "jcc.cfg").read_text().splitlines()
                        if line and not line.startswith("#"))
        self.assertEqual(settings["real_compiler"], "..\\llvm\\bin\\clang-cl.exe")
        self.assertEqual(settings["frontend"], "1")
        self.assertTrue((toolchain / "bin" / settings["resource_dir"].replace("\\", "/") / "include" / "intrin.h").is_file())
        self.assertTrue(settings["cache_dir"].startswith("%LOCALAPPDATA%"))
        for name in ("install-jcc.ps1", "install_jcc.py", "JccPackage.cs", "JccBuildExecutor.cs"):
            self.assertTrue((dest / "Engine" / name).is_file(), name)
        self.assertTrue((dest / "MSBuild" / "jcc.targets").is_file())
        self.assertTrue((dest / "README.md").is_file())
        self.assertIn("MIT License", (dest / "LICENSE.md").read_text())
        # Nothing from Microsoft, and LLVM's clang only once.
        all_names = [p.name.lower() for p in dest.rglob("*")]
        self.assertFalse(set(all_names) & {"link.exe", "cl.exe", "clang.exe"})

        # Made again over itself: replaced, even with a read-only file left by source control.
        (dest / "Win64" / "toolchain" / "bin" / "jcc.cfg").chmod(0o444)
        (dest / "stale.txt").write_text("x")
        result = make(self.build, "--dest", str(dest))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertFalse((dest / "stale.txt").exists())

    def test_old_names(self):
        """--old-names: the same programs as the engine change from before the rename requires them."""
        dest = self.root / "ThirdParty" / "UnrealCompiler"
        result = make(self.build, "--old-names", "--dest", str(dest))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        old_cs = (HERE / "old-names" / "UccPackage.cs").read_text()
        for name in re.findall(r'"([^"]+)"', re.search(r"RequiredFiles =\s*\{([^}]*)\}", old_cs).group(1)):
            self.assertTrue((dest / name).is_file(), name)
        fields = dict(line.split(" = ", 1) for line in (dest / "ucc-package.txt").read_text().splitlines() if not line.startswith("#"))
        self.assertEqual(fields["format"], re.search(r"public const int Format = (\d+);", old_cs).group(1))
        self.assertEqual((dest / "Win64" / "toolchain" / "bin" / "ucc.exe").read_bytes(), b"jcc-shim")
        self.assertIn("%LOCALAPPDATA%\\UnrealCompiler\\cache", (dest / "Win64" / "toolchain" / "bin" / "ucc.cfg").read_text())
        for name in ("install-ucc.ps1", "install_ucc.py", "UccPackage.cs", "UccBuildExecutor.cs"):
            self.assertEqual((dest / "Engine" / name).read_bytes(), (HERE / "old-names" / name).read_bytes())
        self.assertFalse([p.name for p in dest.rglob("*") if "jcc" in p.name.lower()])
        self.assertIn("JCC", (dest / "README.md").read_text())

    def test_never_replaces_another_folder(self):
        dest = self.root / "ThirdParty" / "JCC"
        dest.mkdir(parents=True)
        (dest / "precious.txt").write_text("keep")
        result = make(self.build, "--dest", str(dest))
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual((dest / "precious.txt").read_text(), "keep")

    def test_zip(self):
        zip_path = self.root / "out" / "JCC.zip"
        result = make(self.build, "--zip", str(zip_path))
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        with zipfile.ZipFile(zip_path) as z:
            names = set(z.namelist())
        self.assertIn("JCC/jcc-package.txt", names)
        self.assertIn("JCC/Win64/jcc-build.exe", names)
        self.assertIn("JCC/Win64/jcc-ninja.exe", names)

    def test_llvm_needs_its_license(self):
        (self.root / "llvm" / "LICENSE.TXT").unlink()
        result = make(self.build, "--dest", str(self.root / "JCC"))
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("license", result.stderr)

    def test_missing_program(self):
        for exe in self.build.rglob("jcc-shim*"):  # (the toolchain's clang-cl.exe)
            exe.unlink()
        result = make(self.build, "--dest", str(self.root / "JCC"))
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("jcc-shim", result.stderr)


if __name__ == "__main__":
    unittest.main()
