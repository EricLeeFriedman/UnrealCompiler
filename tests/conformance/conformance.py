#!/usr/bin/env python3
r"""Runs public compiler test suites against our frontend (docs/conformance.md).

    python3 tests/conformance/conformance.py fetch --cache <dir>
    python3 tests/conformance/conformance.py run <suite> --cache <dir> --ucc-frontend <exe> --out <results.json>
    python3 tests/conformance/conformance.py check <results.json> [--update]

Suites:
  torture        GCC's C torture tests (gcc.c-torture/execute, as llvm-test-suite carries them).
                 Each program is compiled by `ucc-frontend --ir`, linked and run; exit status 0
                 passes. clang compiles the same program the same way as the reference: a test
                 whose reference fails (a GCC extension clang rejects, say) is not counted.
  clang-verify   clang's -verify tests (clang/test: Lexer, Preprocessor, Parser, Sema, SemaCXX,
                 SemaTemplate, CXX, C, AST, Misc, FixIt, Layout), in C and C++. Each
                 `%clang_cc1 ... -verify` RUN line is one ucc job. Today's check: every line that
                 expects an error or a warning gets one of that kind from us, and no other line
                 does; a test that says expected-no-diagnostics gets none. Notes and wording are
                 not compared yet.
  clang-accept   Of those, the tests that expect no diagnostics, compiled by `ucc-frontend --ir`
                 for each such RUN line: no error, and every function generated. Valid code is
                 accepted and compiled, not only not rejected.
  singlesource   llvm-test-suite's other single-file C programs (SingleSource: UnitTests,
                 Regression/C, Benchmarks), each compiled by `ucc-frontend --ir`, linked and run:
                 it passes when its output and exit status are the reference program's. Programs
                 for other targets (other CPUs' vector extensions, Objective-C) are not run, and
                 a program whose reference fails (a header the small C library lacks) is not
                 counted.
  singlesource-cxx  Its C++ programs, on Windows only, against the machine's Visual Studio headers
                 and libraries (run it in a developer prompt): clang-cl compiles the reference, and
                 ucc.exe (--ucc, the shim with our frontend on) compiles ours with the same command
                 line. A program our frontend did not compile itself is a "fallback".

  backend-torture, backend-singlesource, backend-cases
                 The backend's suites (docs/backend-testing.md): the same C programs, and the
                 modules recorded in tests/ir/cases, each compiled to a Windows object by a
                 reference backend (--reference, LLVM at -O2) and by a candidate (--candidate), both
                 run by ucc-objrun (--objrun) and compared: exit status and output. The module is
                 clang's (--ir clang) or our frontend's (--ir ucc), so a backend's fault is not
                 taken for the frontend's. Linux x86-64.

The suites are not copied into this repository: `fetch` clones them at the commits pinned below.
The programs are compiled for x86_64-pc-windows-msvc, as everything we compile is, with the small
C library headers in sysroot/include, and off Windows the module is retargeted to the host to run
(as tools/ir/gen_ir_cases.py does).

`check` compares a run with baseline/<suite>.txt, the tests that passed when it was last updated:
it fails if any of those no longer passes, and lists the ones that pass now and did not. With
--update it rewrites the baseline (do that in the change that makes them pass).
"""
import argparse
import collections
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
SYSROOT = os.path.join(HERE, "sysroot")
sys.path.insert(0, os.path.join(REPO, "tools", "ir"))
import gen_ir_cases  # noqa: E402  (retargeting and the host runtime)
sys.path.insert(0, os.path.join(REPO, "tools", "backend"))
import backends  # noqa: E402  (a module to an object, objects to a result)
import split_module  # noqa: E402  (a module as two that link in its place)

PINS = {
    "llvm-project": ("https://github.com/llvm/llvm-project.git", "llvmorg-20.1.8", ["clang/test"]),
    "llvm-test-suite": ("https://github.com/llvm/llvm-test-suite.git", "60bd4450dcab9491c2ba2c36e69e66c992e16a33",
                        ["SingleSource/Regression", "SingleSource/UnitTests", "SingleSource/Benchmarks"]),
}
TORTURE = "llvm-test-suite/SingleSource/Regression/C/gcc-c-torture/execute"
SINGLE_SOURCE = "llvm-test-suite/SingleSource"
SINGLE_SOURCE_DIRS = ("UnitTests", "Regression/C", "Benchmarks")
SINGLE_SOURCE_CXX_DIRS = ("UnitTests", "Regression/C++", "Benchmarks")
# Folders of programs for other targets and languages, and programs that print a long double with
# the host's "%Lf": on Windows a long double is a double, so what is printed is no number.
SINGLE_SOURCE_SKIP = re.compile(r"gcc-c-torture|/(AArch64|Mips|ObjC|ObjC\+\+|LASX|LSX|Altivec|NEON|HVX|SVE|RISCV|PowerPC)/|/2008-01-07-LongDouble\.c$")
CLANG_TEST = "llvm-project/clang/test"
VERIFY_DIRS = ("Lexer", "Preprocessor", "Parser", "Sema", "SemaCXX", "SemaTemplate", "CXX", "C", "AST", "Misc", "FixIt", "Layout")
# Flags llvm-test-suite compiles the torture tests with: they are old C.
TORTURE_FLAGS = ["-w", "-Wno-implicit-int", "-Wno-int-conversion", "-Wno-implicit-function-declaration",
                 "-Wno-error=incompatible-pointer-types", "-Wno-return-type"]


def host_clang_major(clang="clang"):
    try:
        out = subprocess.run([clang, "--version"], capture_output=True, encoding="utf-8").stdout
    except OSError:
        return 0
    m = re.search(r"clang version (\d+)", out)
    return int(m.group(1)) if m else 0


HOST_CLANG_MAJOR = host_clang_major()


def sh(command, cwd, timeout=60, env=None):
    try:
        r = subprocess.run(command, cwd=cwd, capture_output=True, stdin=subprocess.DEVNULL, encoding="utf-8", errors="replace", timeout=timeout,
                           env=None if env is None else {**os.environ, **env})
        return r.returncode, r.stdout + r.stderr
    except subprocess.TimeoutExpired:
        return None, "timed out"


def fetch(args):
    os.makedirs(args.cache, exist_ok=True)
    for name, (url, ref, paths) in PINS.items():
        folder = os.path.join(args.cache, name)
        if not os.path.isdir(os.path.join(folder, ".git")):
            subprocess.check_call(["git", "init", "-q", folder])
            subprocess.check_call(["git", "-C", folder, "remote", "add", "origin", url])
        subprocess.check_call(["git", "-C", folder, "sparse-checkout", "set", *paths])
        subprocess.check_call(["git", "-C", folder, "fetch", "-q", "--depth", "1", "--filter=blob:none", "origin", ref])
        subprocess.check_call(["git", "-C", folder, "checkout", "-q", "FETCH_HEAD"])
        print(f"{name} at {ref}")


