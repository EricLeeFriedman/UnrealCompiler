"""Tests for passthrough_check.py.

The pure tests run anywhere:
    python -m unittest discover -s tools/ubt

The end-to-end test needs the built server, shim and fake compiler. build.py test passes them in through
UCC_TEST_SERVER, UCC_TEST_SHIM and UCC_TEST_COMPILER; without those it is skipped.
"""
from __future__ import annotations

import io
import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
import uuid
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import passthrough_check as pc  # noqa: E402

EXE = ".exe" if os.name == "nt" else ""


class PureTests(unittest.TestCase):
    def test_split_command_keeps_the_rest_verbatim(self):
        self.assertEqual(pc.split_command('"C:/Program Files/LLVM/bin/clang-cl.exe" @"D:/a b/x.rsp" /Fo"y.obj"'),
                         ("C:/Program Files/LLVM/bin/clang-cl.exe", ' @"D:/a b/x.rsp" /Fo"y.obj"'))
        self.assertEqual(pc.split_command("clang-cl.exe  @x.rsp   -c"), ("clang-cl.exe", " @x.rsp   -c"))
        self.assertEqual(pc.split_command("clang-cl.exe"), ("clang-cl.exe", ""))
        with self.assertRaises(ValueError):
            pc.split_command('"unterminated')

    def test_mask_coff_timestamp(self):
        regular = b"\x64\x86\x05\x00" + b"\xAA\xBB\xCC\xDD" + bytes(range(12)) + b"body"
        masked = pc.mask_coff_timestamp(regular)
        self.assertEqual(masked[4:8], b"\0\0\0\0")
        self.assertEqual(masked[:4] + masked[8:], regular[:4] + regular[8:])
        bigobj = b"\x00\x00\xff\xff\x02\x00\x64\x86" + b"\x11\x22\x33\x44" + b"rest of header and body"
        masked = pc.mask_coff_timestamp(bigobj)
        self.assertEqual(masked[8:12], b"\0\0\0\0")
        self.assertEqual(masked[:8] + masked[12:], bigobj[:8] + bigobj[12:])
        other = b"foo.obj: foo.cpp \\\n  bar.h\n"
        self.assertEqual(pc.mask_coff_timestamp(other), other)
        self.assertEqual(pc.mask_coff_timestamp(b""), b"")

    def test_compare_outputs(self):
        obj1 = b"\x64\x86\x01\x00" + b"\x01\x00\x00\x00" + bytes(12) + b"code"
        obj2 = b"\x64\x86\x01\x00" + b"\x02\x00\x00\x00" + bytes(12) + b"code"
        obj3 = b"\x64\x86\x01\x00" + b"\x02\x00\x00\x00" + bytes(12) + b"CODE"
        self.assertEqual(pc.compare_outputs({"a.obj": obj1, "a.d": b"x"}, {"a.obj": obj1, "a.d": b"x"}),
                         ("identical", []))
        self.assertEqual(pc.compare_outputs({"a.obj": obj1}, {"a.obj": obj2}), ("timestamp-only", ["a.obj"]))
        self.assertEqual(pc.compare_outputs({"a.obj": obj1}, {"a.obj": obj3}), ("different", ["a.obj"]))
        self.assertEqual(pc.compare_outputs({"a.obj": obj1, "a.d": b"x"}, {"a.obj": obj1}), ("different", ["a.d"]))
        self.assertEqual(pc.compare_outputs({"a.obj": obj1, "a.d": b"x"}, {"a.obj": obj2, "a.d": b"y"}),
                         ("different", ["a.d"]))

    def test_summary_overhead(self):
        def row(direct, shim, server, result="identical"):
            return {"file": "f.cpp", "exit_code": 0, "ok": result != "MISMATCH", "shim_result": result,
                    "server_result": result, "shim_problems": "", "server_problems": "",
                    "_times": {"direct": direct, "shim": shim, "server": server}}
        rows = [row([0.100, 0.102, 0.098], [0.105, 0.106, 0.104], [0.106, 0.108, 0.107]),
                row([0.200, 0.200, 0.200], [0.203, 0.203, 0.203], [0.206, 0.206, 0.206])]
        s = pc.summarize(rows, {"compiles": "10", "overhead_us_total": "1000"},
                         {"compiles": "18", "overhead_us_total": "1800"})
        self.assertEqual(s["commands"], 2)
        self.assertEqual(s["server_results"], {"identical": 2})
        self.assertAlmostEqual(s["server_overhead_ms"]["mean"], 6.5, places=3)
        self.assertAlmostEqual(s["shim_overhead_ms"]["mean"], 4.0, places=3)
        self.assertAlmostEqual(s["server_overhead_percent_of_compile_time"], 100 * 13 / 300, places=2)
        self.assertEqual(s["server_internal"], {**s["server_internal"], "compiles": 8, "overhead_us_mean": 100.0})
        self.assertEqual(s["mismatches"], [])


