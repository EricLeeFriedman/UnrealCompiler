"""Tests for share_inline.py and llvm_step.py that run anywhere (no compilers needed).

    python -m unittest discover -s tools/bench -p "test_share*"
"""
from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import share_inline  # noqa: E402

PAD = "linkonce_odr        "


def module(functions: dict[str, int]) -> tuple[str, str]:
    """A module as `ucc-frontend --ir --share-index` writes it, and its index: each function with
    `lines` lines of body."""
    text = "target triple = \"x86_64-pc-windows-msvc\"\n\n"
    index = "complete 1\n"
    for name, lines in functions.items():
        line = f"define {PAD} dso_local i32 @\"{name}\"(i32 %a0) comdat {{\n"
        field = len(text) + 7
        comdat = len(text) + line.index(" comdat {")
        body = "".join("  %t{0} = add i32 %a0, {0}\n".format(i) for i in range(lines - 1)) + "  ret i32 %a0\n"
        text += line + "L0:\n" + body + "}\n\n"
        index += f"{field} {comdat} {lines + 1} {name}\n"
    return text, index


def write(folder: Path, name: str, functions: dict[str, int]) -> Path:
    text, index = module(functions)
    ll = folder / f"{name}.ll"
    ll.write_text(text, newline="\n")
    ll.with_suffix(".share").write_text(index, newline="\n")
    return ll


def linkage(ll: Path, name: str) -> str:
    for line in ll.read_text().split("\n"):
        if f'@"{name}"(' in line and line.startswith(("define", "declare")):
            return " ".join(line.split()[:2]) if line.startswith("define") else "declare"
    return "none"