# The MSVC STL's own tests (microsoft/STL's tests/std), at the commit whose _MSVC_STL_UPDATE is the
# one in the machine's own <yvals_core.h>: the tests that go with the headers they run against.
STL_URL = "https://github.com/microsoft/STL.git"
STL_SINCE = "2025-01-01"


def stl_update_here():
    """The _MSVC_STL_UPDATE of the <yvals_core.h> on INCLUDE, or None."""
    for folder in os.environ.get("INCLUDE", "").split(os.pathsep):
        path = os.path.join(folder, "yvals_core.h")
        if folder and os.path.exists(path):
            m = re.search(r"#define\s+_MSVC_STL_UPDATE\s+(\d+)L", open(path, encoding="utf-8", errors="replace").read())
            if m:
                return m.group(1)
    return None


def fetch_stl(args):
    update = stl_update_here()
    if update is None:
        sys.exit("conformance.py: fetch-stl needs a developer prompt (INCLUDE with <yvals_core.h>)")
    folder = os.path.join(args.cache, "msvc-stl")
    if not os.path.isdir(os.path.join(folder, ".git")):
        subprocess.check_call(["git", "init", "-q", folder])
        subprocess.check_call(["git", "-C", folder, "remote", "add", "origin", STL_URL])
    subprocess.check_call(["git", "-C", folder, "sparse-checkout", "set", "tests/std", "tests/universal_prefix.lst"])
    subprocess.check_call(["git", "-C", folder, "fetch", "-q", f"--shallow-since={STL_SINCE}", "--filter=blob:none", "origin", "main"])
    # (The newest commit whose <yvals_core.h> says this update: the one before the next bump.)
    log = subprocess.run(["git", "-C", folder, "log", "--format=%H", "-G", r"_MSVC_STL_UPDATE\s+[0-9]+L", "FETCH_HEAD", "--", "stl/inc/yvals_core.h"],
                         capture_output=True, text=True, check=True).stdout.split()
    commit = None
    for newer, bump in zip([None] + log, log):
        shown = subprocess.run(["git", "-C", folder, "show", f"{bump}:stl/inc/yvals_core.h"], capture_output=True, text=True).stdout
        m = re.search(r"#define\s+_MSVC_STL_UPDATE\s+(\d+)L", shown)
        if m and m.group(1) == update:
            commit = f"{newer}^" if newer else "FETCH_HEAD"
            break
    if commit is None:
        sys.exit(f"conformance.py: no microsoft/STL commit since {STL_SINCE} has _MSVC_STL_UPDATE {update}")
    subprocess.check_call(["git", "-C", folder, "checkout", "-q", commit])
    print(f"msvc-stl at {subprocess.run(['git', '-C', folder, 'rev-parse', 'HEAD'], capture_output=True, text=True).stdout.strip()} "
          f"(_MSVC_STL_UPDATE {update})")


def write_job(folder, main, language, predefines_extra="", includes=(), embeds=()):
    predefines = open(os.path.join(SYSROOT, "predefines_cxx.h" if language == "c++" else "predefines_c.h")).read()
    with open(os.path.join(folder, "predefines.h"), "w") as f:
        f.write(predefines + predefines_extra)
    lines = [f"cwd {os.path.dirname(main)}", f"main {main}"] + [f"I {i}" for i in includes] + [f"E {e}" for e in embeds]
    lines += [f"S {os.path.join(SYSROOT, 'include')}", f"predefines {os.path.join(folder, 'predefines.h')}", f"lang {language}"]
    with open(os.path.join(folder, "t.job"), "w") as f:
        f.write("\n".join(lines) + "\n")
    with open(os.path.join(folder, "t.list"), "w") as f:
        f.write(f"{os.path.join(folder, 't.job')}\t{os.path.join(folder, 'ucc')}\n")


def run_frontend(exe, folder, ir):
    """(status, stdout): status None when the frontend crashed or timed out."""
    rc, out = sh([exe, "--jobs", "t.list"] + (["--ir", "--no-debug-info"] if ir else []), folder)
    if rc not in (0, 1) or not re.search(r" errors \d+", out):
        return None, out
    return rc, out


def retarget(source, target):
    text = open(source, encoding="utf-8", errors="replace").read()
    text = re.sub(r'^target datalayout = ".*"$', "", text, flags=re.M)
    text = re.sub(r'^target triple = ".*"$', f'target triple = "{gen_ir_cases.HOST_TRIPLE}"', text, flags=re.M)
    text = text.replace("ptrtoint (ptr @__ImageBase to i64)", "0")
    # (The host's clang may be older than the pinned one, which names va_start's address space.)
    if HOST_CLANG_MAJOR < 19:
        text = re.sub(r"@llvm\.va_(start|end|copy)\.p0\b", r"@llvm.va_\1", text)
    text = re.sub(r"= comdat (largest|exactmatch|samesize)$", "= comdat any", text, flags=re.M)
    text = re.sub(r'%"[^"]*"|(?<![\w.$])c"[^"]*"|([@$])"([^"]*)"',
                  lambda m: m.group(0) if m.group(1) is None else m.group(1) + '"' + gen_ir_cases.host_name(m.group(2)) + '"', text)
    with open(target, "w", encoding="utf-8") as f:
        f.write(text)


def link_and_run(clang, folder, module, exe):
    if os.name == "nt":
        rc, out = sh([clang, "-w", "-O0", module, "-o", exe + ".exe"], folder)
    else:
        retarget(os.path.join(folder, module), os.path.join(folder, exe + ".host.ll"))
        rc, out = sh([clang, "-w", "-no-pie", "-O0", exe + ".host.ll", "-o", exe, "-lm"], folder)
    if rc != 0:
        return "link", out[-1500:]
    # (A busy CI machine runs a few programs at once: the time is generous.)
    rc, out = sh([os.path.join(folder, exe)], folder, 90)
    if rc != 0:
        return "run", f"exit {rc}\n{out[-800:]}"
    return "pass", ""


def compile_and_run(clang, folder, module, exe, level="-O0"):
    """(status, exit status and output): status "pass" when the program ran (whatever it exited with)."""
    if os.name == "nt":
        rc, out = sh([clang, "-w", level, module, "-o", exe + ".exe", "-lm"], folder)
    else:
        retarget(os.path.join(folder, module), os.path.join(folder, exe + ".host.ll"))
        rc, out = sh([clang, "-w", "-no-pie", level, exe + ".host.ll", "-o", exe, "-lm"], folder)
    if rc != 0:
        return "link", out[-1500:]
    # (A busy CI machine runs a few programs at once: the time is generous.)
    rc, out = sh([os.path.join(folder, exe)], folder, 90)
    if rc is None:
        return "run", "timed out"
    return "pass", f"exit {rc}\n{out}"


