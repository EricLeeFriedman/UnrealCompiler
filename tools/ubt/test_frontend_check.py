"""Tests for frontend_check.py, and through it for the shim's frontend route (cc_compile.h).

The pure tests run anywhere:
    python -m unittest discover -s tools/ubt

The end-to-end test needs the built shim and ucc-frontend (build.py test passes them in UCC_TEST_SHIM and
UCC_TEST_FRONTEND) and a real LLVM: clang-cl and clang from UCC_TEST_LLVM_BIN, or else
C:\\Program Files\\LLVM\\bin on Windows and clang on the PATH elsewhere. Without them it is skipped.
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
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import frontend_check as fc  # noqa: E402

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""


class PureTests(unittest.TestCase):
    def test_redirect_outputs(self):
        self.assertEqual(fc.redirect_outputs(["/c", "a.cpp", "/Fo..\\x\\a.cpp.obj", "/clang:-MD", "/clang:-MF..\\x\\a.cpp.d", "-Fob.obj"], "o", "d"),
                         ["/c", "a.cpp", "/Foo", "/clang:-MD", "/clang:-MFd", "/Foo"])

    def test_classify(self):
        self.assertEqual(fc.classify(True, True, True), "identical")
        self.assertEqual(fc.classify(True, True, False), "different")
        self.assertEqual(fc.classify(True, False, False), "fell-back")
        self.assertEqual(fc.classify(False, True, False), "only-drop-in")
        self.assertEqual(fc.classify(False, False, False), "both-clang-cl")


def find_llvm():
    """(clang-cl, clang) of a real LLVM, or None."""
    given = os.environ.get("UCC_TEST_LLVM_BIN")
    if given:
        return str(Path(given) / f"clang-cl{EXE}"), str(Path(given) / f"clang{EXE}")
    if WINDOWS:
        bin_dir = Path(os.environ.get("ProgramFiles", r"C:\Program Files")) / "LLVM" / "bin"
        if (bin_dir / "clang-cl.exe").exists() and (bin_dir / "clang.exe").exists():
            return str(bin_dir / "clang-cl.exe"), str(bin_dir / "clang.exe")
        return None
    clang = shutil.which("clang")
    return (clang, clang) if clang else None


LLVM = find_llvm()

HEADER = """#pragma once
struct Shape {
    int sides;
    int corners() const { return sides * SCALE; }
};
"""
SOURCES = {
    # Ours: a function, an inline member it calls, a string with the date.
    "a.cpp": '#include "shape.h"\nint corners_of(Shape s) { return s.corners() + 1; }\nconst char* built() { return __DATE__ " " __TIME__; }\n',
    # A file with an error: clang-cl compiles it after our route gives up, and fails.
    "bad.cpp": "int broken( { return 0; }\n",
    # A C file: ours too, as C.
    "c.c": "struct P { int x, y; };\nstatic const struct P origin = { .y = 2 };\nint c_function(int x) { return x + origin.y + (int)sizeof('a'); }\n",
}


@unittest.skipUnless(os.environ.get("UCC_TEST_SHIM") and os.environ.get("UCC_TEST_FRONTEND") and LLVM,
                     "needs the built shim and ucc-frontend (run via build.py test) and a real clang-cl and clang")
class EndToEndTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp(prefix="ucc-fc-")).resolve()
        clang_cl, clang = LLVM
        if not WINDOWS:
            # clang takes its cl mode from the name it is run by.
            llvm = self.root / "llvm"
            llvm.mkdir()
            os.symlink(clang_cl, llvm / "clang-cl")
            os.symlink(clang, llvm / "clang")
            clang_cl, clang = str(llvm / "clang-cl"), str(llvm / "clang")
        bin_dir = self.root / "toolchain" / "bin"
        bin_dir.mkdir(parents=True)
        shutil.copy2(os.environ["UCC_TEST_SHIM"], bin_dir / f"clang-cl{EXE}")
        self.log = self.root / "toolchain" / "frontend.log"
        (bin_dir / "ucc.cfg").write_text(f"real_compiler = {clang_cl}\nclang = {clang}\nfrontend = 1\nfrontend_log = {self.log}\n", encoding="utf-8")
        src = self.root / "src"
        (src / "inc").mkdir(parents=True)
        (src / "inc" / "shape.h").write_text(HEADER, encoding="utf-8")
        actions = []
        for index, (name, text) in enumerate(SOURCES.items()):
            (src / name).write_text(text, encoding="utf-8")
            obj = self.root / "out" / f"{name}.obj"
            rsp = src / f"{name}.rsp"
            # As UBT writes them: the source and its settings in a response file, quoted.
            rsp.write_text(f'"{name}"\n/I "inc"\n/DSCALE=2\n/Zp8\n/MD\n/c\n/Fo"{obj}"\n/clang:-MD\n/clang:-MF"{obj}.d"\n', encoding="utf-8")
            actions.append({"Id": index + 1, "Type": "Compile", "CommandPath": r"C:\LLVM\bin\clang-cl.exe", "CommandArguments": f'@"{rsp}"',
                            "WorkingDirectory": str(src), "ProducedItems": [str(obj)]})
        self.actions = self.root / "actions.json"
        self.actions.write_text(json.dumps({"Actions": actions}), encoding="utf-8")

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def test_drop_in_makes_full_builds_objects(self):
        buf = io.StringIO()
        with redirect_stdout(buf):
            code = fc.main(["--actions", str(self.actions), "--toolchain", str(self.root / "toolchain"), "--ucc-frontend", os.environ["UCC_TEST_FRONTEND"],
                            "--work", str(self.root / "work"), "--sample", "0", "--include-others"])
        results = json.loads((self.root / "work" / "results.json").read_text())
        rows = {r["name"].split("_", 1)[1]: r for r in results["rows"]}
        self.assertEqual(code, 0, buf.getvalue() + json.dumps(results, indent=1))
        self.assertEqual(rows["a.cpp.obj"]["result"], "identical")
        self.assertTrue(rows["a.cpp.obj"]["depfile_ok"])
        self.assertEqual(rows["bad.cpp.obj"]["result"], "both-clang-cl")
        self.assertNotEqual(rows["bad.cpp.obj"]["drop_in_exit_code"], 0)  # clang-cl's error, as without the route
        self.assertEqual(rows["c.c.obj"]["result"], "identical")
        self.assertEqual(rows["c.c.obj"]["drop_in_exit_code"], 0)
        # One line per compile: who compiled it, and why clang-cl did.
        log = [line.split("\t") for line in self.log.read_text(encoding="utf-8").splitlines()]
        self.assertEqual([(line[0], line[2]) for line in log], [("ours", "a.cpp"), ("clang-cl", "bad.cpp"), ("ours", "c.c")])

    def test_drop_in_alone(self):
        """UBT's own way: the shim on the response file, the object where /Fo says, the predefined
        macros made once and reused, and UCC_FRONTEND=0 turning the route off."""
        src = self.root / "src"
        shim = str(self.root / "toolchain" / "bin" / f"clang-cl{EXE}")
        obj = self.root / "out" / "a.cpp.obj"
        obj.parent.mkdir(exist_ok=True)
        env = dict(os.environ, UCC_DISABLE="1", UCC_VERBOSE="1")
        for _ in range(2):
            r = subprocess.run([shim, "@a.cpp.rsp"], cwd=src, capture_output=True, text=True, env=env)
            self.assertEqual(r.returncode, 0, r.stderr)
            self.assertIn("compiled by our frontend", r.stderr)
            self.assertTrue(obj.exists())
            self.assertFalse(Path(f"{obj}.ucc.ll").exists())
        cache = self.root / "toolchain" / "bin" / "ucc-cache"
        self.assertEqual(len(list(cache.glob("predefines_*.h"))), 1)
        self.assertEqual(list(cache.glob("*.tmp")) + list(cache.glob("*.rsp")), [])
        dep = Path(f"{obj}.d").read_text(encoding="utf-8")
        self.assertTrue(dep.startswith(f"{obj}:".replace(" ", "\\ ")), dep)
        self.assertIn("shape.h", dep)
        r = subprocess.run([shim, "@a.cpp.rsp"], cwd=src, capture_output=True, text=True, env=dict(env, UCC_FRONTEND="0"))
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertNotIn("our frontend", r.stderr)

    def test_precompiled_header(self):
        """A PCH create (/Yc) as UBT writes it for clang-cl: our object and a .pch of ours, a compile
        that uses it by force-including the header, and clang-cl reading the header itself when it
        has to compile such a file, since clang cannot read our .pch."""
        src = self.root / "src"
        shim = str(self.root / "toolchain" / "bin" / f"clang-cl{EXE}")
        out = self.root / "out"
        out.mkdir(exist_ok=True)
        # UBT's shared PCH: the header and its .pch in an intermediate folder, PCH.<header>.cpp beside it.
        (out / "Pch.h").write_text('#pragma once\n#include "shape.h"\nstruct __declspec(dllexport) Exported { int f() { return SCALE + 1; } };\n',
                                   encoding="utf-8")
        (out / "Pch.cpp").write_text('// Generated by UnrealBuildTool\n#include "Pch.h"\n', encoding="utf-8")
        common = f'/I "inc"\n/DSCALE=2\n/Zp8\n/MD\n/c\n'
        (src / "pch.rsp").write_text(f'"..{os.sep}out{os.sep}Pch.cpp"\n{common}/Yc"Pch.h"\n/Fp"{out / "Pch.h.pch"}"\n/Fo"{out / "Pch.h.obj"}"\n'
                                     f'/clang:-MD\n/clang:-MF"{out / "Pch.h.obj.d"}"\n', encoding="utf-8")
        # late.h is made after the PCH, in the folder the image listed, as UBT's ISPC headers are.
        (src / "use.cpp").write_text('#include "late.h"\nint use(Shape s) { return s.corners() + Exported().f() + LATE; }\n', encoding="utf-8")
        (src / "use.rsp").write_text(f'"use.cpp"\n{common}/I "{out}"\n/FI"{out / "Pch.h"}"\n/Fo"{out / "use.cpp.obj"}"\n', encoding="utf-8")
        env = dict(os.environ, UCC_DISABLE="1", UCC_VERBOSE="1", UCC_KEEP_IR="1")

        r = subprocess.run([shim, "@pch.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("compiled by our frontend", r.stderr)
        self.assertTrue((out / "Pch.h.obj").exists())
        # The .pch: our magic line, the header's name and the stamp of the image of the header as a
        # prefix (src/parse/pch.h), which is beside it, where UBA does not send it.
        if "the image's addresses are taken" in r.stderr:
            self.skipTest("a sanitizer keeps its own memory at the image's addresses")
        self.assertIn("predefines and image", r.stderr)
        pch = (out / "Pch.h.pch").read_text(encoding="utf-8").split("\n")
        self.assertEqual(pch[0], "ucc precompiled header 1")
        self.assertRegex(pch[2], r"^image [0-9a-f]{16}$")
        # Then its own arguments, to make the image again with (cc_refresh_pch_image).
        self.assertEqual(pch[3], "arg @pch.rsp")
        self.assertEqual(len(pch), 5)
        self.assertEqual((out / "Pch.h.pch.img").read_bytes()[:7], b"UCPCH05")
        self.assertIn("Pch.h", (out / "Pch.h.obj.d").read_text(encoding="utf-8"))
        # The PCH's object holds the header's exported functions only, as clang-cl's /Yc object does.
        ll = Path(f"{out / 'Pch.h.obj'}.ucc.ll").read_text(encoding="utf-8")
        self.assertIn("define weak_odr dso_local dllexport", ll)
        self.assertNotIn("corners", ll)

        (out / "late.h").write_text("#define LATE 3\n", encoding="utf-8")
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("compiled by our frontend", r.stderr)
        self.assertIn("parse from the image", r.stderr)
        log = [line.split("\t") for line in self.log.read_text(encoding="utf-8").splitlines()]
        self.assertEqual([(line[0], line[2]) for line in log], [("ours", f"..{os.sep}out{os.sep}Pch.cpp"), ("ours", "use.cpp")])
        # The same module as when it reads the header itself.
        from_image = Path(f"{out / 'use.cpp.obj'}.ucc.ll").read_bytes()
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=dict(env, UCC_NO_PCH_IMAGE="1"))
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertNotIn("from the image", r.stderr)
        self.assertEqual(Path(f"{out / 'use.cpp.obj'}.ucc.ll").read_bytes(), from_image)
        # An image that is not the one the .pch names is not read: the header may have changed
        # since it was made, with the same options.
        text = (out / "Pch.h.pch").read_bytes()
        stamp = text.split(b"\n")[2][6:]
        (out / "Pch.h.pch").write_bytes(text.replace(stamp, f"{int(stamp, 16) ^ 1:016x}".encode()))
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("is not an image for this compile", r.stderr)
        self.assertEqual(Path(f"{out / 'use.cpp.obj'}.ucc.ll").read_bytes(), from_image)
        (out / "Pch.h.pch").write_bytes(text)
        # A compile with other predefines reads the header itself.
        (src / "other.rsp").write_text(f'"use.cpp"\n{common}/DOTHER=1\n/I "{out}"\n/FI"{out / "Pch.h"}"\n/Fo"{out / "other.cpp.obj"}"\n', encoding="utf-8")
        r = subprocess.run([shim, "@other.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("compiled by our frontend", r.stderr)
        self.assertNotIn("from the image", r.stderr)

        # An image another build of ucc made (its program differs: the package was upgraded and
        # UBT kept the PCH) is made again by the first compile that finds it, which then uses it.
        image = out / "Pch.h.pch.img"
        made = image.read_bytes()

        def from_another_build():
            data = bytearray(image.read_bytes())
            data[8:16] = bytes(b ^ 0xFF for b in data[8:16])  # PchHeader::program
            image.write_bytes(bytes(data))

        from_another_build()
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("was made by another build of ucc; made it again for this one", r.stderr)
        self.assertIn("parse from the image", r.stderr)
        self.assertEqual(Path(f"{out / 'use.cpp.obj'}.ucc.ll").read_bytes(), from_image)
        self.assertEqual(image.read_bytes()[:16], made[:16])
        self.assertEqual(list(out.glob("*.tmp")), [])
        # ucc-build asks the shim the same for each PCH of a build: 1 current, 2 made again.
        r = subprocess.run([shim, "--ucc-pch-image", str(out / "Pch.h.pch")], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 1, r.stderr)
        from_another_build()
        r = subprocess.run([shim, "--ucc-pch-image", str(out / "Pch.h.pch")], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 2, r.stderr)
        self.assertEqual(image.read_bytes()[:16], made[:16])
        # A .pch from before the arguments were listed: UBT's response file beside it
        # (X.h.pch, X.h.obj.rsp) is the compile that wrote it.
        listed = (out / "Pch.h.pch").read_bytes()
        (out / "Pch.h.pch").write_bytes(b"".join(line + b"\n" for line in listed.split(b"\n")[:3]))
        (out / "Pch.h.obj.rsp").write_bytes((src / "pch.rsp").read_bytes())
        from_another_build()
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("made it again for this one", r.stderr)
        self.assertIn("parse from the image", r.stderr)
        # Without either it cannot be made again: it is deleted, said once, and the header read.
        (out / "Pch.h.obj.rsp").unlink()
        from_another_build()
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("it could not be made again", r.stderr)
        self.assertNotIn("from the image", r.stderr)
        self.assertFalse(image.exists())
        self.assertEqual(Path(f"{out / 'use.cpp.obj'}.ucc.ll").read_bytes(), from_image)
        r = subprocess.run([shim, "--ucc-pch-image", str(out / "Pch.h.pch")], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        (out / "Pch.h.pch").write_bytes(listed)
        image.write_bytes(made)
        # ucc-build checks the image of each PCH its compiles use, which UBT kept, before it
        # starts them, and says in its summary what it made again.
        from_another_build()
        lines = (src / "use.rsp").read_text(encoding="utf-8").splitlines()
        (self.root / "pch-actions.json").write_text(json.dumps({"Actions": [
            {"Id": 1, "Type": "Compile", "CommandPath": shim, "CommandArguments": f'@"{src / "use.rsp"}"', "ResponseFileContents": lines,
             "WorkingDirectory": str(src), "ProducedItems": [str(out / "use.cpp.obj")]}]}), encoding="utf-8")
        r = subprocess.run([os.environ["UCC_TEST_BUILD"], "run", str(self.root / "pch-actions.json")], cwd=src, capture_output=True, text=True,
                           env=dict(env, UCC_VERBOSE="0"))
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
        self.assertEqual(r.stdout.count("precompiled header images: 1 made by another build of ucc and made again"), 2, r.stdout)
        self.assertEqual(image.read_bytes()[:16], made[:16])
        r = subprocess.run([os.environ["UCC_TEST_BUILD"], "run", str(self.root / "pch-actions.json")], cwd=src, capture_output=True, text=True,
                           env=dict(env, UCC_VERBOSE="0"))
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
        self.assertNotIn("precompiled header images", r.stdout)

        # clang-cl itself takes Pch.h.pch for /FI Pch.h, and cannot read it...
        clang_cl = (self.root / "toolchain" / "bin" / "ucc.cfg").read_text(encoding="utf-8").split("\n")[0].split(" = ", 1)[1]
        r = subprocess.run([clang_cl, "@use.rsp"], cwd=src, capture_output=True, text=True)
        self.assertNotEqual(r.returncode, 0)
        # ...so when it compiles that file for us, the shim has it read the header instead.
        (out / "use.cpp.obj").unlink(missing_ok=True)
        r = subprocess.run([shim, "@use.rsp"], cwd=src, capture_output=True, text=True, env=dict(env, UCC_FRONTEND="0"))
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertNotIn("compiled by our frontend", r.stderr)
        self.assertIn("a forced include has a .pch of ours", r.stderr)
        self.assertTrue((out / "use.cpp.obj").exists())
        self.assertEqual(list((self.root / "toolchain" / "bin" / "ucc-cache").glob("clang_*.rsp")), [])

    def test_split_compile_and_share_step(self):
        """A compile split in two (--ucc-stage=ir, then --ucc-stage=llvm) with the share step
        between them (cc_share.h): an inline function three modules define is kept in two (its
        owners, weak_odr) and only available for inlining in the third; a module whose first half
        fell back to clang-cl takes no part, and its second half leaves clang-cl's object."""
        src = self.root / "src"
        shim = str(self.root / "toolchain" / "bin" / f"clang-cl{EXE}")
        out = self.root / "out"
        out.mkdir(exist_ok=True)
        body = "".join(f"    x = x * {k + 3} + (x >> {k % 7 + 1});\n" for k in range(16))
        (src / "inline.h").write_text(f"#pragma once\ninline int mix(int x) {{\n{body}    return x;\n}}\n", encoding="utf-8")
        names = ["m1", "m2", "m3", "m4"]
        for i, name in enumerate(names):
            text = f'#include "inline.h"\nint use{i}(int v) {{ return mix(v) + mix(v + {i}); }}\n'
            if name == "m1":
                # A module past the 1 MiB that reads of response files stop at: the share step's
                # files are read whole, however large (an editor module's passes 1 GiB).
                text += "int table[200000] = {" + ",".join(str(k + 1) for k in range(200000)) + "};\n"
            if name == "m4":
                text += "int broken( { }\n"  # our frontend gives up; clang-cl reports the error too
            (src / f"{name}.cpp").write_text(text, encoding="utf-8")
            (src / f"{name}.rsp").write_text(f'"{name}.cpp"\n/MD\n/O2\n/c\n/Fo"{out / (name + ".obj")}"\n', encoding="utf-8")
        env = dict(os.environ, UCC_DISABLE="1", UCC_VERBOSE="1", UCC_KEEP_IR="1")
        for name in names[:3]:
            r = subprocess.run([shim, "--ucc-stage=ir", f"@{name}.rsp"], cwd=src, capture_output=True, text=True, env=env)
            self.assertEqual(r.returncode, 0, r.stderr)
            self.assertIn("to its module", r.stderr)
            self.assertFalse((out / f"{name}.obj").exists())
            self.assertTrue((out / f"{name}.obj.ucc.share").exists())
        self.assertGreater((out / "m1.obj.ucc.ll").stat().st_size, 1 << 20)
        # An earlier build's module beside m4's object must not be compiled over clang-cl's.
        (out / "m4.obj.ucc.ll").write_text("stale\n", encoding="utf-8")
        r = subprocess.run([shim, "--ucc-stage=ir", "@m4.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertNotEqual(r.returncode, 0)  # clang-cl's verdict on the broken file
        self.assertFalse((out / "m4.obj.ucc.ll").exists())
        objects = [str(out / f"{name}.obj") for name in names]
        (src / "share.rsp").write_text("\n".join(f'"{o}"' for o in objects) + "\n", encoding="utf-8")
        r = subprocess.run([shim, "--ucc-share", "@share.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("share step over 3 modules (1 left out): 1 functions shared, 2 copies owned, 1 made available_externally", r.stderr)
        linkage = {}
        for name in names[:3]:
            r = subprocess.run([shim, "--ucc-stage=llvm", f"@{name}.rsp"], cwd=src, capture_output=True, text=True, env=env)
            self.assertEqual(r.returncode, 0, r.stderr)
            self.assertNotIn("not applied", r.stderr)
            self.assertTrue((out / f"{name}.obj").exists())
            ll = (out / f"{name}.obj.ucc.ll").read_text(encoding="utf-8")
            line = next(x for x in ll.split("\n") if x.startswith("define") and "mix" in x)
            linkage[name] = line.split()[1]
            if linkage[name] == "available_externally":
                self.assertNotIn(" comdat", line)
        self.assertEqual(sorted(linkage.values()), ["available_externally", "weak_odr", "weak_odr"])
        # Decisions are applied once: the second half run again compiles the module as it is.
        r = subprocess.run([shim, "--ucc-stage=llvm", "@m1.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        r = subprocess.run([shim, "--ucc-stage=llvm", "@m4.rsp"], cwd=src, capture_output=True, text=True, env=env)
        self.assertNotEqual(r.returncode, 0)  # no module and no object: clang-cl again, which fails

    def test_ucc_build_shares_a_links_inline_functions(self):
        """ucc-build --share-inline splits the compiles of a link that go to our shim (ucc.cfg
        beside it) into their halves with the share step between, and the link waits for the
        objects."""
        src = self.root / "src"
        shim = str(self.root / "toolchain" / "bin" / f"clang-cl{EXE}")
        out = self.root / "out"
        out.mkdir(exist_ok=True)
        body = "".join(f"    x = x * {k + 3} + (x >> {k % 7 + 1});\n" for k in range(16))
        (src / "inline.h").write_text(f"#pragma once\ninline int mix(int x) {{\n{body}    return x;\n}}\n", encoding="utf-8")
        names = ["m1", "m2", "m3"]
        actions = []
        for i, name in enumerate(names):
            (src / f"{name}.cpp").write_text(f'#include "inline.h"\nint use{i}(int v) {{ return mix(v) + mix(v + {i}); }}\n', encoding="utf-8")
            (src / f"{name}.rsp").write_text(f'"{name}.cpp"\n/MD\n/O2\n/c\n/Fo"{out / (name + ".obj")}"\n', encoding="utf-8")
            actions.append({"Id": i + 1, "Type": "Compile", "CommandPath": shim, "CommandArguments": f'@"{src / (name + ".rsp")}"',
                            "WorkingDirectory": str(src), "ProducedItems": [str(out / f"{name}.obj")]})
        # The "link": checks that every object is there and that the modules were shared.
        check = self.root / "link_check.py"
        check.write_text(
            "import sys, pathlib\n"
            "out = pathlib.Path(sys.argv[1])\n"
            "kinds = []\n"
            "for n in sys.argv[2:]:\n"
            "    assert (out / (n + '.obj')).exists(), n\n"
            "    ll = (out / (n + '.obj.ucc.ll')).read_text()\n"
            "    kinds.append(next(l for l in ll.split('\\n') if l.startswith('define') and 'mix' in l).split()[1])\n"
            "assert sorted(kinds) == ['available_externally', 'weak_odr', 'weak_odr'], kinds\n"
            "(out / 'linked').write_text('ok')\n", encoding="utf-8")
        actions.append({"Id": 4, "Type": "Link", "CommandPath": sys.executable, "CommandArguments": f'"{check}" "{out}" m1 m2 m3',
                        "WorkingDirectory": str(src), "PrerequisiteActions": [1, 2, 3, 5], "ProducedItems": [str(out / "linked.dll")]})
        # As UBT plans a DLL on Windows: its import library is made from the same objects first.
        lib_check = self.root / "lib_check.py"
        lib_check.write_text("import sys, pathlib\nout = pathlib.Path(sys.argv[1])\n"
                             "assert all((out / (n + '.obj')).exists() for n in sys.argv[2:])\n(out / 'linked.lib').write_text('lib')\n",
                             encoding="utf-8")
        actions.append({"Id": 5, "Type": "Link", "CommandPath": sys.executable, "CommandArguments": f'"{lib_check}" "{out}" m1 m2 m3',
                        "WorkingDirectory": str(src), "PrerequisiteActions": [1, 2, 3],
                        "ProducedItems": [str(out / "linked.lib"), str(out / "linked.exp")]})
        (self.root / "share-actions.json").write_text(json.dumps({"Actions": actions}), encoding="utf-8")
        env = dict(os.environ, UCC_DISABLE="1", UCC_KEEP_IR="1")
        r = subprocess.run([os.environ["UCC_TEST_BUILD"], "run", "--share-inline", "--jobs", "2", str(self.root / "share-actions.json")],
                           cwd=src, capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
        self.assertIn("share-inline: 1 links", r.stdout)
        self.assertTrue((out / "linked").exists(), r.stdout + r.stderr)
        self.assertTrue((out / "linked.dll.ucc-share.rsp").exists())

    def test_instruction_sets_reach_llvm(self):
        """UBT's -mwaitpkg reaches the LLVM step: without it LLVM cannot select the tpause that
        WindowsPlatformMisc.cpp's _tpause inlines (clang's header marks it target("waitpkg"))."""
        src = self.root / "src"
        shim = str(self.root / "toolchain" / "bin" / f"clang-cl{EXE}")
        out = self.root / "out"
        out.mkdir(exist_ok=True)
        (src / "wait.cpp").write_text(
            'static inline __attribute__((__always_inline__, __target__("waitpkg"))) unsigned char tp(unsigned c, unsigned long long t)\n'
            "{ return __builtin_ia32_tpause(c, (unsigned)(t >> 32), (unsigned)t); }\n"
            "int spin(unsigned long long t) { return tp(0, t + 1024); }\n", encoding="utf-8")
        (src / "wait.rsp").write_text(f'"wait.cpp"\n-msse4.2\n-mwaitpkg\n/c\n/Fo"{out / "wait.cpp.obj"}"\n', encoding="utf-8")
        r = subprocess.run([shim, "@wait.rsp"], cwd=src, capture_output=True, text=True, env=dict(os.environ, UCC_DISABLE="1", UCC_VERBOSE="1"))
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("compiled by our frontend", r.stderr)

    def test_self_contained_toolchain(self):
        """The package's Compiler=Ucc toolchain (docs/packaging.md): ucc.cfg names LLVM by paths
        relative to the shim and its cache by an environment variable, and one LLVM binary named
        clang-cl serves as the real compiler and, with --driver-mode=gcc, as the backend."""
        clang_cl, _ = LLVM
        toolchain = self.root / "moved" / "toolchain"
        (toolchain / "bin").mkdir(parents=True)
        (toolchain / "llvm" / "bin").mkdir(parents=True)
        real = toolchain / "llvm" / "bin" / f"clang-cl{EXE}"
        if WINDOWS:
            shutil.copy2(clang_cl, real)
        else:
            os.symlink(clang_cl, real)
        shim = toolchain / "bin" / f"clang-cl{EXE}"
        shutil.copy2(os.environ["UCC_TEST_SHIM"], shim)
        sep = "\\" if WINDOWS else "/"
        (toolchain / "bin" / "ucc.cfg").write_text(
            f"real_compiler = ..{sep}llvm{sep}bin{sep}clang-cl{EXE}\nclang = ..{sep}llvm{sep}bin{sep}clang-cl{EXE}\nfrontend = 1\n"
            f"cache_dir = %UCC_TEST_HOME%{sep}cache\nfrontend_log = %UCC_TEST_HOME%{sep}frontend.log\n", encoding="utf-8")
        home = self.root / "home"
        obj = self.root / "out" / "a.cpp.obj"
        obj.parent.mkdir(exist_ok=True)
        env = dict(os.environ, UCC_DISABLE="1", UCC_TEST_HOME=str(home))
        r = subprocess.run([str(shim), "@a.cpp.rsp"], cwd=self.root / "src", capture_output=True, text=True, env=env)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertTrue(obj.exists())
        self.assertEqual((home / "frontend.log").read_text(encoding="utf-8").split("\t")[0], "ours")
        self.assertEqual(len(list((home / "cache").glob("predefines_*.h"))), 1)
        self.assertFalse((toolchain / "bin" / "ucc-cache").exists())


if __name__ == "__main__":
    unittest.main()
