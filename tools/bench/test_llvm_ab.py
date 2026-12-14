"""Tests for llvm_ab.py that run anywhere.

    python -m unittest discover -s tools/bench -p "test_llvm_ab*"
"""
from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import llvm_ab  # noqa: E402


class Tests(unittest.TestCase):
    def test_time_stamp_left_out(self):
        with tempfile.TemporaryDirectory() as d:
            a, b, big1, big2 = (Path(d) / n for n in ("a", "b", "c", "d"))
            a.write_bytes(b"\x64\x86\x02\x00" + b"\x11\x11\x11\x11" + b"rest")
            b.write_bytes(b"\x64\x86\x02\x00" + b"\x22\x22\x22\x22" + b"rest")
            self.assertEqual(llvm_ab.object_bytes(a), llvm_ab.object_bytes(b))
            big1.write_bytes(b"\x00\x00\xff\xff\x02\x00\x64\x86" + b"\x11\x11\x11\x11" + b"rest")
            big2.write_bytes(b"\x00\x00\xff\xff\x02\x00\x64\x86" + b"\x22\x22\x22\x22" + b"rest")
            self.assertEqual(llvm_ab.object_bytes(big1), llvm_ab.object_bytes(big2))
            b.write_bytes(b"\x64\x86\x02\x00" + b"\x22\x22\x22\x22" + b"diff")
            self.assertNotEqual(llvm_ab.object_bytes(a), llvm_ab.object_bytes(b))

    def test_clang_names(self):
        self.assertEqual(llvm_ab.parse_clangs(["official=C:/LLVM/bin/clang.exe", "/x/plain/bin/clang"]),
                         [("official", "C:/LLVM/bin/clang.exe"), ("plain", "/x/plain/bin/clang")])


if __name__ == "__main__":
    unittest.main()
