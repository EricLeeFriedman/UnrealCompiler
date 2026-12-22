#!/usr/bin/env python3
"""hybrid.py with small stand-ins for the compilers and the linker: which objects and links change,
and what the bisector finds."""
import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hybrid  # noqa: E402

# An object is a text file: who made it, then the names of the functions it defines.
COMPILER = '''import re, sys
who, args = WHO, [a for a in sys.argv[1:] if a != "compile"]
for i, a in enumerate(args):
    if a == "-o":
        text = open(args[i - 1]).read()
        if who == "ours" and "refuse" in text:
            print("not generated: refuse")
            sys.exit(1)
        open(args[i + 1], "w").write("".join("%s %s\\n" % (who, f) for f in re.findall(r"^define .*@(\\w+)", text, re.M)))
'''
# The linker writes the lines of what it reads; a library is the same with another ending.
LINKER = '''import os, sys
out = [a[5:] for a in sys.argv if a.startswith("/OUT:")][0]
open(out, "w").write("".join(sorted(line for a in sys.argv[1:] if not a.startswith("/") or os.path.exists(a) for line in open(a))))
open(os.path.join(os.path.dirname(out), "links.txt"), "a").write(os.path.basename(out) + "\\n")
'''


class HybridTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        r = self.root = Path(self.tmp.name)
        (r / "ll").mkdir()
        (r / "llvm.py").write_text(COMPILER.replace("WHO", '"llvm"'))
        (r / "ours.py").write_text(COMPILER.replace("WHO", '"ours"'))
        (r / "link.py").write_text(LINKER)
        actions, ours = [], []
        for i, name in enumerate(["a", "b", "c", "d"]):
            obj = r / (name + ".obj")
            (r / "ll" / (name + ".ll")).write_text("".join("define void @%s%d() {\n  ret void\n}\n" % (name, k) for k in range(4)))
            obj.write_text("".join("llvm %s%d\n" % (name, k) for k in range(4)))
            actions.append({"Id": i, "Type": "Compile", "CommandPath": "clang", "ProducedItems": [str(obj)]})
            ours.append({"name": name, "object": str(obj), "backend": i, "frontend": 100 + i})

        def link(i, out, *files):
            return {"Id": i, "Type": "Link", "CommandPath": sys.executable, "WorkingDirectory": str(r), "ProducedItems": [str(r / out)],
                    "CommandArguments": " ".join('"%s"' % x for x in [r / "link.py", *(r / f for f in files)]) + ' "/OUT:%s"' % (r / out)}
        actions += [link(10, "ab.dll", "a.obj", "b.obj"), link(11, "app.exe", "c.lib", "d.obj"), link(12, "c.lib", "c.obj")]
        (r / "c.lib").write_text((r / "c.obj").read_text())
        (r / "plan.json").write_text(json.dumps({"Actions": actions}))
        (r / "plan-summary.json").write_text(json.dumps({"ours": ours}))

    def tearDown(self):
        self.tmp.cleanup()

    def hybrid(self):
        h = hybrid.Hybrid(self.root, str(self.root / "ours.py"), str(self.root / "llvm.py"), 4, lambda text: None)
        h.prefix = [sys.executable]
        return h

    def linked(self):
        path = self.root / "links.txt"
        names = path.read_text().split() if path.exists() else []
        path.write_text("")
        return names

    def ours_in(self, name):
        return sorted(line.split()[1] for line in (self.root / name).read_text().splitlines() if line.startswith("ours"))

    def test_swaps_objects_and_runs_the_links_that_read_them(self):
        h = self.hybrid()
        self.assertEqual(h.set(h.choose(["link:ab"])), ({"a", "b"}, {}))
        self.assertEqual(self.linked(), ["ab.dll"])
        self.assertEqual(len(self.ours_in("ab.dll")), 8)
        # Nothing to do the second time, from a new process too.
        self.hybrid().set({"a", "b"})
        self.assertEqual(self.linked(), [])
        # A library first, then what reads it; and the modules no longer named go back.
        self.hybrid().set({"c"})
        self.assertEqual(sorted(self.linked()), ["ab.dll", "app.exe", "c.lib"])
        self.assertEqual((self.ours_in("ab.dll"), len(self.ours_in("app.exe"))), ([], 4))
        self.hybrid().set(set())
        self.assertEqual((self.root / "c.obj").read_text(), "llvm c0\nllvm c1\nllvm c2\nllvm c3\n")
        self.assertEqual(self.ours_in("app.exe"), [])

    def test_shares_are_nested(self):
        h = self.hybrid()
        h.objects = {"m%d" % i: "" for i in range(2000)}
        small, large = h.choose(["1%"]), h.choose(["10%"])
        self.assertTrue(small < large < h.choose(["all"]))
        self.assertTrue(150 < len(large) < 250)

    def test_modules_that_stay(self):
        (self.root / "ll" / "a.ll").write_text("; not generated: f\n")
        (self.root / "ll" / "b.ll").write_text("define void @refuse() {\n  ret void\n}\n")
        h = self.hybrid()
        self.assertEqual(h.set(h.choose(["all"])), ({"c", "d"}, {"b": "not generated: refuse"}))
        self.assertEqual(self.ours_in("ab.dll") if (self.root / "ab.dll").exists() else [], [])

    def test_a_module_or_an_object_made_again(self):
        h = self.hybrid()
        h.set({"a"})
        # LLVM's object of a new build is what the module goes back to.
        (self.root / "a.obj").write_text("llvm new\n")
        self.assertFalse(h.is_ours("a"))
        self.hybrid().set({"a"})
        self.assertEqual(len(self.ours_in("a.obj")), 4)
        # A new module is compiled again.
        (self.root / "ll" / "a.ll").write_text("define void @fresh() {\n  ret void\n}\n")
        self.hybrid().set({"a"})
        self.assertEqual(self.ours_in("ab.dll"), ["fresh"])
        self.hybrid().set(set())
        self.assertEqual((self.root / "a.obj").read_text(), "llvm new\n")

    def test_a_link_that_failed_runs_again(self):
        script = (self.root / "link.py").read_text()
        (self.root / "link.py").write_text("import sys\nsys.exit('no')\n")
        with self.assertRaises(hybrid.Failed):
            self.hybrid().set({"a"})
        (self.root / "link.py").write_text(script)
        self.hybrid().set({"a"})
        self.assertEqual(self.linked(), ["ab.dll"])

    def test_a_split_module_is_compiled_as_the_plan_says(self):
        h = self.hybrid()
        self.assertEqual(h.llvm_flags("a"), hybrid.full_build.BACKEND_FLAGS)
        h.llvm_steps["a"]["CommandArguments"] = "-O2 -mwaitpkg -c -x ir a.ll -o a.obj"
        self.assertEqual(h.llvm_flags("a"), ["-O2", "-mwaitpkg"])

    def test_bisects_to_a_function(self):
        self.hybrid().set(set())
        h = self.hybrid()

        def check():
            made = [x for name in ("ab.dll", "app.exe") if (self.root / name).exists() for x in self.ours_in(name)]
            return "c2" not in made
        result = h.bisect(h.choose(["all"]), check)
        self.assertEqual(result["error"], "")
        self.assertEqual([(f["module"], f["result"]["found"][0]["functions"]) for f in result["found"]], [("c", ["c2"])])
        self.assertEqual(self.ours_in("app.exe"), [])
        self.assertEqual((self.root / "c.obj").read_text(), "llvm c0\nllvm c1\nllvm c2\nllvm c3\n")
        self.assertEqual(h.bisect(h.choose(["link:ab"]), check)["error"], "the check does not fail with the modules given")


if __name__ == "__main__":
    unittest.main()
