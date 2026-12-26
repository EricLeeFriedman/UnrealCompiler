#!/usr/bin/env python3
"""The frontend's precompiled headers, end to end (src/parse/pch.h): ucc-frontend precompiles
prefix.h, then compiles main.cpp from it, and the module must be the one it makes without it.
With --pch-obj, the prefix's exported function is defined in the precompiled prefix's own module
and only declared in main.cpp's. A shared image (--prefix-includes 1: only the first forced
include, as a UBT shared PCH) made by one module's job serves another module's, with its own
definitions and include directories, and the same module as without it.
With --check-sources (what ucc.exe checks after the module is made), mistakes.cxx has the same errors and warnings from
the image as without it, though the prefix's own declarations are not checked again, and what is no mistake has none.
With --pch-types (the frontend route, when the PCH's object describes its types), with the image
or without, the prefix's classes are only declared for the debugger, and the code is as without it.

    python pch_test.py <ucc-frontend> <scratch folder>
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

SOURCE = Path(__file__).resolve().parent


def fail(message):
    sys.exit(message)


def main(frontend, work):
    work = Path(work)
    shutil.rmtree(work, ignore_errors=True)
    work.mkdir(parents=True)
    src = SOURCE.as_posix()
    head = "cwd %s\n" % src
    pre = "predefines %s/predefines.h\n" % src
    (work / "t.job").write_text(head + "main main.cpp\n" + pre + "pack 8\nFI %s/prefix.h\n" % src)
    (work / "a.job").write_text(head + "main main.cpp\n" + pre + "pack 8\nFI %s/prefix.h\nFI shared/definitions_a.h\n" % src)
    (work / "b.job").write_text(head + "main shared/main_b.cpp\n" + pre +
                                "pack 8\nI shared/inc_b\nFI %s/prefix.h\nFI shared/definitions_b.h\n" % src)
    (work / "c.job").write_text(head + "main shared/main_b.cpp\n" + pre +
                                "pack 4\nI shared/inc_b\nFI %s/prefix.h\nFI shared/definitions_b.h\n" % src)
    w = work.as_posix()
    (work / "a.txt").write_text("%s/a.job\t%s/a\n" % (w, w))
    for name in ("b_plain", "b_pch"):
        (work / (name + ".txt")).write_text("%s/b.job\t%s/%s\n" % (w, w, name))
    (work / "m.job").write_text(head + "main mistakes.cxx\n" + pre + "pack 8\nFI %s/prefix.h\n" % src)
    (work / "m.txt").write_text("%s/m.job\t%s/m\n" % (w, w))
    (work / "c.txt").write_text("%s/c.job\t%s/c\n" % (w, w))
    for name in ("plain", "pch", "obj", "types", "pch_types"):
        (work / (name + ".txt")).write_text("%s/t.job\t%s/%s\n" % (w, w, name))

    def call(*args):
        p = subprocess.run([frontend, *args], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, errors="replace")
        return p.returncode, p.stdout, p.stderr

    def run(*args):
        code, out, err = call(*args)
        if code != 0 or "not for this job" in out:
            fail("ucc-frontend %s failed (%d):\n%s%s" % (" ".join(args), code, out, err))

    def read(name):
        return (work / name).read_text()

    def has(text, pattern):
        return re.search(pattern, text) is not None

    run("--jobs", w + "/plain.txt", "--ir")

    # --pch-types: Exported is declared, Box<int> (an instance) and Forward (the main file's) are
    # described, and the code is the same: Exported::get is still defined here.
    run("--jobs", w + "/types.txt", "--ir", "--pch-types")
    plain, types = read("plain.ll"), read("types.ll")
    if not has(types, r'DICompositeType[^\n]*name: "Exported"[^\n]*DIFlagFwdDecl, identifier: "\.\?AUExported@@"'):
        fail("%s/types.ll should only declare Exported" % w)
    if not has(types, r'DICompositeType[^\n]*name: "Forward"[^\n]*elements:') or \
       not has(types, r'DICompositeType[^\n]*name: "Box<int>"[^\n]*elements:'):
        fail("%s/types.ll does not describe Forward and Box<int>" % w)
    if not has(plain, r'DICompositeType[^\n]*name: "Exported"[^\n]*elements:'):
        fail("%s/plain.ll does not describe Exported" % w)

    def code_only(text):
        text = re.sub(r"(, )?!dbg ![0-9]+", "", text)
        return re.sub(r"\n![^\n]*", "", text)
    if code_only(plain) != code_only(types):
        fail("--pch-types changed the code, not only the debug descriptions: compare %s/plain.ll and %s/types.ll" % (w, w))

    # (Where a sanitizer keeps its own memory at the image's addresses there is no image.)
    code, out, err = call("--jobs", w + "/plain.txt", "--ir", "--pch-obj", "--pch-out", w + "/t.pch")
    if "cannot place the arenas" in err:
        print("SKIPPED: " + err)
        return
    if code != 0:
        fail("ucc-frontend --pch-out failed (%d):\n%s%s" % (code, out, err))
    run("--jobs", w + "/pch.txt", "--ir", "--pch", w + "/t.pch")
    run("--jobs", w + "/obj.txt", "--ir", "--pch-obj", "--pch", w + "/t.pch")
    if read("plain.ll") != read("pch.ll"):
        fail("the module made from the precompiled prefix differs: compare %s/plain.ll and %s/pch.ll" % (w, w))

    # The checks: mistakes.cxx's are found, with the image and without.
    def mistakes(*args):
        code, out, err = call("--jobs", w + "/m.txt", "--ir", "--check-sources", "-Wshadow", "-Wunused-variable", *args)
        return re.findall(r"^  (?:error|warning) .*mistakes\.cxx\((\d+)\).*", out, re.M), out + err
    without, with_image = mistakes(), mistakes("--pch", w + "/t.pch")
    if sorted(set(without[0]), key=int) != ["3", "4", "5", "8", "10", "11", "12", "16"]:
        fail("mistakes.cxx: not all the mistakes were found:\n" + without[1])
    if without[0] != with_image[0]:
        fail("mistakes.cxx has other mistakes from the image. Without:\n%s\nWith it:\n%s" % (without[1], with_image[1]))

    (work / "h.job").write_text(head + "main headers.cxx\n" + pre + "pack 8\n")
    (work / "h.txt").write_text("%s/h.job\t%s/h\n" % (w, w))
    code, out, err = call("--jobs", w + "/h.txt", "--ir", "--check-sources", "-Wshadow", "-Wunused-variable", "-Wunused-parameter", "-Wunused-but-set-variable")
    if not has(out, r"headers\.cxx\(4\)") or not has(out, r"included\.cpp\(2\)") or has(out, r"headers\.h\("):
        fail("--check-sources should warn of headers.cxx line 4 and included.cpp line 2, and of nothing in headers.h:\n" + out + err)
    if re.findall(r"asserts\.h\((\d+)\)", out) != ["3", "4", "12"]:
        fail("--check-sources should find the static_asserts of asserts.h lines 3, 4 and 12 false, once each:\n" + out + err)

    # --pch-types with the image: the module goes over only the prefix's declarations the image
    # lists, debug information or not. The code is the same, and what main.cpp uses is described.
    run("--jobs", w + "/pch_types.txt", "--ir", "--pch-types", "--pch", w + "/t.pch")
    pch_types = read("pch_types.ll")
    if code_only(pch_types) != code_only(types):
        fail("--pch-types with the image changed the code: compare %s/types.ll and %s/pch_types.ll" % (w, w))
    if not has(pch_types, r'DICompositeType[^\n]*name: "Exported"[^\n]*DIFlagFwdDecl') or \
       not has(pch_types, r'DICompositeType[^\n]*name: "Forward"[^\n]*elements:') or \
       not has(pch_types, r'DICompositeType[^\n]*name: "Box<int>"[^\n]*elements:'):
        fail("%s/pch_types.ll should declare Exported and describe Forward and Box<int>" % w)

    # What main.cpp's own declarations make of the prefix's, which the image lists only as they were
    # without them.
    for name in (r"\?\?_FClosure@@QEAAXXZ", r"\?inline_then_extern@@YAHH@Z", r"\?prefix_count@@3HA", r"\?take@\?\$Box@J@@QEBAJXZ"):
        if not has(read("pch.ll"), r'(?m)^(define [^\n]*@"%s"|@"%s" = )' % (name, name)):
            fail("%s/pch.ll does not define %s" % (w, name.replace("\\", "")))
    if has(read("pch.ll"), r"\?inline_unused@@"):
        fail("%s/pch.ll should not have inline_unused" % w)

    # Exported::get, defined once: in the prefix's module, not in main.cpp's.
    get = r'@"\?get@Exported@@QEBAHXZ"'
    obj, module = read("t.pch.ll"), read("obj.ll")
    if not has(obj, r"define weak_odr dso_local dllexport [^\n]*" + get):
        fail("%s/t.pch.ll does not define Exported::get" % w)
    if has(module, r"define [^\n]*" + get) or not has(module, r"declare [^\n]*" + get):
        fail("%s/obj.ll should declare Exported::get, not define it" % w)
    if not has(module, r"define [^\n]*use@@"):
        fail("%s/obj.ll does not define use()" % w)
    # Exported, described for the debugger once: in the prefix's module; declared in main.cpp's.
    # Forward, which only main.cpp defines, is described in main.cpp's.
    if not has(obj, r'DICompositeType[^\n]*name: "Exported"[^\n]*elements:'):
        fail("%s/t.pch.ll does not describe Exported" % w)
    if not has(module, r'DICompositeType[^\n]*name: "Exported"[^\n]*DIFlagFwdDecl, identifier: "\.\?AUExported@@"'):
        fail("%s/obj.ll should only declare Exported" % w)
    if not has(module, r'DICompositeType[^\n]*name: "Forward"[^\n]*elements:'):
        fail("%s/obj.ll does not describe Forward" % w)
    # An unmade instance named by a class of the prefix is described there; the instances only such
    # an instance names are declared, or Chain<Chain<...>> would go on without end.
    if not has(obj, r'DICompositeType[^\n]*name: "Chain<int>"[^\n]*elements:'):
        fail("%s/t.pch.ll does not describe Chain<int>" % w)
    if not has(obj, r'DICompositeType[^\n]*name: "Chain<Chain<int> >"[^\n]*DIFlagFwdDecl'):
        fail("%s/t.pch.ll should only declare Chain<Chain<int>>" % w)

    # The shared image: made by a's job, read by b's; refused (and the headers read) for c's, whose
    # packing differs.
    run("--jobs", w + "/a.txt", "--pch-out", w + "/shared.pch", "--prefix-includes", "1")
    run("--jobs", w + "/b_plain.txt", "--ir")
    run("--jobs", w + "/b_pch.txt", "--ir", "--pch", w + "/shared.pch")
    plain, pch = read("b_plain.ll"), read("b_pch.ll")
    if plain != pch:
        fail("the module made from the shared image differs: compare %s/b_plain.ll and %s/b_pch.ll" % (w, w))
    if "ret i32 7" not in pch or "use_b" not in pch:
        fail("%s/b_pch.ll does not have module_value() and use_b()" % w)
    code, out, err = call("--jobs", w + "/c.txt", "--ir", "--pch", w + "/shared.pch")
    if code != 0 or "not for this job" not in out:
        fail("the shared image should be refused for c's job (%d):\n%s%s" % (code, out, err))
    print("precompiled prefix: same module; Exported::get and Exported's description in the prefix's object")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