@unittest.skipUnless(os.environ.get("UCC_TEST_SHIM"), "needs the built server, shim and fake compiler (run via build.py test)")
class EndToEndTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp(prefix="ucc-pc-")).resolve()
        self.server = Path(os.environ["UCC_TEST_SERVER"]).resolve()
        self.compiler = Path(os.environ["UCC_TEST_COMPILER"]).resolve()
        bin_dir = self.root / "toolchain" / "bin"
        bin_dir.mkdir(parents=True)
        shutil.copy2(os.environ["UCC_TEST_SHIM"], bin_dir / f"clang-cl{EXE}")
        (bin_dir / "ucc.cfg").write_text(f"real_compiler = {self.compiler}\nserver = {self.server}\n"
                                         "start_timeout_ms = 10000\n", encoding="utf-8")
        self.endpoint = (rf"\\.\pipe\ucc-pc-test-{os.getpid()}-{uuid.uuid4().hex[:8]}" if os.name == "nt"
                         else str(self.root / "ucc.sock"))

    def tearDown(self):
        subprocess.run([str(self.server), "--stop", "--endpoint", self.endpoint], capture_output=True)
        shutil.rmtree(self.root, ignore_errors=True)

    def check(self, flags_per_file):
        obj = self.root / "obj"
        obj.mkdir(exist_ok=True)
        entries = []
        for name, flags in flags_per_file.items():
            out = (obj / f"{name}.obj").as_posix()
            # UBT writes the command with forward slashes and the compiler path first.
            entries.append({"file": f"D:/src/{name}.cpp", "directory": self.root.as_posix(), "output": out,
                            "command": f'"C:/somewhere/else/clang-cl.exe" --out "{out}" {name}.cpp {flags}'})
        db = self.root / "compile_commands.json"
        db.write_text(json.dumps(entries), encoding="utf-8")
        buf = io.StringIO()
        with redirect_stdout(buf):
            code = pc.main(["--commands", str(db), "--toolchain", str(self.root / "toolchain"), "--sample", "0",
                            "--reps", "2", "--endpoint", self.endpoint, "--out", str(self.root / "results")])
        summary = json.loads((self.root / "results" / "summary.json").read_text())
        return code, summary, buf.getvalue()

    def test_identical_outputs_pass(self):
        code, summary, log = self.check({"a": "", "b": "--spam 20", "c": "--exit 3", "d": "--coff-stamp"})
        self.assertEqual(code, 0, log)
        self.assertEqual(summary["commands"], 4)
        self.assertEqual(summary["failed_compiles"], 1)  # a failing compile must fail the same way
        self.assertEqual(summary["server_results"], {"identical": 3, "timestamp-only": 1})
        self.assertEqual(summary["shim_results"], {"identical": 3, "timestamp-only": 1})
        self.assertEqual(summary["mismatches"], [])
        # 4 commands x (1 compare run + 2 timed runs) went through the server.
        self.assertEqual(summary["server_internal"]["compiles"], 12)
        self.assertIn("RESULT: identical outputs", log)
        self.assertTrue((self.root / "results" / "results.csv").is_file())

    def test_unstable_compiler_is_reported_not_blamed(self):
        code, summary, log = self.check({"a": "", "u": "--unstable"})
        self.assertEqual(code, 0, log)
        self.assertEqual(summary["server_results"], {"identical": 1, "not-reproducible": 1})


if __name__ == "__main__":
    unittest.main()