def run_single_source_test(args, path):
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"),
                   "-I", os.path.dirname(path), "-w", "-O0", "-S", "-emit-llvm", "-fno-builtin", "-o", "ref.ll", "-x", "c", "-std=gnu17", path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        # (The benchmarks run for long unoptimised: both programs are optimised alike.)
        level = "-O2" if "Benchmarks/" in path.replace(os.sep, "/") else "-O0"
        status, expected = compile_and_run(args.clang, folder, "ref.ll", "ref", level)
        if status != "pass":
            return "not-counted", f"clang's program: {status} {expected[-800:]}"
        write_job(folder, path, "c", includes=[os.path.dirname(path)])
        rc, out = run_frontend(args.ucc_frontend, folder, ir=True)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        if errors:
            return "error", "\n".join(errors)[:800]
        counts = re.search(r"functions (\d+) generated (\d+)", out)
        if counts and counts.group(1) != counts.group(2):
            return "not-generated", not_generated_reasons(folder)
        status, got = compile_and_run(args.clang, folder, "ucc.ll", "ucc", level)
        if status != "pass":
            return status, got
        if got != expected:
            first = next((i for i, (a, b) in enumerate(zip(got.splitlines(), expected.splitlines())) if a != b), None)
            where = f"line {first + 1}: got {got.splitlines()[first]!r}, expected {expected.splitlines()[first]!r}" if first is not None else "output lengths differ"
            return "output", where[:800]
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def not_generated_reasons(folder):
    text = open(os.path.join(folder, "ucc.ll"), encoding="utf-8", errors="replace").read()
    return "\n".join(re.findall(r"^; not generated: [^:]*: (.*)$", text, re.M))


def run_torture_test(args, path):
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"),
                   *TORTURE_FLAGS, "-O0", "-S", "-emit-llvm", "-fno-builtin", "-o", "ref.ll", "-x", "c", "-std=gnu17", path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        status, detail = link_and_run(args.clang, folder, "ref.ll", "ref")
        if status != "pass":
            return "not-counted", f"clang's program: {status} {detail}"
        write_job(folder, path, "c")
        rc, out = run_frontend(args.ucc_frontend, folder, ir=True)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        if errors:
            return "error", "\n".join(errors)[:800]
        counts = re.search(r"functions (\d+) generated (\d+)", out)
        if counts and counts.group(1) != counts.group(2):
            return "not-generated", not_generated_reasons(folder)
        status, detail = link_and_run(args.clang, folder, "ucc.ll", "ucc")
        return ("pass", "") if status == "pass" else (status, detail)
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def run_lines(text):
    lines, current = [], ""
    for line in text.splitlines():
        m = re.search(r"RUN:(.*)$", line)
        if not m:
            continue
        part = m.group(1).rstrip()
        if part.endswith("\\"):
            current += part[:-1] + " "
            continue
        lines.append(current + part)
        current = ""
    return lines


DIRECTIVE = re.compile(r"\b([\w-]+?)-(error|warning|note|remark)(-re)?(?:@([+-]?\d+|\*|[\w./-]+:\d+|[\w./-]+:\*))?\s*(\d+\+?|\+)?\s*\{\{")


CHECKED = ("error", "warning")  # notes and wording are not compared yet


def expected_diagnostics(text, prefixes):
    """({(severity, line of the main file): count}, whether some are expected in another file or anywhere)."""
    found, elsewhere = collections.Counter(), False
    for number, line in enumerate(text.splitlines(), 1):
        for m in DIRECTIVE.finditer(line):
            if m.group(1) not in prefixes or m.group(2) not in CHECKED:
                continue
            at, target = m.group(4), number
            if at and at.startswith(("+", "-")):
                target = number + int(at)
            elif at and at.isdigit():
                target = int(at)
            elif at:
                elsewhere = True
                continue
            found[(m.group(2), target)] += 1
    return found, elsewhere


# A test only for a host we do not run on ("REQUIRES: system-zos").
OTHER_HOST = re.compile(r"REQUIRES:.*\bsystem-(?!windows|linux)\w+")

UNSUPPORTED_MODE = re.compile(r"-x\s*(objective|cl|cuda|hip|hlsl)|-fobjc|-cl-std|-fopenmp|-fsycl|-fcuda|-emit-|-ast-|-fmodules|-triple\s+(?!x86_64|i[3-6]86)")