class ShareTests(unittest.TestCase):
    def test_owner_keeps_others_inline_only(self):
        with tempfile.TemporaryDirectory() as tmp:
            a = write(Path(tmp), "a", {"F": 20, "G": 20, "Tiny": 2})
            b = write(Path(tmp), "b", {"F": 20, "G": 20, "Tiny": 2})
            summary = share_inline.share([a, b])
            self.assertEqual(summary["shared_functions"], 2)
            for name in ("F", "G"):
                self.assertEqual(sorted([linkage(a, name), linkage(b, name)]), ["define available_externally", "define weak_odr"])
            self.assertEqual(linkage(a, "Tiny"), "define linkonce_odr")  # (under --min-lines)
            self.assertNotIn("available_externally dso_local i32 @\"F\"(i32 %a0) comdat", a.read_text() + b.read_text())

    def test_profile_declares_only_what_no_module_inlined(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            a = write(folder, "a", {"F": 20, "G": 20})
            b = write(folder, "b", {"F": 20, "G": 20})
            a.with_suffix(".inlined").write_text("G\nSomethingElse\n")
            b.with_suffix(".inlined").write_text("")
            profile = share_inline.make_profile([a, b])
            self.assertEqual(profile["never_inlined"], ["F"])
            path = folder / "p.json"
            path.write_text(json.dumps(profile))
            share_inline.share([a, b], declare_names=share_inline.read_profile(path))
            self.assertEqual(sorted([linkage(a, "F"), linkage(b, "F")]), ["declare", "define weak_odr"])
            self.assertEqual(sorted([linkage(a, "G"), linkage(b, "G")]), ["define available_externally", "define weak_odr"])
            # (The declared body is commented out, line by line, to its "}".)
            declared = a if linkage(a, "F") == "declare" else b
            body = declared.read_text().split('@"F"', 1)[1].split('define', 1)[0]
            self.assertTrue(all(line == "" or line.startswith(";") for line in body.split("\n")[1:]))

    def test_missing_profile_falls_back(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            a = write(folder, "a", {"F": 20})
            b = write(folder, "b", {"F": 20})
            self.assertIsNone(share_inline.read_profile(folder / "none.json"))
            share_inline.share([a, b], declare_names=share_inline.read_profile(folder / "none.json"))
            self.assertEqual(sorted([linkage(a, "F"), linkage(b, "F")]), ["define available_externally", "define weak_odr"])

    def test_wave_profiles_and_declares_outside_the_wave(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            wave = write(folder, "wave", {"F": 20, "G": 20, "H": 20})
            others = [write(folder, n, {"F": 20, "G": 20, "H": 20, "K": 20}) for n in ("b", "c", "d")]
            modules = [wave, *others]
            saved = share_inline.in_wave
            share_inline.in_wave = lambda module: module == "wave"
            try:
                # (A record left from an earlier build is forgotten before the wave records.)
                stale = others[0].with_suffix(".inlined")
                stale.write_text("F\n")
                wave.with_suffix(".inlined").write_text("F\nG\nK\n")
                share_inline.forget_wave_records(modules)
                self.assertFalse(wave.with_suffix(".inlined").exists())
                share_inline.share(modules)
                wave.with_suffix(".inlined").write_text("G\n")
                path = folder / "p.json"
                profile = share_inline.after_wave(modules, path)
            finally:
                share_inline.in_wave = saved
            # (K is not the wave's to judge; only records of the wave count.)
            self.assertEqual(profile["never_inlined"], ["F", "H"])
            self.assertEqual(profile["recorded"], 1)
            self.assertEqual(share_inline.read_profile(path), {"F", "H"})
            for name in ("F", "H"):
                kinds = sorted(linkage(m, name) for m in modules)
                # (The owner keeps its definition; the wave, built already, keeps its copy.)
                self.assertEqual(kinds.count("define weak_odr"), 1)
                self.assertEqual(kinds.count("declare"), 3 if linkage(wave, name) == "define weak_odr" else 2)
                self.assertNotEqual(linkage(wave, name), "declare")
            for name in ("G", "K"):
                self.assertNotIn("declare", [linkage(m, name) for m in modules])
            # (With the profile there, a second run changes nothing.)
            self.assertIsNone(share_inline.after_wave(modules, path))

    def test_in_wave_takes_about_a_tenth(self):
        picked = sum(share_inline.in_wave(f"{i:05d}_Engine_Module{i}") for i in range(10000))
        self.assertTrue(800 < picked < 1200, picked)


FAKE_CLANG = """import sys
sys.stderr.write("remark: <unknown>:0:0: 'F' inlined into 'G' with (cost=5, threshold=225) [-Rpass=inline]\\n")
sys.stderr.write("remark: <unknown>:0:0: 'F' inlined into 'H' with (cost=5, threshold=225) [-Rpass=inline]\\n")
sys.stderr.write("remark: <unknown>:0:0: '??0X@@QEAA@XZ' inlined into 'G' with (cost=5, threshold=225) [-Rpass=inline]\\n")
sys.stderr.write("warning: something else\\n")
sys.exit(int(sys.argv[1]))
"""


class LlvmStepTests(unittest.TestCase):
    def run_step(self, code: int):
        with tempfile.TemporaryDirectory() as tmp:
            fake = Path(tmp) / "fake_clang.py"
            fake.write_text(FAKE_CLANG)
            out = Path(tmp) / "m.inlined"
            r = subprocess.run([sys.executable, str(HERE / "llvm_step.py"), "--inlined", str(out), "--", sys.executable, str(fake), str(code)],
                               capture_output=True, text=True)
            return r, (out.read_text() if out.exists() else None)

    def test_records_inlined_functions_and_passes_the_rest(self):
        r, recorded = self.run_step(0)
        self.assertEqual(r.returncode, 0)
        self.assertEqual(recorded, "??0X@@QEAA@XZ\nF\n")
        self.assertEqual(r.stderr, "warning: something else\n")

    def test_no_record_once_there_is_a_profile(self):
        with tempfile.TemporaryDirectory() as tmp:
            fake = Path(tmp) / "fake_clang.py"
            fake.write_text(FAKE_CLANG)
            profile = Path(tmp) / "p.json"
            profile.write_text("{}")
            out = Path(tmp) / "m.inlined"
            r = subprocess.run([sys.executable, str(HERE / "llvm_step.py"), "--inlined", str(out), "--unless", str(profile), "--",
                                sys.executable, str(fake), "0"], capture_output=True, text=True)
            self.assertEqual(r.returncode, 0)
            self.assertFalse(out.exists())

    def test_a_failed_step_leaves_no_record(self):
        r, recorded = self.run_step(3)
        self.assertEqual(r.returncode, 3)
        self.assertIsNone(recorded)


if __name__ == "__main__":
    unittest.main()