def run_verify_test(args, relative):
    path = os.path.join(args.cache, CLANG_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    runs = [r for r in run_lines(text) if "%clang_cc1" in r and "-verify" in r and "|" not in r and not r.strip().startswith("not ")]
    if not runs:
        return "not-counted", "no %clang_cc1 -verify RUN line"
    if any(UNSUPPORTED_MODE.search(r) for r in runs):
        return "not-counted", "a language, target or mode we do not compile"
    if OTHER_HOST.search(text):
        return "not-counted", "needs a host we do not run on"
    no_diagnostics = "expected-no-diagnostics" in text
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        for run in runs:
            cxx = bool(re.search(r"-x\s*c\+\+|-std=(c|gnu)\+\+", run)) or not path.endswith(".c")
            prefixes = set()
            for value in re.findall(r"-verify(?:=(\S+))?", run):
                prefixes |= set(value.split(",")) if value else {"expected"}
            expected, elsewhere = expected_diagnostics(text, prefixes)
            extra = "".join(f"#define {m.group(1)} {m.group(2) if m.group(2) is not None else 1}\n"
                            for m in re.finditer(r"\s-D\s*([^\s=]+)(?:=(\S*))?", run))
            extra += "".join(f"#undef {m.group(1)}\n" for m in re.finditer(r"\s-U\s*(\S+)", run))
            includes = [os.path.normpath(os.path.join(os.path.dirname(path), i.replace("%S", ".").replace("%p", ".")))
                        for i in re.findall(r"\s-(?:I|isystem|iquote|idirafter)\s*(\S+)", run)] + [os.path.dirname(path)]
            embeds = [os.path.normpath(os.path.join(os.path.dirname(path), e.replace("%S", ".").replace("%p", ".")))
                      for e in re.findall(r"\s--embed-dir=(\S+)", run)]
            write_job(folder, path, "c++" if cxx else "c", extra, includes, embeds)
            rc, out = run_frontend(args.ucc_frontend, folder, ir=False)
            if rc is None:
                return "crash", out[-800:]
            got, other_files = collections.Counter(), 0
            for m in re.finditer(r"^\s*(error|warning) (.*?)\((\d+)\): (.*)$", out, re.M):
                if os.path.realpath(m.group(2)) == os.path.realpath(path):
                    got[(m.group(1), int(m.group(3)))] += 1
                else:
                    other_files += 1
            for severity in CHECKED:
                missing = sorted(line for s, line in set(expected) - set(got) if s == severity)
                if missing:
                    return "missing-" + severity, f"no {severity} on lines {missing[:12]}; we gave {sorted(got)[:12]}"
            if (set(got) - set(expected) or other_files) and not elsewhere:
                return "unexpected-diagnostic", "\n".join(l.strip() for l in out.splitlines() if l.strip().startswith(("error ", "warning ")))[:800]
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def run_accept_test(args, relative):
    path = os.path.join(args.cache, CLANG_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    if "expected-no-diagnostics" not in text:
        return "not-counted", "expects diagnostics"
    runs = [r for r in run_lines(text) if "%clang_cc1" in r and "-verify" in r and "|" not in r and not r.strip().startswith("not ")]
    if not runs:
        return "not-counted", "no %clang_cc1 -verify RUN line"
    if any(UNSUPPORTED_MODE.search(r) for r in runs):
        return "not-counted", "a language, target or mode we do not compile"
    if OTHER_HOST.search(text):
        return "not-counted", "needs a host we do not run on"
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        for run in runs:
            cxx = bool(re.search(r"-x\s*c\+\+|-std=(c|gnu)\+\+", run)) or not path.endswith(".c")
            extra = "".join(f"#define {m.group(1)} {m.group(2) if m.group(2) is not None else 1}\n"
                            for m in re.finditer(r"\s-D\s*([^\s=]+)(?:=(\S*))?", run))
            extra += "".join(f"#undef {m.group(1)}\n" for m in re.finditer(r"\s-U\s*(\S+)", run))
            includes = [os.path.normpath(os.path.join(os.path.dirname(path), i.replace("%S", ".").replace("%p", ".")))
                        for i in re.findall(r"\s-(?:I|isystem|iquote|idirafter)\s*(\S+)", run)] + [os.path.dirname(path)]
            embeds = [os.path.normpath(os.path.join(os.path.dirname(path), e.replace("%S", ".").replace("%p", ".")))
                      for e in re.findall(r"\s--embed-dir=(\S+)", run)]
            write_job(folder, path, "c++" if cxx else "c", extra, includes, embeds)
            rc, out = run_frontend(args.ucc_frontend, folder, ir=True)
            if rc is None:
                return "crash", out[-800:]
            errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
            if errors:
                return "error", "\n".join(errors)[:800]
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if counts and counts.group(1) != counts.group(2):
                return "not-generated", not_generated_reasons(folder)
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def verify_tests(cache):
    root = os.path.join(cache, CLANG_TEST)
    found = []
    for top in VERIFY_DIRS:
        for folder, dirs, files in os.walk(os.path.join(root, top)):
            dirs[:] = [d for d in dirs if d != "Inputs"]
            for name in files:
                if os.path.splitext(name)[1] in (".c", ".cpp", ".cc", ".cxx"):
                    found.append(os.path.relpath(os.path.join(folder, name), root).replace(os.sep, "/"))
    return sorted(found)


# The C++ programs of SingleSource, compiled on Windows against the machine's own Visual Studio
# headers and libraries (the INCLUDE and LIB of a developer prompt): clang-cl's program is the
# reference, and ours is compiled by ucc.exe (the shim, which sends a compile to our frontend)
# with the same command line. Nothing of Microsoft's is kept here: the runner has it.
# (The runner's newest STL asks for a newer clang than the suite's LLVM, and stops at its version
# check unless told to go on: both compilers are told, so both read the same headers.)
CXX_FLAGS = ["/nologo", "/std:c++20", "/EHsc", "/w", "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]


def cxx_compile_and_run(args, folder, compiler, name, path, level, env=None):
    """(status, detail): status "pass" with the exit status and output, or what went wrong."""
    rc, out = sh([compiler, *CXX_FLAGS, level, "/I", os.path.dirname(path), "/c", path, f"/Fo{name}.obj"], folder, 300, env)
    with open(os.path.join(folder, name + ".compile.txt"), "w", encoding="utf-8") as f:
        f.write(out or "")
    if rc != 0:
        return "error", out[-1500:]
    rc, out = sh([args.clang_cl, "/nologo", f"{name}.obj", f"/Fe{name}.exe"], folder, 120)
    if rc != 0:
        return "link", out[-1500:]
    rc, out = sh([os.path.join(folder, name + ".exe")], folder, 90)
    if rc is None:
        return "run", "timed out"
    return "pass", f"exit {rc}\n{out}"


def run_single_source_cxx_test(args, path):
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        level = "/O2" if "Benchmarks/" in path.replace(os.sep, "/") else "/Od"
        status, expected = cxx_compile_and_run(args, folder, args.clang_cl, "ref", path, level)
        if status != "pass":
            return "not-counted", f"clang-cl's program: {status} {expected[-800:]}"
        log = os.path.join(folder, "frontend.log")
        env = {"UCC_REAL_COMPILER": args.clang_cl, "UCC_CLANG": os.path.join(os.path.dirname(args.clang_cl), "clang.exe"),
               "UCC_FRONTEND_LOG": log, "UCC_CACHE_DIR": os.path.join(folder, "cache"), "UCC_DISABLE": "1", "UCC_VERBOSE": "1"}
        status, got = cxx_compile_and_run(args, folder, args.ucc, "ucc", path, level, env)
        lines = open(log, encoding="utf-8", errors="replace").read().splitlines() if os.path.exists(log) else []
        # (Compiled by clang-cl, not by us: why our frontend did not make the object.)
        if not any(line.startswith("ours") for line in lines):
            # (With the functions our module left out, and why: what UCC_VERBOSE prints.)
            compiled = open(os.path.join(folder, "ucc.compile.txt"), encoding="utf-8", errors="replace").read()
            missing = [line.strip() for line in compiled.splitlines() if "not generated" in line]
            why = "\n".join([line.split("\t")[-1] for line in lines] + missing)
            return "fallback", why[:800] or "no frontend log"
        if status != "pass":
            return status, got
        if got != expected:
            first = next((i for i, (a, b) in enumerate(zip(got.splitlines(), expected.splitlines())) if a != b), None)
            where = f"line {first + 1}: got {got.splitlines()[first]!r}, expected {expected.splitlines()[first]!r}" if first is not None else "output lengths differ"
            return "output", where[:800]
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


# Each MSVC STL test is built with one configuration of its env.lst matrix: the first for clang-cl
# in C++20, else the first for clang-cl. (Our frontend has one language mode; the STL's tests run
# each in many.) Warnings are not asked for: our frontend's are not clang-cl's. A test whose
# matrix has no clang-cl configuration is built with STL_DEFAULT.
STL_DEFAULT = "-fno-ms-compatibility -fno-delayed-template-parsing /EHsc /std:c++20 /permissive- /MD"
STL_DROP = re.compile(r"^(/W\d|/WX|/w1\d+|/sdl|/analyze.*|--start-no-unused-arguments|-Wno-.*)$")
STL_UNCOUNTED = re.compile(r"(^|\s)(/clr|/BE|-fsanitize|/await|/kernel|/Zc:wchar_t-|/Gz|/Gr|/Gv|/arch:)")


def stl_matrix(path, sections=None):
    """The sections of an env.lst (RUNALL_CROSSLIST starts one), each a list of (tag, {KEY: value})."""
    sections = sections if sections is not None else [[]]
    for line in open(path, encoding="utf-8", errors="replace").read().splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        if line.startswith("RUNALL_INCLUDE"):
            stl_matrix(os.path.normpath(os.path.join(os.path.dirname(path), line.split(None, 1)[1].split("#")[0].strip().replace("\\", os.sep))), sections)
        elif line == "RUNALL_CROSSLIST":
            sections.append([])
        else:
            tag = ""
            if "\t" in line and "=" not in line.split("\t", 1)[0]:
                tag, line = line.split("\t", 1)
            sections[-1].append((tag.strip(), dict(re.findall(r'(\w+)="([^"]*)"', line))))
    return sections


def stl_config(path):
    """(flags, link flags) for the test's env.lst, or None when no configuration is one to count."""
    configs = [("", {})]
    for section in stl_matrix(path):
        if not section:
            continue
        joined = []
        for tag, a in configs:
            for line_tag, b in section:
                if line_tag not in ("", "*"):
                    continue  # (ASAN and other tagged rows)
                c = dict(a)
                for key, value in b.items():
                    c[key] = (c.get(key, "") + " " + value).strip() if key in ("PM_CL", "PM_LINK") else value
                joined.append((tag, c))
        configs = joined
    clang = [c for _, c in configs if c.get("PM_COMPILER") == "clang-cl"]
    chosen = next((c for c in clang if "/std:c++20" in c.get("PM_CL", "")), clang[0] if clang else None)
    if chosen is None:
        if not configs:
            return None
        chosen = dict(configs[0][1])
        prefix = " ".join(f for f in chosen.get("PM_CL", "").split() if f.startswith(("/FI", "/D", "/nologo", "/Od", "/bigobj")))
        chosen["PM_CL"] = prefix + " " + STL_DEFAULT
    flags = chosen.get("PM_CL", "")
    if STL_UNCOUNTED.search(flags):
        return None
    return [f for f in flags.split() if not STL_DROP.match(f)] + ["/w"], chosen.get("PM_LINK", "").split()


def stl_build_and_run(args, folder, compiler, name, sources, flags, link, compile_only, env=None):
    """(status, detail) as cxx_compile_and_run gives them."""
    objects = []
    for i, source in enumerate(sources):
        obj = f"{name}{i}.obj"
        rc, out = sh([compiler, *flags, "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", "/I", args.stl_include, "/I", os.path.dirname(source),
                      "/c", source, f"/Fo{obj}"], folder, 600, env)
        with open(os.path.join(folder, name + ".compile.txt"), "a", encoding="utf-8") as f:
            f.write(out or "")
        if rc != 0:
            return "error", (out or "")[-1500:]
        objects.append(obj)
    if compile_only:
        return "pass", ""
    md = [f for f in flags if f in ("/MD", "/MDd", "/MT", "/MTd")]
    rc, out = sh([args.clang_cl, "/nologo", *md, *objects, f"/Fe{name}.exe", "/link", *link], folder, 300)
    if rc != 0:
        return "link", (out or "")[-1500:]
    rc, out = sh([os.path.join(folder, name + ".exe")], folder, 300)
    if rc is None:
        return "run", "timed out"
    if rc != 0:
        return "run", f"exit {rc}\n{(out or '')[-1200:]}"
    return "pass", ""


def run_stl_test(args, test):
    test_dir = os.path.join(args.stl_tests, test)
    names = sorted(os.listdir(test_dir))
    if any(n in ("custom_format.py", "custombuild.pl", "lit.local.cfg") for n in names):
        return "not-counted", "built by its own script"
    config = stl_config(os.path.join(test_dir, "env.lst"))
    if config is None:
        return "not-counted", "no configuration for clang-cl or our frontend"
    flags, link = config
    sources = [os.path.join(test_dir, n) for n in names if n.endswith(".cpp")]
    compile_only = all(n.endswith(".compile.pass.cpp") for n in names if n.endswith(".cpp"))
    folder = tempfile.mkdtemp(prefix="uc-stl-")
    try:
        status, detail = stl_build_and_run(args, folder, args.clang_cl, "ref", sources, flags, link, compile_only)
        if status != "pass":
            return "not-counted", f"clang-cl's program: {status} {detail[-800:]}"
        log = os.path.join(folder, "frontend.log")
        env = {"UCC_REAL_COMPILER": args.clang_cl, "UCC_CLANG": os.path.join(os.path.dirname(args.clang_cl), "clang.exe"),
               "UCC_FRONTEND_LOG": log, "UCC_CACHE_DIR": os.path.join(folder, "cache"), "UCC_DISABLE": "1", "UCC_VERBOSE": "1"}
        status, detail = stl_build_and_run(args, folder, args.ucc, "ucc", sources, flags, link, compile_only, env)
        lines = open(log, encoding="utf-8", errors="replace").read().splitlines() if os.path.exists(log) else []
        ours = sum(1 for line in lines if line.startswith("ours"))
        if status == "error":
            return "error", detail
        if ours < len(sources):
            # (With the functions our module left out, and why: what UCC_VERBOSE prints.)
            compiled = open(os.path.join(folder, "ucc.compile.txt"), encoding="utf-8", errors="replace").read()
            missing = [line.strip() for line in compiled.splitlines() if "not generated" in line or ": error" in line]
            why = [line.split("\t")[-1] for line in lines if not line.startswith("ours")] + missing[:6]
            return "fallback", "\n".join(why)[:1200] or "no frontend log"
        return status, detail
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def stl_tests(args):
    listing = open(os.path.join(args.cache, "msvc-stl", "tests", "std", "test.lst"), encoding="utf-8").read().splitlines()
    return sorted(line.strip().replace("\\", "/").split("/", 1)[1] for line in listing if line.strip().startswith("tests\\"))


# ---- the backend's suites ------------------------------------------------------------------------
#
# One module, two backends, one runner. The reference's object is run twice: a program that does
# not load, is ended by a signal, runs out of time or does not print the same thing twice says
# nothing about the candidate and is not counted. The candidate's object must then exit with the
# same status and write the same output.

REFERENCE_TIMEOUT, CANDIDATE_TIMEOUT = 60, 180
# The interpreter runs a program some twenty times slower than the machine does.
INTERP_TIMEOUT = 1800


def first_difference(got, expected):
    a, b = got.splitlines(), expected.splitlines()
    first = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), None)
    if first is None:
        return f"{len(a)} lines, expected {len(b)}"
    return f"line {first + 1}: got {a[first]!r}, expected {b[first]!r}"


MIXED_SEED = 1


def mixed_pieces(args, folder, modules):
    """([(module path, backend)], None, None): every module as two (tools/backend/split_module.py), a
    random half of its functions for the candidate and everything else for the reference. Or
    ([], "not-counted", why) when no function of the program can go to the candidate."""
    pieces, moved = [], 0
    for i, path in enumerate(modules):
        text = open(path, encoding="utf-8", errors="surrogateescape", newline="").read()
        try:
            module = split_module.Module(text)
            chosen = split_module.half(module, MIXED_SEED)
            rest_text, chosen_text = module.split(chosen) if chosen else (text, "")
        except Exception as e:  # (text the splitter does not follow: the program is not mixed)
            return [], "not-counted", f"the module was not split: {e}"
        if not chosen:
            pieces.append((path, args.reference))
            continue
        moved += len(chosen)
        for name, piece, backend in (("rest", rest_text, args.reference), ("chosen", chosen_text, args.candidate)):
            piece_path = os.path.join(folder, f"mixed{i}.{name}.ll")
            with open(piece_path, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
                f.write(piece)
            pieces.append((piece_path, backend))
    if not moved:
        return [], "not-counted", "no function of the program can move to another module"
    return pieces, None, None


# `asm "text", "constraints"` in a call, with the words that may stand before the text.
ASSEMBLY = re.compile(r'\basm\s+(?:(?:sideeffect|alignstack|inteldialect|unwind)\s+)*"([^"]*)"')
# The assembly the interpreter does itself: none (clang's way to hide a value from the optimiser) and `nop`.
ASSEMBLY_INTERPRETED = ("", "nop")


def assembly_pieces(args, folder, modules):
    """[(module path, backend)] for the interpreter: what it runs is IR, and the text of inline
    assembly is the machine's own, which no reading of the IR gives a meaning to. So a function
    that holds assembly with text is compiled by the reference backend, in a module of its own
    (tools/backend/split_module.py), and the interpreter runs everything else of the program and
    calls it. A module with no such function, or whose function cannot move, stays whole."""
    pieces = []
    for i, path in enumerate(modules):
        text = open(path, encoding="utf-8", errors="surrogateescape", newline="").read()
        chosen = []
        if " asm " in text:
            try:
                module = split_module.Module(text)
                movable = set(module.movable())
                for function in module.functions():
                    body = module.lines[function.first:function.last]
                    if any(m.group(1) not in ASSEMBLY_INTERPRETED for line in body for m in ASSEMBLY.finditer(line)) and function.plain in movable:
                        chosen.append(function.plain)
                rest_text, chosen_text = module.split(chosen) if chosen else (text, "")
            except Exception:  # (text the splitter does not follow: the interpreter is given all of it)
                chosen = []
        if not chosen:
            pieces.append((path, args.candidate))
            continue
        for name, piece, backend in (("rest", rest_text, args.candidate), ("assembly", chosen_text, args.reference)):
            piece_path = os.path.join(folder, f"interp{i}.{name}.ll")
            with open(piece_path, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
                f.write(piece)
            pieces.append((piece_path, backend))
    return pieces


def differential(args, folder, modules, entry=None, extra_objects=()):
    """(status, detail) for the modules (paths in `folder`) built by both backends and run."""
    status, detail = compare_backends(args, folder, modules, entry, extra_objects)
    other = {"llvm-O2": "llvm-O0", "llvm-O0": "llvm-O2"}.get(args.reference)
    if status in ("pass", "not-counted") or args.candidate != backends.INTERP_BACKEND or not other:
        return status, detail
    # The interpreter did something else than the reference. Before that counts against it, LLVM is
    # asked again at its other level: a program LLVM's own two levels run differently (it relies
    # on undefined behaviour, or on what an optimizer removes) has no one right answer to miss.
    second = argparse.Namespace(**vars(args))
    second.candidate, second.mixed = other, False
    second_status, second_detail = compare_backends(second, folder, modules, entry, extra_objects, tag="level.")
    if second_status not in ("pass", "not-counted"):
        return "not-counted", (f"LLVM's own levels disagree on this program: {other} against {args.reference} gives {second_status} ({second_detail.strip()[:200]}). "
                               f"The interpreter gives {status} ({detail.strip()[:300]})")
    return status, detail


def compare_backends(args, folder, modules, entry=None, extra_objects=(), tag=""):
    built = {}
    for side, backend in (("ref", args.reference), ("cand", args.candidate)):
        objects = []
        # (module, backend) for this side: with --mixed, the candidate side is each module in two
        # halves, the candidate's half beside the reference's.
        pieces = [(module, backend) for module in modules]
        if side == "cand" and args.mixed:
            pieces, status, detail = mixed_pieces(args, folder, modules)
            if status:
                return status, detail
        elif side == "cand" and args.candidate == backends.INTERP_BACKEND:
            pieces = assembly_pieces(args, folder, modules)
        for i, (module, piece_backend) in enumerate(pieces):
            obj = os.path.join(folder, f"{tag}{side}{i}.obj")
            ok, log = backends.compile_module(piece_backend, module, obj, args.clang)
            if not ok:
                if side == "ref" or piece_backend != args.candidate:
                    return "not-counted", f"{piece_backend} did not compile the module: {log[-800:]}"
                return "compile", log[-1500:]
            objects.append(obj)
        built[side] = objects + list(extra_objects)
    run = lambda side, timeout: backends.run_objects(built[side], timeout, entry=entry, objrun=args.objrun, cwd=folder)
    status, out, err = run("ref", REFERENCE_TIMEOUT)
    program_err, runner_err = backends.runner_lines(err)
    if status is None:
        return "not-counted", "the reference ran out of time"
    if status in (backends.REFUSED, backends.UNSUPPORTED):
        return "not-counted", runner_err.strip()[:800] or f"the reference exited with {status}"
    if status < 0:
        return "not-counted", f"the reference was ended by signal {-status}: {runner_err.strip()[:600]}"
    again = run("ref", REFERENCE_TIMEOUT)
    if (again[0], again[1], backends.runner_lines(again[2])[0]) != (status, out, program_err):
        return "not-counted", "the reference does not do the same thing twice"
    candidate_timeout = args.candidate_timeout or (INTERP_TIMEOUT if args.candidate == backends.INTERP_BACKEND else CANDIDATE_TIMEOUT)
    got_status, got_out, got_err = run("cand", candidate_timeout)
    got_program_err, got_runner_err = backends.runner_lines(got_err)
    if got_status is None:
        return "timeout", f"after {candidate_timeout} s; the reference exits with {status}"
    if got_status == backends.REFUSED:
        return "load", got_runner_err.strip()[:800]
    if got_status == backends.UNSUPPORTED:
        return "unsupported", got_runner_err.strip()[:800]
    if got_status < 0:
        return "crash", f"signal {-got_status}; the reference exits with {status}\n{got_runner_err.strip()[:600]}"
    if got_status != status:
        return "exit", f"exit status {got_status}, expected {status}\n{got_out[-400:]}"
    if got_out != out:
        return "output", first_difference(got_out, out)[:800]
    if got_program_err != program_err:
        return "output", "stderr: " + first_difference(got_program_err, program_err)[:800]
    return "pass", ""


def backend_module(args, folder, path, flags):
    """(None, the module's path) for the C program `path`, or (status, detail) when there is none."""
    if args.ir == "clang":
        # (Not marked optnone: the module is the same for every backend, and one that optimises may.)
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"), "-I", os.path.dirname(path),
                   *flags, "-O0", "-Xclang", "-disable-O0-optnone", "-S", "-emit-llvm", "-fno-builtin", "-o", "clang.ll", "-x", "c", "-std=gnu17", path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        return None, os.path.join(folder, "clang.ll")
    write_job(folder, path, "c", includes=[os.path.dirname(path)])
    rc, out = run_frontend(args.ucc_frontend, folder, ir=True)
    errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
    counts = re.search(r"functions (\d+) generated (\d+)", out)
    if rc is None or errors or (counts and counts.group(1) != counts.group(2)):
        return "not-counted", "our frontend did not write the whole module (the frontend's suites count that)"
    return None, os.path.join(folder, "ucc.ll")


def run_backend_program(args, path, flags):
    folder = tempfile.mkdtemp(prefix="uc-backend-")
    try:
        status, module = backend_module(args, folder, path, flags)
        if status:
            return status, module
        return differential(args, folder, [module])
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def run_backend_case(args, name):
    """A module recorded in tests/ir/cases: its run() is called and what it returns is printed."""
    folder = tempfile.mkdtemp(prefix="uc-backend-")
    try:
        cases = os.path.join(REPO, "tests", "ir", "cases")
        extra = []
        exports = os.path.join(cases, name + ".exports")
        if os.path.exists(exports):
            # (What another DLL would define: clang compiles it, and it is loaded beside the module.)
            shutil.copy(exports, os.path.join(folder, "exports.cpp"))
            rc, out = sh([args.clang, "--target=x86_64-pc-windows-msvc", "-std=c++20", "-w", "-O0", "-c", "-ffreestanding", "exports.cpp", "-o", "exports.obj"], folder)
            if rc != 0:
                return "not-counted", "clang did not compile the case's .exports: " + out[-600:]
            extra.append(os.path.join(folder, "exports.obj"))
        module = os.path.join(folder, "case.ll")
        shutil.copy(os.path.join(cases, name + ".ll"), module)
        return differential(args, folder, [module], entry="run" if name.endswith("_in_c") else "?run@@YAHXZ", extra_objects=extra)
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def backend_candidate_name(args):
    mixed = "mixed." if args.mixed else ""
    if args.candidate in backends.LLVM_BACKENDS or args.candidate in backends.PRINTED_BACKENDS or args.candidate == backends.INTERP_BACKEND:
        return mixed + args.candidate
    if not args.candidate_name:
        sys.exit("conformance.py: a --candidate that is a command needs --candidate-name (its baseline's name)")
    return mixed + args.candidate_name


def run(args):
    args.ucc_frontend = os.path.abspath(args.ucc_frontend) if args.ucc_frontend else None
    args.cache = os.path.abspath(args.cache)
    if args.suite == "singlesource-cxx":
        if os.name != "nt" or not args.ucc or not args.clang_cl:
            sys.exit("conformance.py: singlesource-cxx runs on Windows, in a developer prompt, with --ucc and --clang-cl")
        args.ucc = os.path.abspath(args.ucc)
        args.clang_cl = os.path.abspath(args.clang_cl)
        # (The shim reads its settings beside it: our frontend for every compile it can take.)
        with open(os.path.join(os.path.dirname(args.ucc), "ucc.cfg"), "w") as f:
            f.write(f"real_compiler = {args.clang_cl}\nfrontend = 1\n")
        root = os.path.join(args.cache, SINGLE_SOURCE)
        tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                       for top in SINGLE_SOURCE_CXX_DIRS for f, _, names in os.walk(os.path.join(root, top))
                       for n in names if n.endswith(".cpp") and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
        one = lambda t: run_single_source_cxx_test(args, os.path.join(root, t))
    elif args.suite == "msvc-stl":
        if os.name != "nt" or not args.ucc or not args.clang_cl:
            sys.exit("conformance.py: msvc-stl runs on Windows, in a developer prompt, with --ucc and --clang-cl")
        args.ucc = os.path.abspath(args.ucc)
        args.clang_cl = os.path.abspath(args.clang_cl)
        with open(os.path.join(os.path.dirname(args.ucc), "ucc.cfg"), "w") as f:
            f.write(f"real_compiler = {args.clang_cl}\nfrontend = 1\n")
        args.stl_tests = os.path.join(args.cache, "msvc-stl", "tests", "std", "tests")
        args.stl_include = os.path.join(args.cache, "msvc-stl", "tests", "std", "include")
        tests = stl_tests(args)
        if args.shard:
            k, n = (int(x) for x in args.shard.split("/"))
            tests = tests[k::n]
        one = lambda t: run_stl_test(args, t)
    elif args.suite.startswith("backend-"):
        if not (sys.platform.startswith("linux") and os.uname().machine == "x86_64"):
            sys.exit("conformance.py: the backend suites run on Linux x86-64 (ucc-objrun loads the objects)")
        args.objrun = os.path.abspath(args.objrun) if args.objrun else backends.default_objrun()
        if args.ir == "ucc" and not args.ucc_frontend and args.suite != "backend-cases":
            sys.exit("conformance.py: --ir ucc needs --ucc-frontend")
        if args.suite == "backend-cases":
            tests = sorted(n[:-3] for n in os.listdir(os.path.join(REPO, "tests", "ir", "cases")) if n.endswith(".ll"))
            one = lambda t: run_backend_case(args, t)
            suite_name = f"backend-cases.{backend_candidate_name(args)}"
        elif args.suite == "backend-torture":
            root = os.path.join(args.cache, TORTURE)
            tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                           for f, _, names in os.walk(root) for n in names if n.endswith(".c"))
            one = lambda t: run_backend_program(args, os.path.join(root, t), TORTURE_FLAGS)
            suite_name = f"backend-torture.{args.ir}-ir.{backend_candidate_name(args)}"
        else:
            root = os.path.join(args.cache, SINGLE_SOURCE)
            tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                           for top in SINGLE_SOURCE_DIRS for f, _, names in os.walk(os.path.join(root, top))
                           for n in names if n.endswith(".c") and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
            one = lambda t: run_backend_program(args, os.path.join(root, t), ["-w"])
            suite_name = f"backend-singlesource.{args.ir}-ir.{backend_candidate_name(args)}"
    elif args.suite == "torture":
        root = os.path.join(args.cache, TORTURE)
        tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                       for f, _, names in os.walk(root) for n in names if n.endswith(".c"))
        one = lambda t: run_torture_test(args, os.path.join(root, t))
    elif args.suite == "singlesource":
        root = os.path.join(args.cache, SINGLE_SOURCE)
        tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                       for top in SINGLE_SOURCE_DIRS for f, _, names in os.walk(os.path.join(root, top))
                       for n in names if n.endswith(".c") and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
        one = lambda t: run_single_source_test(args, os.path.join(root, t))
    elif args.suite == "clang-accept":
        tests = verify_tests(args.cache)
        one = lambda t: run_accept_test(args, t)
    else:
        tests = verify_tests(args.cache)
        one = lambda t: run_verify_test(args, t)
    if args.only:
        tests = [t for t in tests if args.only in t]
    if args.skip:
        tests = [t for t in tests if not any(text in t for text in args.skip)]
    with ThreadPoolExecutor(args.jobs) as pool:
        results = list(pool.map(one, tests))
    out = {"suite": suite_name if args.suite.startswith("backend-") else args.suite, "tests": {t: {"status": s, "detail": d} for t, (s, d) in zip(tests, results)}}
    if getattr(args, "shard", None):
        out["shard"] = args.shard
    with open(args.out, "w", encoding="utf-8") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    summarize(out)


def summarize(results):
    counts = collections.Counter(r["status"] for r in results["tests"].values())
    counted = sum(n for s, n in counts.items() if s != "not-counted")
    print(f"{results['suite']}: {counts['pass']} of {counted} pass ({100 * counts['pass'] / max(counted, 1):.1f}%), "
          f"{counts['not-counted']} not counted; " + ", ".join(f"{s} {n}" for s, n in counts.most_common() if s not in ("pass", "not-counted")))


def show(args):
    """Every test that does not pass, with why: for a run whose results file cannot be fetched."""
    results = json.load(open(args.results, encoding="utf-8"))
    for t, r in sorted(results["tests"].items(), key=lambda x: (x[1]["status"], x[0])):
        if r["status"] != "pass":
            print(f"{r['status']}: {t}\n    " + r["detail"].strip().replace("\n", "\n    "))
    return 0


def check(args):
    results = json.load(open(args.results, encoding="utf-8"))
    baseline_path = os.path.join(HERE, "baseline", results["suite"] + ".txt")
    passing = sorted(t for t, r in results["tests"].items() if r["status"] == "pass")
    if args.update:
        with open(baseline_path, "w", encoding="utf-8", newline="\n") as f:
            f.write("".join(t + "\n" for t in passing))
        summarize(results)
        print(f"wrote {baseline_path}")
        return 0
    before = set(open(baseline_path, encoding="utf-8").read().split()) if os.path.exists(baseline_path) else set()
    now = set(passing)
    # (A run of part of a suite, a shard, answers for the tests it ran.)
    lost = sorted(t for t in before - now if (args.only is None or args.only in t) and not any(text in t for text in args.skip or ()) and
                  (not results.get("shard") or t in results["tests"]))
    summarize(results)
    for t in sorted(now - before):
        print(f"now passes: {t}")
    for t in lost:
        r = results["tests"].get(t, {"status": "missing", "detail": ""})
        print(f"REGRESSED: {t}: {r['status']}\n    " + r["detail"].replace("\n", "\n    "))
    if now - before:
        print(f"{len(now - before)} more pass: run with --update to record them")
    return 1 if lost else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("fetch")
    p.add_argument("--cache", required=True)
    p = sub.add_parser("fetch-stl", help="the MSVC STL's tests, for the STL on INCLUDE (Windows)")
    p.add_argument("--cache", required=True)
    p = sub.add_parser("run")
    p.add_argument("suite", choices=["torture", "singlesource", "singlesource-cxx", "msvc-stl", "clang-verify", "clang-accept",
                                    "backend-torture", "backend-singlesource", "backend-cases"])
    p.add_argument("--objrun", help="backend suites: ucc-objrun (default: the one in build/)")
    p.add_argument("--reference", default="llvm-O2", help="backend suites: the backend whose object is right (tools/backend/backends.py)")
    p.add_argument("--candidate", default="llvm-O0", help="backend suites: the backend under test: llvm-O0, llvm-O1, llvm-O2, printed-O0, printed-O2, interp (our interpreter), or a command with {in} and {out}")
    p.add_argument("--candidate-timeout", type=int, help="backend suites: seconds the candidate's program may run (default 180; 1800 for interp)")
    p.add_argument("--candidate-name", help="backend suites: what a --candidate command is called in the suite's name and baseline")
    p.add_argument("--mixed", action="store_true",
                   help="backend suites: the candidate compiles a random half of each module's functions and the reference the rest, in one program")
    p.add_argument("--ir", choices=["clang", "ucc"], default="clang", help="backend suites: whose module of each C program the backends compile")
    p.add_argument("--shard", help="msvc-stl: k/n, every n-th test from the k-th")
    p.add_argument("--cache", required=True)
    p.add_argument("--ucc-frontend", help="ucc-frontend (every suite but singlesource-cxx)")
    p.add_argument("--ucc", help="singlesource-cxx: ucc.exe (ucc-shim.exe), which sends compiles to our frontend")
    p.add_argument("--clang-cl", help="singlesource-cxx: LLVM's clang-cl, the reference and the linker")
    p.add_argument("--clang", default="clang")
    p.add_argument("--out", required=True)
    p.add_argument("--only")
    p.add_argument("--skip", action="append", help="leave out the tests with this text in their name (may be given more than once)")
    p.add_argument("--jobs", type=int, default=os.cpu_count())
    p = sub.add_parser("show")
    p.add_argument("results")
    p = sub.add_parser("check")
    p.add_argument("results")
    p.add_argument("--update", action="store_true")
    p.add_argument("--only", help=argparse.SUPPRESS)
    p.add_argument("--skip", action="append", help="the run's --skip: the baseline's tests with this text were not run")
    args = parser.parse_args()
    if args.command == "fetch":
        return fetch(args)
    if args.command == "fetch-stl":
        return fetch_stl(args)
    if args.command == "run":
        return run(args)
    if args.command == "show":
        return show(args)
    return check(args)


if __name__ == "__main__":
    sys.exit(main() or 0)
