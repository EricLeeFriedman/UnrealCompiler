#!/usr/bin/env python3
r"""Runs public compiler test suites against our frontend (docs/conformance.md).

    python3 tests/conformance/conformance.py fetch --cache <dir>
    python3 tests/conformance/conformance.py run <suite> --cache <dir> --jcc-frontend <exe> --out <results.json>
    python3 tests/conformance/conformance.py check <results.json> [--update]

Suites:
  programs       Test programs of lldb, compiler-rt and libc++abi (ordinary C and C++), compiled by
                 `jcc-frontend --check` against libc++'s headers; any error is a false positive.
  torture        GCC's C torture tests (gcc.c-torture/execute, as llvm-test-suite carries them).
                 Each program is compiled by `jcc-frontend --ir`, linked and run; exit status 0
                 passes. clang compiles the same program the same way as the reference: a test
                 whose reference fails (a GCC extension clang rejects, say) is not counted.
  clang-verify   clang's -verify tests (clang/test: Lexer, Preprocessor, Parser, Sema, SemaCXX,
                 SemaTemplate, CXX, C, AST, Misc, FixIt, Layout), in C and C++. Each
                 `%clang_cc1 ... -verify` RUN line is one jcc job. Today's check: every line that
                 expects an error or a warning gets one of that kind from us, and no other line
                 does; a test that says expected-no-diagnostics gets none. What is expected in an
                 #if block the RUN line does not compile is not looked for, as clang does not read
                 it. Notes and wording are not compared yet.
  clang-valid    clang's CodeGen, CodeGenCXX and CodeGenCoroutines tests: valid code that clang compiles (RUN lines that
                 are not `-verify` and not `not %clang_cc1`, for an x86 target), each compiled by `jcc-frontend --check`:
                 passes with no error. Every failure is a false positive.
  libcxx         libc++'s own tests (libcxx/test/std and test/libcxx, the `.pass.cpp`), each compiled by
                 `jcc-frontend --check` against libc++'s headers: passes with no error.
  libcxx-verify  libc++'s `.verify.cpp` tests, wrong uses of the standard library: what each expects is said at its line
                 (or, of "@file:*", in that file) and no other error is. Wording is not compared. Those that need a
                 hardening mode or modules are not counted.
  clang-accept   Of those, the tests that expect no diagnostics, compiled by `jcc-frontend --ir`
                 for each such RUN line: no error, and every function generated. Valid code is
                 accepted and compiled, not only not rejected.
  singlesource   llvm-test-suite's other single-file C programs (SingleSource: UnitTests,
                 Regression/C, Benchmarks), each compiled by `jcc-frontend --ir`, linked and run:
                 it passes when its output and exit status are the reference program's. Programs
                 for other targets (other CPUs' vector extensions, Objective-C) are not run, and
                 a program whose reference fails (a header the small C library lacks) is not
                 counted.
  multisource    llvm-test-suite's MultiSource/Benchmarks programs written in C: every file must reach IR
                 with no error and nothing left ungenerated (not yet run).
  gxx-run        GCC's C++ tests (gcc/testsuite/g++.dg) that run a program (`dg-do run`, g++.dg/torture
                 included): compiled by `jcc-frontend --ir`, linked and run; exit status 0 passes.
                 clang compiles the same program the same way as the reference; a test whose
                 reference fails (a GNU-only extension, a C++ library header the small sysroot
                 lacks) is not counted, and neither is one that needs a target, a flag or a
                 second source file we do not give it.
  gxx-accept     g++.dg's compile tests with no `dg-error` line: valid code, compiled by
                 `jcc-frontend --ir` and `--check` with no error and every function generated,
                 where clang accepts it too.
  gxx-errors     g++.dg's compile tests with `dg-error` lines: where clang gives errors on exactly those lines,
                 `jcc-frontend --check` must give errors on them and nowhere else.
  singlesource-cxx  Its C++ programs, on Windows only, against the machine's Visual Studio headers
                 and libraries (run it in a developer prompt): clang-cl compiles the reference, and
                 jcc.exe (--jcc, the shim with our frontend on) compiles ours with the same command
                 line. A program our frontend did not compile itself is a "fallback".

  With --backend ours, on Windows, torture, singlesource, singlesource-cxx and msvc-stl have their
  objects made by our own backend (JCC_BACKEND=ours for the shim, jcc-backend for the C suites),
  and the results and the baseline are those of <suite>.backend-ours. A program that passes, but
  with an object LLVM made because our backend does not compile the module, is "llvm": not a pass.

  backend-torture, backend-singlesource, backend-singlesource-cxx, backend-cases
                 The backend's suites (docs/backend-testing.md): the same C programs, and the
                 modules recorded in tests/ir/cases, each compiled to a Windows object by a
                 reference backend (--reference, LLVM at -O2) and by a candidate (--candidate), both
                 run by jcc-objrun (--objrun) and compared: exit status and output. The module is
                 clang's (--ir clang) or our frontend's (--ir jcc), so a backend's fault is not
                 taken for the frontend's. Linux x86-64.

The suites are not copied into this repository: `fetch` clones them at the commits pinned below.
The programs are compiled for x86_64-pc-windows-msvc, as everything we compile is, with the small
C library headers in sysroot/include, and off Windows the module is retargeted to the host to run
(as tools/ir/gen_ir_cases.py does).

`check` compares a run with baseline/<suite>.txt, the tests that passed when it was last updated:
it fails if any of those no longer passes, and lists the ones that pass now and did not. A suite with
no baseline yet does not fail: every test that passes is listed as new. With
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
import time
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
    "llvm-project": ("https://github.com/llvm/llvm-project.git", "llvmorg-20.1.8", ["clang/test", "clang/lib/Headers", "libcxx/include", "libcxx/test/std", "libcxx/test/support", "libcxx/test/libcxx", "libcxx/utils", "lldb/test/API", "compiler-rt/test", "compiler-rt/include", "compiler-rt/lib/sanitizer_common", "compiler-rt/lib/xray", "compiler-rt/lib/gwp_asan", "libcxxabi/test", "libcxxabi/include"]),
    "llvm-test-suite": ("https://github.com/llvm/llvm-test-suite.git", "60bd4450dcab9491c2ba2c36e69e66c992e16a33",
                        ["SingleSource/Regression", "SingleSource/UnitTests", "SingleSource/Benchmarks", "MultiSource/Benchmarks"]),
    "gcc": ("https://github.com/gcc-mirror/gcc.git", "refs/tags/releases/gcc-14.2.0", ["gcc/testsuite/g++.dg"]),
}
TORTURE = "llvm-test-suite/SingleSource/Regression/C/gcc-c-torture/execute"
SINGLE_SOURCE = "llvm-test-suite/SingleSource"
MULTI_SOURCE = "llvm-test-suite/MultiSource/Benchmarks"
# Programs whose output depends on how long they take.
MULTI_SOURCE_TIMED = ("OptimizerEval",)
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
# The ones of them our frontend takes: its errors that are warnings turned into errors.
TORTURE_OFF = [f for f in TORTURE_FLAGS if f.startswith("-Wno-")]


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


def git_retrying(command, attempts=5):
    """Runs a git command that talks to GitHub and returns its output, trying again when it fails.
    Our fetches leave out file contents (--filter=blob:none), so checkouts and logs fetch them as
    they go, one request each, and GitHub sometimes drops one (HTTP 502, a closed stream). What
    was fetched stays, so trying again carries on from there."""
    for attempt in range(attempts):
        run = subprocess.run(command, capture_output=True, text=True)
        if run.returncode == 0:
            return run.stdout
        print(f"conformance.py: {' '.join(command[3:5])} failed (attempt {attempt + 1} of {attempts}): {run.stderr.strip()}",
              file=sys.stderr)
        if attempt + 1 < attempts:
            time.sleep(10 * (attempt + 1))
    sys.exit(f"conformance.py: {' '.join(command)} failed {attempts} times")


def fetch(args):
    os.makedirs(args.cache, exist_ok=True)
    for name, (url, ref, paths) in PINS.items():
        folder = os.path.join(args.cache, name)
        if not os.path.isdir(os.path.join(folder, ".git")):
            subprocess.check_call(["git", "init", "-q", folder])
            subprocess.check_call(["git", "-C", folder, "remote", "add", "origin", url])
        subprocess.check_call(["git", "-C", folder, "sparse-checkout", "set", *paths])
        git_retrying(["git", "-C", folder, "fetch", "-q", "--depth", "1", "--filter=blob:none", "origin", ref])
        git_retrying(["git", "-C", folder, "checkout", "-q", "FETCH_HEAD"])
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
    git_retrying(["git", "-C", folder, "fetch", "-q", f"--shallow-since={STL_SINCE}", "--filter=blob:none", "origin", "main"])
    # The commits that touch <yvals_core.h>, newest first. Listing them needs only trees, which the
    # blob-less fetch has; each <yvals_core.h> read below fetches one blob, so the walk stops at the
    # first match instead of fetching every version as "git log -G" does.
    touching = git_retrying(["git", "-C", folder, "log", "--format=%H", "FETCH_HEAD", "--", "stl/inc/yvals_core.h"]).split()
    commit = None
    newer = None
    for touch in touching:
        shown = git_retrying(["git", "-C", folder, "show", f"{touch}:stl/inc/yvals_core.h"])
        m = re.search(r"#define\s+_MSVC_STL_UPDATE\s+(\d+)L", shown)
        if m and m.group(1) == update:
            # (The newest commit with this update: just before the next commit that changed it.)
            commit = "FETCH_HEAD" if newer is None else f"{newer}^"
            break
        newer = touch
    if commit is None:
        sys.exit(f"conformance.py: no microsoft/STL commit since {STL_SINCE} has _MSVC_STL_UPDATE {update}")
    git_retrying(["git", "-C", folder, "checkout", "-q", commit])
    print(f"msvc-stl at {subprocess.run(['git', '-C', folder, 'rev-parse', 'HEAD'], capture_output=True, text=True).stdout.strip()} "
          f"(_MSVC_STL_UPDATE {update})")


CXX_STD = {"98": "199711L", "03": "199711L", "11": "201103L", "0x": "201103L", "14": "201402L", "1y": "201402L", "17": "201703L", "1z": "201703L",
           "20": "202002L", "2a": "202002L", "23": "202302L", "2b": "202302L", "26": "202400L", "2c": "202400L"}
C_STD = {"89": None, "90": None, "99": "199901L", "9x": "199901L", "11": "201112L", "1x": "201112L", "17": "201710L", "18": "201710L",
         "23": "202311L", "2x": "202311L", "2y": "202400L"}


# Warnings that are on in clang without a flag, or that its driver turns on: jcc-frontend starts with all of them off.
CLANG_DEFAULT_WARNINGS = [
    "-Wduplicate-decl-specifier", "-Wmicrosoft-mutable-reference", "-Winvalid-noreturn", "-Wswitch", "-Wnonnull",
    "-Wignored-pragmas", "-Wliteral-range", "-Wfree-nonheap-object", "-Wparentheses", "-Wno-logical-op-parentheses", "-Wno-bitwise-op-parentheses", "-Wvla-cxx-extension", "-Wincompatible-library-redeclaration", "-Wstring-plus-char", "-Warray-compare", "-Wparentheses-equality", "-Woverloaded-shift-op-parentheses", "-Wreorder", "-Wpointer-bool-conversion",
    "-Wundefined-bool-conversion", "-Wconstant-conversion", "-Wliteral-conversion", "-Wconstant-logical-operand",
    "-Wexceptions", "-Wint-to-pointer-cast", "-Wpointer-to-int-cast", "-Wunknown-attributes",
    "-Wcall-to-pure-virtual-from-ctor-dtor", "-Wnull-dereference", "-Wunsequenced", "-Wxor-used-as-pow",
    "-Wshift-count-negative", "-Wmemset-transposed-args", "-Wabsolute-value", "-Wvexing-parse",
    "-Wdefaulted-function-deleted", "-Wextra-qualification", "-Wmicrosoft-extra-qualification", "-Wmissing-declarations", "-Wdeprecated-volatile",
    "-Wbitwise-instead-of-logical", "-Wmicrosoft-unqualified-friend", "-Wdllexport-explicit-instantiation-decl", "-Wimplicit-const-int-float-conversion",
    "-Winline-namespace-reopened-noninline", "-Wextern-initializer", "-Wmain", "-Wunevaluated-expression",
    "-Wuser-defined-literals", "-Wexplicit-specialization-storage-class", "-Wwritable-strings", "-Wmain-return-type",
    "-Wempty-body", "-Wshift-count-overflow", "-Wdivision-by-zero", "-Warray-bounds", "-Wuninitialized", "-Wno-uninitialized-local", "-Wdangling", "-Wreturn-stack-address",
    "-Wsizeof-pointer-memaccess", "-Wsizeof-pointer-div", "-Wsizeof-array-argument", "-Wdynamic-class-memaccess", "-Wmismatched-new-delete", "-Wstring-plus-int",
    "-Wself-assign-field", "-Wlogical-not-parentheses", "-Wshift-op-parentheses", "-Wstring-compare", "-Wswitch-bool", "-Wformat-security", "-Wdelete-incomplete",
    "-Wbitfield-constant-conversion",
    "-Wextra-tokens", "-Wmultichar", "-Wdangling-else", "-Winvalid-pp-token", "-Wbackslash-newline-escape",
]


def run_defines(run):
    """The #define lines for what a RUN line defines with -D: `-DX`, `-DX=v`, and `-DX="a b"` (the shell takes the quotes off)."""
    out = ""
    for m in re.finditer(r"""\s-D\s*([^\s=]+)(?:=("[^"]*"|'[^']*'|\S*))?""", run):
        value = m.group(2)
        if value is not None and len(value) >= 2 and value[0] == value[-1] and value[0] in "\"'":
            value = value[1:-1]
        out += f"#define {m.group(1)} {value if value is not None else 1}\n"
    return out


def std_defines(run, cxx):
    """The `__cplusplus` or `__STDC_VERSION__` the RUN line's -std=<name> gives, as lines to add to
    the predefines (the defaults are C++20 and C17); nothing without a -std= we know."""
    m = re.search(r"-std=(?:gnu|c)(?:\+\+)?(\w+)" if cxx else r"-std=(?:gnu|c|iso)(\w+)", run)
    # (lit's "%std_cxx98-14" runs each of those standards: the newest of them here. One with no upper end, "%std_cxx20-",
    # includes our default.)
    ranged = None if m or not cxx else re.search(r"%std_cxx(?:\d+-)?(\d+)(?![-\d])", run)
    if not m and not ranged:
        return ""
    m = m or ranged
    table = CXX_STD if cxx else C_STD
    if m.group(1) not in table:
        return ""
    value = table[m.group(1)]
    name = "__cplusplus" if cxx else "__STDC_VERSION__"
    lines = f"#undef {name}\n" + (f"#define {name} {value}\n" if value else "")
    if cxx and value:
        # (What the frontend reads the standard from, as clang-cl defines it. clang has none before C++14: C++11 is read as that.)
        number = int(value.rstrip("L"))
        number = 201402 if number == 201103 else number
        lines += f"#undef _MSVC_LANG\n#define _MSVC_LANG {number}L\n"
        # (A C++20 language feature the predefines name, which the frontend has from that standard on.)
        if number < 202002:
            lines += "#undef __cpp_aggregate_paren_init\n#undef __cpp_char8_t\n#undef __cpp_concepts\n#undef __cpp_consteval\n#undef __cpp_constinit\n#undef __cpp_impl_coroutine\n"
        if int(value.rstrip("L")) < 201703:
            lines += "#undef __cpp_fold_expressions\n#undef __cpp_enumerator_attributes\n#undef __cpp_nontype_template_args\n"
    return lines


def write_job(folder, main, language, predefines_extra="", includes=(), embeds=(), library=False):
    predefines = open(os.path.join(SYSROOT, "predefines_cxx.h" if language == "c++" else "predefines_c.h")).read()
    # (Clang lets a -D give these two another value without a word.)
    for name in ("__GCC_CONSTRUCTIVE_SIZE", "__GCC_DESTRUCTIVE_SIZE"):
        if f"#define {name} " in predefines_extra:
            predefines = re.sub(rf"^#define {name} .*\n", "", predefines, flags=re.M)
    with open(os.path.join(folder, "predefines.h"), "w") as f:
        f.write(predefines + predefines_extra)
    lines = [f"cwd {os.path.dirname(main)}", f"main {main}"] + [f"I {i}" for i in includes] + [f"E {e}" for e in embeds]
    if library:  # (the small C++ library, for programs that are run)
        lines += [f"S {os.path.join(SYSROOT, 'include_cxx')}"]
    lines += [f"S {os.path.join(SYSROOT, 'include')}", f"predefines {os.path.join(folder, 'predefines.h')}", f"lang {language}"]
    with open(os.path.join(folder, "t.job"), "w") as f:
        f.write("\n".join(lines) + "\n")
    with open(os.path.join(folder, "t.list"), "w") as f:
        f.write(f"{os.path.join(folder, 't.job')}\t{os.path.join(folder, 'jcc')}\n")


def run_frontend(exe, folder, ir, check=False, warn_flags=()):
    """(status, stdout): status None when the frontend crashed or timed out. `check`: types every
    body, as --ir does, for the errors sema reports."""
    rc, out = sh([exe, "--jobs", "t.list"] + (["--check", *warn_flags] if check else ["--ir", "--no-debug-info", *warn_flags] if ir else []), folder)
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
    # (The Windows runtime's sized "operator delete" calls the one without a size, which may be the program's own.)
    for op in ("??3", "??_V"):
        if re.search(r'^define [^\n]*@"%s@YAXPEAX@Z"\(' % re.escape(op), text, re.M):
            forward = 'define weak void @"%s@YAXPEAX_K@Z"(ptr %%p, i64 %%n) {\n  call void @"%s@YAXPEAX@Z"(ptr %%p)\n  ret void\n}' % (op, op)
            text = re.sub(r'^declare [^\n]*@"%s@YAXPEAX_K@Z"\(ptr, i64\)[^\n]*$' % re.escape(op), lambda _: forward, text, flags=re.M)
    text = re.sub(r'%"[^"]*"|(?<![\w.$])c"[^"]*"|([@$])"([^"]*)"',
                  lambda m: m.group(0) if m.group(1) is None else m.group(1) + '"' + gen_ir_cases.host_name(m.group(2)) + '"', text)
    # (An operator delete the host has no such name for: a "new" whose constructor may throw calls it as the exception passes, which
    # clang leaves out where it sees that the constructor does not. A program that really deletes does not link for clang either.)
    text = re.sub(r'^declare dso_local void (@"\?\?(?:3|_V)[.]YA)', r"declare extern_weak void \1", text, flags=re.M)
    with open(target, "w", encoding="utf-8") as f:
        f.write(text)


# (The sysroot declares printf and the rest as functions, which the Windows C library has in a library of
# its own; its mathematics are in the C library itself.)
# The stack is Linux's 8 MB, not Windows' 1 MB: with 1 MB a deeply recursive program dies in both builds
# (and "passes"), or only in the one whose frames are larger.
WINDOWS_LINK = ["-llegacy_stdio_definitions", "-Wl,/STACK:8388608"]


# How long a program may run, in seconds. Generous: a busy CI machine runs a few at once, and our backend
# does not optimize yet, so a benchmark can take as long as LLVM's -O0 makes it (stepanov_v1p2 13 times what
# it takes at -O2).
PROGRAM_TIMEOUT = 400


def our_module(args, folder):
    """What to link as our program: the module our frontend wrote, or with --backend ours the object
    our backend makes of it. (name, "") or (None, why our backend does not compile it)."""
    if args.backend != "ours":
        return "jcc.ll", ""
    # (JCC_BACKEND_OPT turns the optimizer on here as it does in the shim: 1, or the optimizer's flags.)
    optimize = os.environ.get("JCC_BACKEND_OPT", "")
    flags = [] if optimize in ("", "0") else ["--opt"] + ([] if optimize == "1" else optimize.split())
    rc, out = sh([args.jcc_backend, "compile", *flags, "jcc.ll", "-o", "jcc.obj"], folder, 120)
    if rc == 0:
        return "jcc.obj", ""
    if rc != 1:
        return None, f"our backend crashed or ran out of time (exit {rc})\n{out[-600:]}"
    # (jcc.ll: not generated: <function>: <why>, with the function last, as the shim's log has it)
    m = re.match(r"jcc\.ll: not generated: (.*?): (.*)$", out.strip().splitlines()[-1] if out.strip() else "")
    return None, f"not generated: {m.group(2)}\nin {m.group(1)}" if m else out[-600:]


def windows_runtime_stubs(folder, module):
    """Off Windows, the files to link for what a module calls on the Windows runtime, which is not linked there."""
    with open(os.path.join(folder, module), encoding="utf-8", errors="replace") as f:
        if "@__std_terminate()" not in f.read():
            return []
    with open(os.path.join(folder, "terminate.c"), "w") as stub:  # (what a noexcept function calls)
        stub.write("#include <stdlib.h>\nvoid __std_terminate(void) { abort(); }\n")
    return ["terminate.c"]


def link_and_run(clang, folder, module, exe):
    if os.name == "nt":
        rc, out = sh([clang, "-w", "-O0", module, "-o", exe + ".exe", *WINDOWS_LINK], folder)
    else:
        retarget(os.path.join(folder, module), os.path.join(folder, exe + ".host.ll"))
        rc, out = sh([clang, "-w", "-no-pie", "-O0", exe + ".host.ll", *windows_runtime_stubs(folder, exe + ".host.ll"), "-o", exe, "-lm"], folder)
    if rc != 0:
        return "link", out[-1500:]
    rc, out = sh([os.path.join(folder, exe)], folder, PROGRAM_TIMEOUT)
    if rc != 0:
        return "run", f"exit {rc}\n{out[-800:]}"
    return "pass", ""


def compile_and_run(clang, folder, module, exe, level="-O0"):
    """(status, exit status and output): status "pass" when the program ran (whatever it exited with)."""
    if os.name == "nt":
        rc, out = sh([clang, "-w", level, module, "-o", exe + ".exe", *WINDOWS_LINK], folder)
    else:
        retarget(os.path.join(folder, module), os.path.join(folder, exe + ".host.ll"))
        rc, out = sh([clang, "-w", "-no-pie", level, exe + ".host.ll", *windows_runtime_stubs(folder, exe + ".host.ll"), "-o", exe, "-lm"], folder)
    if rc != 0:
        return "link", out[-1500:]
    rc, out = sh([os.path.join(folder, exe)], folder, PROGRAM_TIMEOUT)
    if rc is None:
        return "run", "timed out"
    return "pass", f"exit {rc}\n{out}"


def clang_headers(clang):
    """The folder of the reference compiler's own headers (its intrinsics), which -nostdinc leaves out."""
    return os.path.join(sh([clang, "-print-resource-dir"], HERE)[1].strip(), "include")


def single_source_includes(args, path):
    """The folders a SingleSource program's headers are in: its own, and those its CMakeLists.txt adds to them."""
    root = os.path.join(args.cache, SINGLE_SOURCE)
    return [os.path.dirname(path), os.path.join(root, "Benchmarks", "Polybench", "utilities"), os.path.join(root, "UnitTests", "Vector")]


# Programs whose output says nothing about the compiler.
SINGLE_SOURCE_NOT_COUNTED = {
    "CodeGenCXX/reinterpret-cast.cpp": "needs an 8-byte long (REQUIRES: LP64): clang for Windows rejects a std::nullptr_t read as one of 4 bytes",
    "Benchmarks/Misc/flops.c": "not a test of the compiler: it runs as many loops as fit in a time, and prints the sign of a rounding error",
    "UnitTests/Integer/sign.c": "not a test of the compiler: with no argument it uses a number (num) that it never sets, and what it prints is computed from it",
    "UnitTests/Integer/trunc.c": "not a test of the compiler: with no argument it uses a number (num) that it never sets, and what it prints is computed from it",
}


def single_source_defines(path):
    """The macros a Polybench program is built with: those its own CMakeLists.txt gives (not all turn FMA off)."""
    listing = os.path.join(os.path.dirname(path), "CMakeLists.txt")
    if "Benchmarks/Polybench/" not in path.replace(os.sep, "/") or not os.path.exists(listing):
        return []
    with open(listing, encoding="utf-8", errors="replace") as f:
        return sorted(set(re.findall(r"-D((?:FMA_DISABLED|POLYBENCH_DUMP_ARRAYS|FP_ABSTOLERANCE)(?:=[\w.+-]+)?)", f.read())))


def run_single_source_test(args, path):
    reason = SINGLE_SOURCE_NOT_COUNTED.get(os.path.relpath(path, os.path.join(args.cache, SINGLE_SOURCE)).replace(os.sep, "/"))
    if reason:
        return "not-counted", reason
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"),
                   "-idirafter", clang_headers(args.clang), *[f"-I{i}" for i in single_source_includes(args, path)], *TORTURE_FLAGS, "-O0", "-S", "-emit-llvm", "-fno-builtin", "-ffp-contract=off", "-o", "ref.ll", "-x", "c", "-std=gnu17",
                   *[f"-D{d}" for d in single_source_defines(path)], path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        # (The benchmarks run for long unoptimised: both programs are optimised alike.)
        level = "-O2" if "Benchmarks/" in path.replace(os.sep, "/") else "-O0"
        status, expected = compile_and_run(args.clang, folder, "ref.ll", "ref", level)
        if status != "pass":
            return "not-counted", f"clang's program: {status} {expected[-800:]}"
        defines = "".join("#define {} {}\n".format(*(d.split("=") + ["1"])[:2]) for d in single_source_defines(path))
        write_job(folder, path, "c", defines, includes=single_source_includes(args, path))
        with open(os.path.join(folder, "t.job"), "a") as f:  # (the intrinsics' headers, after the sysroot's)
            f.write(f"S {os.path.join(args.cache, 'llvm-project', 'clang', 'lib', 'Headers')}\n")
        rc, out = run_frontend(args.jcc_frontend, folder, ir=True, warn_flags=TORTURE_OFF)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        if errors:
            return "error", "\n".join(errors)[:800]
        counts = re.search(r"functions (\d+) generated (\d+)", out)
        if counts and counts.group(1) != counts.group(2):
            return "not-generated", not_generated_reasons(folder)
        module, why = our_module(args, folder)
        if not module:
            return "llvm", why
        status, got = compile_and_run(args.clang, folder, module, "jcc", level)
        if status != "pass":
            return status, got
        if got != expected:
            first = next((i for i, (a, b) in enumerate(zip(got.splitlines(), expected.splitlines())) if a != b), None)
            where = f"line {first + 1}: got {got.splitlines()[first]!r}, expected {expected.splitlines()[first]!r}" if first is not None else "output lengths differ"
            return "output", where[:800]
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def multi_source_files(folder_path):
    """The source files of the program in `folder_path`: the ones llvm_multisource(name files...) lists, which may be
    in another folder, or else every file beside the CMakeLists.txt."""
    cmake = open(os.path.join(folder_path, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
    m = re.search(r"llvm_multisource\(\s*[^\s)]+\s+([^)]*)\)", cmake)
    listed = [w for w in (m.group(1).split() if m else []) if not w.startswith("$")]
    if listed:
        return [os.path.normpath(os.path.join(folder_path, w)) for w in listed]
    return [os.path.join(folder_path, n) for n in sorted(os.listdir(folder_path)) if n.endswith((".c", ".cpp", ".cc", ".C", ".f", ".f90", ".m"))]


def multi_source_programs(root):
    """The programs of MultiSource/Benchmarks written only in C: the folders whose CMakeLists.txt makes
    one program of all the .c files beside it (llvm_multisource)."""
    programs = []
    for folder, _, names in os.walk(root):
        if "CMakeLists.txt" not in names:
            continue
        cmake = open(os.path.join(folder, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
        sources = multi_source_files(folder) if "llvm_multisource" in cmake else []
        if sources and all(n.endswith(".c") for n in sources):
            programs.append(os.path.relpath(folder, root).replace(os.sep, "/"))
    return sorted(programs)


def multi_source_cxx_programs(root):
    """The C++ programs of MultiSource/Benchmarks: folders whose llvm_multisource sources are all C++ files."""
    programs = []
    for folder, _, names in os.walk(root):
        if "CMakeLists.txt" not in names:
            continue
        cmake = open(os.path.join(folder, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
        sources = multi_source_files(folder) if "llvm_multisource" in cmake else []
        if sources and all(n.endswith((".cpp", ".cc", ".cxx", ".C")) for n in sources):
            programs.append(os.path.relpath(folder, root).replace(os.sep, "/"))
    return sorted(programs)


def host_cxx_search(clang):
    """The folders clang++ searches for system headers on this machine (libstdc++'s among them)."""
    rc, out = sh([clang + "++" if not clang.endswith("++") else clang, "-E", "-v", "-x", "c++", os.devnull], os.getcwd())
    found = out.split("#include <...> search starts here:")[-1].split("End of search list.")[0]
    return [os.path.normpath(line.strip()) for line in found.splitlines() if line.strip()]


def run_multi_source_cxx_test(args, folder_path):
    """Every C++ file of the program goes through the frontend to IR against the host's libstdc++: no error, and
    every function generated. (A file clang++ itself rejects is not counted. Not run: our IR is MSVC's ABI.)"""
    cxx = os.environ.get("CXX", "clang++")
    cmake = open(os.path.join(folder_path, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
    m = re.search(r"CMAKE_CXX_STANDARD\s+(\d+)", cmake)
    standard = f"gnu++{m.group(1)}" if m else "gnu++17"
    defines, includes = multi_source_flags(folder_path)
    problems = []
    for path in multi_source_files(folder_path):
        name = os.path.basename(path)
        folder = tempfile.mkdtemp(prefix="uc-conf-")
        try:
            with open(os.path.join(folder, "defs.h"), "w") as f:
                f.write(defines)
            rc, out = sh([cxx, f"-std={standard}", "-w", "-fsyntax-only", "-include", "defs.h", *[a for i in [folder_path, *includes] for a in ("-I", i)], path], folder)
            if rc != 0:
                return "not-counted", f"clang++: {name}: " + out[-400:]
            rc, predefined = sh([cxx, f"-std={standard}", "-dM", "-E", "-x", "c++", os.devnull], folder)
            # (Our data model is the Windows one: a long is 32 bits, so the host's 64-bit "long" size types are "long long".)
            predefined = re.sub(r"^(#define __(?:SIZE|PTRDIFF|INTPTR|UINTPTR)_TYPE__ )(unsigned )?long( unsigned)?( int)?$",
                                lambda m: m.group(1) + ("unsigned long long" if (m.group(2) or m.group(3)) else "long long"), predefined, flags=re.M)
            with open(os.path.join(folder, "predefines.h"), "w") as f:
                f.write(predefined + "\n#define _CPPRTTI 1\n" + defines)
            lines = [f"cwd {folder_path}", f"main {path}", f"I {folder_path}"] + [f"I {i}" for i in includes]
            lines += [f"S {d}" for d in host_cxx_search(cxx)] + [f"predefines {os.path.join(folder, 'predefines.h')}", "lang c++"]
            with open(os.path.join(folder, "t.job"), "w") as f:
                f.write("\n".join(lines) + "\n")
            with open(os.path.join(folder, "t.list"), "w") as f:
                f.write(f"{os.path.join(folder, 't.job')}\t{os.path.join(folder, 'jcc')}\n")
            rc, out = run_frontend(args.jcc_frontend, folder, ir=True)
            if rc is None:
                return "crash", f"{name}: {out[-600:]}"
            errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
            if errors:
                problems.append(("error", f"{name}: " + "; ".join(errors)[:600]))
                continue
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if counts and counts.group(1) != counts.group(2):
                problems.append(("not-generated", f"{name}: " + not_generated_reasons(folder)[:600]))
        finally:
            shutil.rmtree(folder, ignore_errors=True)
    if problems:
        return problems[0][0], "\n".join(d for _, d in problems)[:1500]
    return "pass", ""


def multi_source_flags(folder_path):
    """(definitions as #define lines, include folders) of the -D and -I flags the program's CMakeLists.txt compiles with."""
    cmake = open(os.path.join(folder_path, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
    defines, includes = "", []
    for m in re.finditer(r'-D(\w+)(?:=("[^"]*"|[^\s)]*))?', "\n".join(l for l in cmake.splitlines() if re.search(r"CFLAGS|CPPFLAGS|add_definitions", l))):
        value = m.group(2)
        defines += f"#define {m.group(1)} {value if value is not None and value != '' else '1'}\n" if value != '' or m.group(2) is None else f"#define {m.group(1)}\n"
    for m in re.finditer(r"-I\$\{CMAKE_CURRENT_SOURCE_DIR\}/?([^\s)]*)", cmake):
        includes.append(os.path.normpath(os.path.join(folder_path, m.group(1))))
    return defines, includes


def multi_source_run_options(folder_path):
    """(arguments, stdin file or None) of the program's RUN_OPTIONS in its CMakeLists.txt, with the ${NAME}s of the
    set(NAME ...) lines filled in (the last one wins: the small size of an if/else on LARGE_PROBLEM_SIZE)."""
    cmake = open(os.path.join(folder_path, "CMakeLists.txt"), encoding="utf-8", errors="replace").read()
    values = {m.group(1): m.group(2).strip() for m in re.finditer(r"set\((\w+)\s+([^)]*)\)", cmake)}
    m = re.search(r"set\(RUN_OPTIONS\s+([^)]*)\)", cmake)
    words = re.sub(r"\$\{(\w+)\}", lambda v: values.get(v.group(1), ""), m.group(1) if m else "").split()
    stdin = None
    arguments = []
    i = 0
    while i < len(words):
        if words[i] == "<" and i + 1 < len(words):
            stdin = os.path.join(folder_path, words[i + 1])
            i += 2
            continue
        arguments.append(words[i].strip('"'))
        i += 1
    return arguments, stdin


def link_many_and_run(clang, folder, modules, exe, arguments, stdin, level="-O0"):
    """(status, exit status and output) of the program the modules (.ll files) make, run in `folder`."""
    if os.name == "nt":
        rc, out = sh([clang, "-w", level, *modules, "-o", exe + ".exe", *WINDOWS_LINK], folder)
    else:
        hosted = []
        for module in modules:
            if not module.endswith(".ll"):
                hosted.append(module)
                continue
            retarget(os.path.join(folder, module), os.path.join(folder, module + ".host.ll"))
            hosted.append(module + ".host.ll")
        rc, out = sh([clang, "-w", "-no-pie", level, *hosted, "-o", exe, "-lm"], folder)
    if rc != 0:
        return "link", out[-1500:]
    try:
        r = subprocess.run([os.path.join(folder, exe), *arguments], cwd=folder, capture_output=True, timeout=90,
                           stdin=open(stdin, "rb") if stdin else subprocess.DEVNULL)
    except subprocess.TimeoutExpired:
        return "run", "timed out"
    # (The program's name, which some print, is the same for both.)
    return "pass", f"exit {r.returncode}\n" + (r.stdout + r.stderr).decode("utf-8", errors="replace").replace(os.path.join(folder, exe), "PROGRAM")


def run_multi_source_test(args, folder_path):
    """Every .c file of the program goes through the frontend to IR (no error, nothing left ungenerated), the
    files are linked and the program run with its RUN_OPTIONS: its output and exit status are the reference's, the
    same files compiled by clang (or the suite's recorded output). A program clang's build of cannot be run
    (no input, a link error, a crash) passes on reaching IR alone."""
    timed = os.path.basename(folder_path) in MULTI_SOURCE_TIMED
    sources = multi_source_files(folder_path)
    problems = []
    defines, includes = multi_source_flags(folder_path)
    work = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        with open(os.path.join(work, "defs.h"), "w") as f:
            f.write(defines)
        # (Data files the program reads, beside it as it runs.)
        for name in os.listdir(folder_path):
            if not name.endswith((".c", ".h", ".txt", ".reference_output")) and os.path.isfile(os.path.join(folder_path, name)):
                shutil.copy(os.path.join(folder_path, name), work)
        reference, ours = [], []
        for number, path in enumerate(sources):
            name = os.path.basename(path)
            # (A program clang itself rejects with our small C library has no reference: not counted.)
            rc, out = sh([args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"), "-include", "defs.h",
                          *[a for i in [folder_path, *includes] for a in ("-I", i)], "-w", "-Wno-error", "-Wno-implicit-function-declaration", "-Wno-implicit-int",
                          "-Wno-int-conversion", "-Wno-incompatible-function-pointer-types", "-ffp-contract=off", "-O0", "-S", "-emit-llvm", "-fno-builtin", "-x", "c", "-std=gnu17",
                          "-o", f"ref{number}.ll", path], work)
            if rc != 0:
                return "not-counted", f"clang: {name}: " + out[-400:]
            reference.append(f"ref{number}.ll")
            folder = os.path.join(work, f"f{number}")
            os.mkdir(folder)
            shutil.copy(os.path.join(work, "defs.h"), folder)
            write_job(folder, path, "c", predefines_extra="\n" + defines, includes=[folder_path, *includes])
            rc, out = run_frontend(args.jcc_frontend, folder, ir=True, warn_flags=TORTURE_OFF)
            if rc is None:
                return "crash", f"{name}: {out[-600:]}"
            errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
            if errors:
                problems.append(("error", f"{name}: " + "; ".join(errors)[:600]))
                continue
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if counts and counts.group(1) != counts.group(2):
                problems.append(("not-generated", f"{name}: " + not_generated_reasons(folder)[:600]))
                continue
            shutil.copy(os.path.join(folder, "jcc.ll"), os.path.join(work, f"jcc{number}.ll"))
            ours.append(f"jcc{number}.ll")
        if problems:
            return problems[0][0], "\n".join(d for _, d in problems)[:1500]
        if timed:
            return "pass", "ir-only: timing"
        arguments, stdin = multi_source_run_options(folder_path)
        if stdin and not os.path.exists(stdin):
            return "pass", "ir-only: no input"
        status, expected = link_many_and_run(args.clang, work, reference, "ref", arguments, stdin, "-O0")
        if status != "pass" or not expected.startswith("exit 0\n"):
            return "pass", f"ir-only: clang's program: {status} {expected[:200]}"
        status, got = link_many_and_run(args.clang, work, ours, "jcc", arguments, stdin, "-O0")
        if status != "pass":
            return status, got
        reference_output = os.path.join(folder_path, os.path.basename(folder_path) + ".reference_output")
        if got != expected and os.path.exists(reference_output):
            # (clang's own program may be the one that is off: the suite's recorded output is the other reference.)
            recorded = open(reference_output, encoding="utf-8", errors="replace").read()
            lines = got.split("\n", 1)[1].splitlines() if got.startswith("exit 0\n") else None
            if lines and lines == recorded.splitlines()[:len(lines)]:
                return "pass", ""
        if got != expected:
            first = next((i for i, (x, y) in enumerate(zip(got.splitlines(), expected.splitlines())) if x != y), None)
            where = f"line {first + 1}: got {got.splitlines()[first]!r}, expected {expected.splitlines()[first]!r}" if first is not None else "output lengths differ"
            return "output", where[:800]
        return "pass", ""
    finally:
        shutil.rmtree(work, ignore_errors=True)


def not_generated_reasons(folder):
    text = open(os.path.join(folder, "jcc.ll"), encoding="utf-8", errors="replace").read()
    return "\n".join(re.findall(r"^; not generated: [^:]*: (.*)$", text, re.M))


def asks_to_wrap(path):
    """Whether a program's dg-options have -fwrapv: its sums overflow, and an optimizer must not take them for sums that do not."""
    with open(path, encoding="utf-8", errors="replace") as source:
        return bool(re.search(r"dg-(?:additional-)?options[^\n]*-fwrapv", source.read()))


def let_integers_wrap(module):
    """Makes of a module what -fwrapv does (our frontend does not know the flag): no sum in it says that it does not overflow."""
    with open(module, encoding="utf-8", errors="surrogateescape") as f:
        text = f.read()
    with open(module, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
        f.write(re.sub(r"^(\s+\S+ = (?:add|sub|mul|shl)(?: nuw)?) nsw ", r"\1 ", text, flags=re.M))


def torture_tests(cache):
    """The programs of the torture tests. In builtins/, "x-lib.c" is part of the program "x.c" and lib/ part of every
    one, as its builtins.exp says."""
    root = os.path.join(cache, TORTURE)
    found = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/") for f, _, names in os.walk(root) for n in names if n.endswith(".c"))
    return [t for t in found if not t.startswith("builtins/lib/") and not (t.startswith("builtins/") and t.endswith("-lib.c"))]


def run_torture_files_test(args, sources):
    """A torture program of several files: each is compiled by clang for the reference and by us, and they are linked."""
    work = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        reference, ours = [], []
        for number, path in enumerate(sources):
            command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"),
                       *TORTURE_FLAGS, "-O0", "-S", "-emit-llvm", "-fno-builtin", "-o", f"ref{number}.ll", "-x", "c", "-std=gnu17", path]
            rc, out = sh(command, work)
            if rc != 0:
                return "not-counted", "clang: " + out[-800:]
            reference.append(f"ref{number}.ll")
        status, detail = link_many_and_run(args.clang, work, reference, "ref", [], None)
        if status != "pass" or not detail.startswith("exit 0\n"):
            return "not-counted", f"clang's program: {status} {detail[:800]}"
        for number, path in enumerate(sources):
            folder = os.path.join(work, f"f{number}")
            os.mkdir(folder)
            write_job(folder, path, "c")
            rc, out = run_frontend(args.jcc_frontend, folder, ir=True, warn_flags=TORTURE_OFF)
            if rc is None:
                return "crash", out[-800:]
            errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
            if errors:
                return "error", "\n".join(errors)[:800]
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if counts and counts.group(1) != counts.group(2):
                return "not-generated", not_generated_reasons(folder)
            module, why = our_module(args, folder)
            if not module:
                return "llvm", why
            shutil.copy(os.path.join(folder, module), os.path.join(work, f"jcc{number}{os.path.splitext(module)[1]}"))
            ours.append(f"jcc{number}{os.path.splitext(module)[1]}")
        status, detail = link_many_and_run(args.clang, work, ours, "jcc", [], None)
        if status != "pass":
            return status, detail
        return ("pass", "") if detail.startswith("exit 0\n") else ("run", detail[:800])
    finally:
        shutil.rmtree(work, ignore_errors=True)


def run_torture_test(args, path):
    builtins = os.path.dirname(path)
    if os.path.basename(builtins) == "builtins":
        return run_torture_files_test(args, [path, path[:-2] + "-lib.c", os.path.join(builtins, "lib", "main.c")])
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"),
                   *TORTURE_FLAGS, "-O0", "-S", "-emit-llvm", "-fno-builtin", "-o", "ref.ll", "-x", "c", "-std=gnu17", path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        status, detail = link_and_run(args.clang, folder, "ref.ll", "ref")
        if status != "pass":
            # (Off Windows the program reads its variable arguments as Windows lays them out, from a host that does not.)
            with open(path, encoding="utf-8", errors="replace") as source:
                if status == "run" and os.name != "nt" and "va_start" in source.read():
                    return "not-counted", "needs Windows to run: it reads variable arguments, which are laid out differently here"
            return "not-counted", f"clang's program: {status} {detail}"
        write_job(folder, path, "c")
        rc, out = run_frontend(args.jcc_frontend, folder, ir=True, warn_flags=TORTURE_OFF)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        if errors:
            return "error", "\n".join(errors)[:800]
        counts = re.search(r"functions (\d+) generated (\d+)", out)
        if counts and counts.group(1) != counts.group(2):
            return "not-generated", not_generated_reasons(folder)
        if asks_to_wrap(path):
            let_integers_wrap(os.path.join(folder, "jcc.ll"))
        module, why = our_module(args, folder)
        if not module:
            return "llvm", why
        status, detail = link_and_run(args.clang, folder, module, "jcc")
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


DIRECTIVE = re.compile(r"\b([\w-]+?)-(error|warning|note|remark)(-re)?(?:@([+-]?\d+|\*|[\w./-]+:\d+|[\w./-]+:\*))?\s*([1-9]\d*-\d+|\d+\+?|\+)?\s*\{\{")  # ("10-11": given, at least ten times)


CHECKED = ("error", "warning")  # notes and wording are not compared yet


# A comment, or what may hold "//" and is none: a raw string, a string, a number with digit separators, a character.
COMMENT_OR_LITERAL = re.compile(r'R"([^()\\\s]{0,16})\(.*?\)\1"|(//(?:[^\n]*\\[ \t\r]*\n)*[^\n]*|/\*.*?(?:\*/|\Z))'
                                r'|"(?:\\.|[^"\\\n])*"|\b\d[\w\'.]*|\'(?:\\.|[^\'\\\n])*\'', re.S)


def comment_lines(text):
    """{line: the first line of its comment} for the later lines of a comment that a backslash at a line's end runs through.
    clang joins those lines before it reads the directives, and every one of them counts as given on the first."""
    found = {}
    for m in COMMENT_OR_LITERAL.finditer(text):
        comment = m.group(2)
        if comment and re.search(r"\\[ \t\r]*\n", comment):
            first = text.count("\n", 0, m.start()) + 1
            found.update((line, first) for line in range(first + 1, first + comment.count("\n") + 1))
    return found


def expected_diagnostics(text, prefixes, skipped=frozenset()):
    """({(severity, line of the main file): count}, whether some are expected in another file or anywhere).
    `skipped`: the lines of blocks this run does not compile, whose comments clang does not read."""
    found, elsewhere = collections.Counter(), False
    joined = comment_lines(text)
    for number, line in enumerate(text.splitlines(), 1):
        if number in skipped:
            continue
        number = joined.get(number, number)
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


def labelled_diagnostics(text, prefixes):
    """{(severity, line of the main file)} of what is expected at a label, "expected-error@#CALL {{...}}", which stands in a comment on
    the line it is given on. One of these is not missed where we do not give it, but it is not unexpected where we do."""
    joined = comment_lines(text)
    labels = {m.group(1): joined.get(number, number) for number, line in enumerate(text.splitlines(), 1) for m in re.finditer(r"//.*?(?<!@)#([\w.-]+)", line)}
    found = {(m.group(2), labels[m.group(3)]) for m in re.finditer(r"([\w-]+?)-(error|warning)(?:-re)?@#([\w.-]+)", text)
             if m.group(1) in prefixes and m.group(3) in labels}
    # "expected-error 0-1 {{...}}": may be given here, and need not be.
    for number, line in enumerate(text.splitlines(), 1):
        found.update((m.group(2), joined.get(number, number)) for m in re.finditer(r"\b([\w-]+?)-(error|warning)(?:-re)?\s+0-\d+\s*\{\{", line) if m.group(1) in prefixes)
    return found


CONDITIONAL = re.compile(r"\s*(?:#|%:)\s*(if|ifdef|ifndef|elif|elifdef|elifndef|else|endif)\b")
PP_DIRECTIVE = re.compile(r"\s*(?:#|%:)\s*(?!error\b|warning\b|pragma\b|embed\b)")


def marked_blocks(lines):
    """The file's directives alone, twice, with a mark at the start of each conditional block: "#error" for our frontend and
    "uc_block_N" for clang -E; and {mark's line: the block's lines}."""
    ours, clangs, blocks, block, depth, continued = [], [], {}, None, 0, False
    for number, line in enumerate(lines, 1):
        m = CONDITIONAL.match(line)
        if m and not continued:
            depth += 1 if m.group(1).startswith("if") else -1 if m.group(1) == "endif" else 0
            block = None
        directive = continued or bool(PP_DIRECTIVE.match(line))
        marked = not directive and depth > 0 and block is None
        if marked:
            block = number
            blocks[number] = []
        ours.append(line if directive else "#error" if marked else "")
        clangs.append(line if directive else f"uc_block_{number}" if marked else "")
        if block is not None:
            blocks[block].append(number)
        continued = directive and line.endswith("\\")
    return ours, clangs, blocks


def skipped_lines(args, folder, path, text, run, cxx, extra, includes):
    """The numbers of the lines in #if blocks that the job in `folder` does not compile, by the host's clang and by our
    frontend both. Each is given a copy of the file with its directives alone and a mark in each block, and says which
    marks it reads. Where the two differ it is not known (None) which are skipped, and the difference is printed: it may be an
    error of our preprocessor, which must not hide what the block expects. Without a clang it is not known either."""
    lines = text.splitlines()
    # (A run that includes the file ahead of itself reads it twice, each time with other blocks; one for 32-bit x86 reads
    # blocks that the target we compile for does not.)
    if not (args.clang and shutil.which(args.clang)) or "-include" in run or re.search(r"-triple[\s=]+i\d86", run) or \
            not any(CONDITIONAL.match(line) for line in lines):
        return None
    ours, clangs, blocks = marked_blocks(lines)
    if not blocks:
        return frozenset()
    end = len(lines) + 1
    copied = os.path.join(folder, os.path.basename(path))
    with open(copied, "w", encoding="utf-8") as f:
        f.write("\n".join(ours) + "\n#error\n")
    job = os.path.join(folder, "t.job")
    kept = open(job).read()
    with open(job, "w") as f:
        f.write(kept.replace(f"\nmain {path}\n", f"\nmain {copied}\n"))
    _, out = run_frontend(args.jcc_frontend, folder, ir=False)
    with open(job, "w") as f:
        f.write(kept)
    our_marks = {int(m.group(1)) for m in re.finditer(r"^\s*error .*?\((\d+)\): #error", out, re.M)}
    with open(copied, "w", encoding="utf-8") as f:
        f.write("\n".join(clangs) + f"\nuc_block_{end}\n")
    with open(os.path.join(folder, "defs.h"), "w") as f:
        f.write(extra)
    std = re.search(r"\s(-std=\S+)", run)
    command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"), "-E", "-P", "-w",
               "-x", "c++" if cxx else "c", std.group(1) if std else "-std=c++20" if cxx else "-std=c17", "-include", "defs.h"]
    command += [f"-I{i}" for i in includes] + [f for f in re.findall(r"\s(-f[\w-]+(?:=\S+)?)", run) if f != "-fsyntax-only"]
    _, out = sh([*command, copied], folder)
    clang_marks = {int(n) for n in re.findall(r"\buc_block_(\d+)\b", out)}
    if end not in our_marks or end not in clang_marks:
        return None  # (a copy that was not read to its end: every comment is looked for)
    if our_marks != clang_marks:
        print(f"{os.path.relpath(path, os.path.join(args.cache, CLANG_TEST))}: #if blocks at lines {sorted(our_marks - clang_marks)} are read by us "
              f"and not by clang, {sorted(clang_marks - our_marks)} by clang and not by us", file=sys.stderr)
        return None
    return frozenset(n for first, numbers in blocks.items() if first not in our_marks for n in numbers)


def compiles_nothing(text, skipped):
    """Whether every line outside the `skipped` ones is empty, a comment or a directive."""
    kept = "\n".join("" if n in skipped else line for n, line in enumerate(text.splitlines(), 1))
    kept = re.sub(r"/\*.*?\*/|//[^\n]*", "", kept, flags=re.S)
    return not re.search(r"^\s*[^\s#%]", re.sub(r"\\\n", " ", kept), re.M)


# A test only for a host we do not run on ("REQUIRES: system-zos").
OTHER_HOST = re.compile(r"REQUIRES:.*\bsystem-(?!windows|linux)\w+")

# clang's tests that clang itself rejects for x86_64-pc-windows-msvc, whatever they are tested for: a bit-field wider than its type, or
# an operator new whose size is an unsigned int or long and not the target's size_t, or sizes and names of 32-bit Windows or of Linux.
OTHER_ABI = {
    "CodeGenCXX/bitfield-layout.cpp", "CodeGenCXX/no-unique-address.cpp", "CodeGenCXX/pr54845.cpp", "CodeGenCoroutines/coro-alloc.cpp",
    "CodeGenCXX/DynArrayInit.cpp", "SemaCXX/warn-new-overaligned-2.cpp", "SemaCXX/warn-new-overaligned-3.cpp",
    "SemaCXX/funcdname.cpp", "SemaCXX/has_unique_object_reps_member_ptr.cpp", "SemaCXX/has_unique_object_reps_no_unique_addr.cpp", "SemaCXX/vtordisp-mode.cpp",
}

# clang's tests that are not counted as valid programs for another reason, each with it. (Their expected errors still are looked at.)
NOT_COUNTED = {
    "SemaCXX/warn-unused-local-typedef-x86asm.cpp": "MS inline assembly in braces, which is not compiled (x64 MSVC has none): it checks a warning only",
    "CodeGen/attr-function-return.c": "__attribute__((function_return)), the return thunks of Linux's kernel, which are not generated",
    "CodeGen/builtin-function-start.cpp": "__builtin_function_start, which is for -fsanitize=cfi, which we do not compile",
    "CodeGen/pgo-cold-function-coverage.c": "a file made of parts by split-file, which is no program as it stands",
    "CodeGen/sanitize-ignorelist-mainfile.c": "a file made of parts by split-file, which is no program as it stands",
    "CodeGenCXX/ubsan-bitfields.cpp": "a bool bit-field of 16 bits: clang rejects it for Windows",
    "CodeGenCXX/ubsan-new-checks.cpp": "\"operator new\" of an unsigned long, which is no size_t on Windows: clang rejects it",
    "CodeGenCXX/reinterpret-cast.cpp": "needs an 8-byte long (REQUIRES: LP64): clang for Windows rejects a std::nullptr_t read as one of 4 bytes",
    "Layout/no-unique-address.cpp": "a Linux target's sizes: [[no_unique_address]] is ignored for Windows, where clang says its static_asserts are false too",
    "CodeGenCXX/sanitize-dtor-zero-size-field.cpp": "sizes of a Linux target with [[no_unique_address]]: clang says its static_asserts are false for Windows too",
    "Preprocessor/cxx_true.cpp": "a file for the preprocessor alone (-E): what it leaves is no C++, which clang says too",
    "Parser/if-scope-c90.c": "needs -std=c90, a mode clang-cl does not have",
    # "__assume(a != 0)" with no semicolon under _MSC_VER: clang-cl says "expected ';' after expression".
    "CodeGen/builtin-assume.c": "clang-cl rejects it",
    # Its only "expected-no-diagnostics" is in a comment inside "#ifdef _MSC_VER"; the error it expects is one we give.
    "SemaCXX/builtins.cpp": "it expects an error for Windows too",
    # Its "expected-no-diagnostics" is for C++98; from C++11 on it expects an error for a deleted copy constructor, which is one we give.
    "SemaCXX/zero-length-arrays.cpp": "it expects an error in C++11 and later",
    "CodeGen/char-literal.c": "L'\\U0010F00B' needs a wchar_t of 32 bits (its targets are i386 and x86_64 Unix): clang refuses it for Windows",
    "SemaCXX/align-x86.cpp": "alignments of 32-bit macOS: clang says its static_asserts are false for Windows too",
    "SemaCXX/source_location.cpp": "without -fms-compatibility, which this compiler always has, __FUNCTION__ is the name alone: its other runs compile",
    "SemaCXX/align-x86-abi7.cpp": "an enumeration's alignment for macOS: 4 for Windows, where clang says its static_assert is false too",
    "Sema/align-x86-abi7.c": "an enumeration's alignment for macOS: 4 for Windows, where clang says its static_asserts are false too",
    "CXX/special/class.copy/p12-0x.cpp": "a second run with -fclang-abi-compat=14, which this compiler does not have: its static_asserts are of Clang 14's answers",
    "CXX/special/class.copy/p25-0x.cpp": "a second run with -fclang-abi-compat=14, which this compiler does not have: its static_asserts are of Clang 14's answers",
    "C/C99/n590.c": "\"#include __FILE__\" of a path with a backslash, which is written twice in the string: only Windows opens that",
    "CodeGen/target-builtin-noerror.c": "includes a header of clang's own that Windows's folders do not have, written for Linux",
    "CodeGenCXX/unknown-anytype.cpp": "__unknown_anytype, a type for debuggers behind -funknown-anytype",
    "Misc/remap-file.c": "no C: -remap-file puts another file in its place",
    "CodeGenCXX/vtable-debug-info.cpp": "it says #error itself: clang rejects it, as the test expects it to fail",
    "Frontend/sarif-diagnostics.cpp": "clang rejects it: the test is of how it prints the errors",
    "PCH/pch-dir.c": "clang rejects it without the precompiled header another run makes",
    "CodeGen/kcfi.c": "clang rejects it without -fsanitize=kcfi: it says #error itself",
    "CodeGen/kcfi-normalize.c": "clang rejects it without -fsanitize=kcfi: it says #error itself",
}

# (What a RUN line asks for that we do not have: another language or target, Apple's blocks and clang's other
# extensions off by default, and runs that do something else than compile.)
UNSUPPORTED_MODE = re.compile(r"-x\s*(objective|cl|cuda|hip|hlsl)|-fobjc|-cl-std|-fopenmp|-fsycl|-fcuda|-emit-|-ast-|-fmodules|-triple\s+(?!x86_64|i[3-6]86)"
                              r"|-funknown-anytype|-f(no-)?char8_t|-code-completion-at|\s-fixit\b")
# (Modules made by another run and Apple's frameworks. A test of errors may hold without them, so those are still run.)
NEEDS_ANOTHER_RUN = re.compile(r"-fprebuilt-module-path|-fmodule-file=|\s-F\s*%S")


def preprocesses_only(run):
    """Whether the RUN line stops after preprocessing ("-E", "-Eonly"): what the parser says of the file is not clang's concern."""
    return re.search(r"\s-E(only)?(?=\s|$)", run) is not None


def error_lines_of(output, run):
    """The error lines the frontend printed, without the parser's ("expected ..., at: [tok]") for a run that only preprocesses."""
    errors = [line.strip() for line in output.splitlines() if line.strip().startswith("error ")]
    return [e for e in errors if ", at: " not in e] if preprocesses_only(run) else errors


def optimize_defines(run):
    """__OPTIMIZE__ and __OPTIMIZE_SIZE__, which clang predefines for -O1 and up and for -Os and -Oz."""
    levels = re.findall(r"\s-O([0-3sz]?)(?=\s|$)", run)
    if not levels or levels[-1] == "0":
        return ""
    return "#define __OPTIMIZE__ 1\n" + ("#define __OPTIMIZE_SIZE__ 1\n" if levels[-1] in ("s", "z") else "")


def verify_prefixes(run):
    """The names a RUN line's -verify flags check comments under ("expected" for a bare -verify)."""
    prefixes = set()
    for value in re.findall(r"-verify(?:=(\S+))?", run):
        prefixes |= set(value.split(",")) if value else {"expected"}
    return prefixes


def runs_for_our_targets(runs):
    """The RUN lines but those for another processor written "-triple=..." or for an older clang's ABI: the file's
    other runs still count."""
    ours = [r for r in runs if not re.search(r"-triple=(?!x86_64|i[3-6]86|%)|-fclang-abi-compat", r)]
    return ours


def compiles_another_file(runs):
    """Whether the runs compile pieces that split-file makes of the file ("%t.dir/a.cpp"), which are no program put together."""
    return not any(re.search(r"%s(?=\s|$)", r) for r in runs)


def needs_blocks(run, errors):
    """Whether what failed is a file's use of Apple's blocks ("^"), which -fblocks turns on and our target does not have."""
    return "-fblocks" in run and any("^" in e or "__block" in e for e in errors)


def asks_about_another_target(text, run):
    """Whether the file tests __is_target_*() for a target the run names and we are not."""
    return "__is_target_" in text and re.search(r"-triple[=\s]\s*(?!\S*windows)", run) is not None


def compiles_as_cxx(run, path):
    """Whether the RUN line compiles the file as C++: as its -x says ("-x c" of a .cpp file is C), else its -std or its name."""
    language = re.search(r"-x\s*(c\+\+|c)(?=[\s-]|$)", run)
    if language:
        return language.group(1) == "c++"
    return bool(re.search(r"-std=(c|gnu)\+\+", run)) or not path.endswith(".c")


# clang-verify tests of which only the runs with -fms-compatibility, which this compiler always has, are ours: "__FUNCTION__" in an instance's
# constructor is the name alone in the others.
MS_RUNS_ONLY = {"SemaCXX/source_location.cpp"}


def run_verify_test(args, relative):
    if relative in OTHER_ABI:
        return "not-counted", "clang rejects it for Windows"
    if relative.endswith(".cxx"):
        # (Sema/format-strings-bitfield-promotion.cxx, whose "expected-no-diagnostics" clang 20.1.8 does not meet.)
        return "not-counted", "clang's own test run leaves .cxx files out"
    path = os.path.join(args.cache, CLANG_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    runs = [r for r in run_lines(text) if "%clang_cc1" in r and "-verify" in r and "|" not in r and not r.strip().startswith("not ")]
    if not runs:
        return "not-counted", "no %clang_cc1 -verify RUN line"
    runs = runs_for_our_targets(runs)
    if relative in MS_RUNS_ONLY:
        runs = [r for r in runs if "-fms-compatibility" in r]
    if not runs:
        return "not-counted", "a language, target or mode we do not compile"
    if any(UNSUPPORTED_MODE.search(r) or asks_about_another_target(text, r) for r in runs):
        return "not-counted", "a language, target or mode we do not compile"
    if OTHER_HOST.search(text):
        return "not-counted", "needs a host we do not run on"
    no_diagnostics = "expected-no-diagnostics" in text
    checked = False  # whether a run compiles something or expects something
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        for run in runs:
            cxx = compiles_as_cxx(run, path)
            prefixes = verify_prefixes(run)
            extra = run_defines(run)
            undefines = "".join(f"#undef {m.group(1)}\n" for m in re.finditer(r"\s-U\s*(\S+)", run))
            extra += undefines
            extra = std_defines(run, cxx) + optimize_defines(run) + extra
            # (A coroutine of a -cc1 run without exceptions needs no "unhandled_exception": the predefines are those of /EHsc.)
            if "%clang_cc1" in run and not re.search(r"\s-f(?:cxx-)?exceptions", run) and re.search(r"\bco_(?:await|return|yield)\b", text):
                extra += "#undef _CPPUNWIND\n"
            includes = [os.path.normpath(os.path.join(os.path.dirname(path), i.replace("%S", ".").replace("%p", ".")))
                        for i in re.findall(r"\s-(?:I|isystem|iquote|idirafter)\s*(\S+)", run)] + [os.path.dirname(path)]
            if "-ffreestanding" in run:  # (clang's own float.h, stdatomic.h and the like, which that option uses)
                includes.append(os.path.join(args.cache, "llvm-project", "clang", "lib", "Headers"))
            embeds = [os.path.normpath(os.path.join(os.path.dirname(path), e.replace("%S", ".").replace("%p", ".")))
                      for e in re.findall(r"\s--embed-dir=(\S+)", run)]
            write_job(folder, path, "c++" if cxx else "c", extra, includes, embeds)
            skipped = skipped_lines(args, folder, path, text, run, cxx, run_defines(run) + undefines, includes) or frozenset()
            expected, elsewhere = expected_diagnostics(text, prefixes, skipped)
            # (What is expected only in blocks no run compiles, with no code around them, is no check of anything.)
            if expected or elsewhere or not compiles_nothing(text, skipped) or not expected_diagnostics(text, prefixes)[0]:
                checked = True
            warn_flags = ["-Wformat", "-Wignored-attributes", "-Wunused-value", "-Wdeprecated-declarations", "-Wtautological-compare", "-Winaccessible-base", "-Wunused-result", "-Wunused-comparison", "-Wdelete-abstract-non-virtual-dtor"] + CLANG_DEFAULT_WARNINGS + re.findall(r"\s(-W[\w+-]+)", run)  # (-Wformat is on in clang unless a flag turns it off)
            # (Deprecated in C++20: not said of a run of an earlier standard, nor of clang -cc1's default, C++17.)
            if not re.search(r"-std=(c|gnu)\+\+(20|2a|23|2b|26|2c)\b", run):
                warn_flags.remove("-Wdeprecated-volatile")
            if re.search(r"\s-f(freestanding|no-builtin)", run):  # (the library's functions are the program's own then)
                warn_flags.remove("-Wincompatible-library-redeclaration")
            # (Clang says nothing of a constant no one uses in a file that is itself compiled as a header, which we never do.)
            if re.search(r"\s-x\s*c(\+\+)?-header", run):
                warn_flags = [f for f in warn_flags if f != "-Wunused-const-variable"]
            # (A test run without -fms-compatibility wants the standard's errors.)
            if "-fms-compatibility" not in run:
                warn_flags.append("--strict")
            rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True, warn_flags=warn_flags)
            if rc is None:
                return "crash", out[-800:]
            got, other_files = collections.Counter(), 0
            for m in re.finditer(r"^\s*(error|warning) (.*?)\((\d+)\): (.*)$", out, re.M):
                if preprocesses_only(run) and ", at: " in m.group(4):
                    continue
                if os.path.realpath(m.group(2)) == os.path.realpath(path):
                    got[(m.group(1), int(m.group(3)))] += 1
                else:
                    other_files += 1
            if "-Wfatal-errors" in run:  # (clang stops at the first error: nothing after it is reported)
                error_lines = [line for sev, line in got if sev == "error"]
                if error_lines:
                    first = min(error_lines)
                    got = collections.Counter({k: v for k, v in got.items() if k[1] <= first})
            missed = sorted((s, line) for s, line in set(expected) - set(got) if s in CHECKED)
            if missed:
                # (Every missed line, for scripts that list the work left: {"miss": [[severity, line]], "extra": lines
                # we should not have reported}.)
                extra = 0 if elsewhere else len(set(got) - set(expected) - labelled_diagnostics(text, prefixes))
                status = "missing-error" if any(s == "error" for s, _ in missed) else "missing-warning"
                return status, json.dumps({"miss": missed, "extra": extra})
            if (set(got) - set(expected) - labelled_diagnostics(text, prefixes) or other_files) and not elsewhere:
                if needs_blocks(run, [l for l in out.splitlines() if l.strip().startswith("error ")]):
                    return "not-counted", "needs -fblocks, which our target does not enable"
                return "unexpected-diagnostic", "\n".join(l.strip() for l in out.splitlines() if l.strip().startswith(("error ", "warning ")))[:800]
        return ("pass", "") if checked else ("not-counted", "no run compiles anything for our target")
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def expects_an_error(text, prefixes):
    names = "|".join(map(re.escape, sorted(prefixes)))
    return re.search(r"\b(?:%s)-error(?:-re)?(?:@\S+)?\s*\d*\+?\s*\{\{" % names, text) is not None


def run_accept_test(args, relative):
    if relative in OTHER_ABI:
        return "not-counted", "clang rejects it for Windows"
    if relative in NOT_COUNTED:
        return "not-counted", NOT_COUNTED[relative]
    path = os.path.join(args.cache, CLANG_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    if "expected-no-diagnostics" not in text:
        return "not-counted", "expects diagnostics"
    runs = [r for r in run_lines(text) if "%clang_cc1" in r and "-verify" in r and "|" not in r and not r.strip().startswith("not ")]
    if not runs:
        return "not-counted", "no %clang_cc1 -verify RUN line"
    runs = runs_for_our_targets(runs)
    if not runs:
        return "not-counted", "a language, target or mode we do not compile"
    if any(UNSUPPORTED_MODE.search(r) or NEEDS_ANOTHER_RUN.search(r) or asks_about_another_target(text, r) for r in runs):
        return "not-counted", "a language, target or mode we do not compile"
    if compiles_another_file(runs):
        return "not-counted", "compiles pieces of the file that split-file makes"
    if "#if __has_feature(cxx_exceptions)\n#error" in text:
        return "not-counted", "needs exceptions disabled"
    if OTHER_HOST.search(text):
        return "not-counted", "needs a host we do not run on"
    compiled = False
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        for run in runs:
            cxx = compiles_as_cxx(run, path)
            extra = run_defines(run)
            extra += "".join(f"#undef {m.group(1)}\n" for m in re.finditer(r"\s-U\s*(\S+)", run))
            extra = std_defines(run, cxx) + optimize_defines(run) + extra
            # (A coroutine of a -cc1 run without exceptions needs no "unhandled_exception": the predefines are those of /EHsc.)
            if "%clang_cc1" in run and not re.search(r"\s-f(?:cxx-)?exceptions", run) and re.search(r"\bco_(?:await|return|yield)\b", text):
                extra += "#undef _CPPUNWIND\n"
            includes = [os.path.normpath(os.path.join(os.path.dirname(path), i.replace("%S", ".").replace("%p", ".")))
                        for i in re.findall(r"\s-(?:I|isystem|iquote|idirafter)\s*(\S+)", run)] + [os.path.dirname(path)]
            if "-ffreestanding" in run:  # (clang's own float.h, stdatomic.h and the like, which that option uses)
                includes.append(os.path.join(args.cache, "llvm-project", "clang", "lib", "Headers"))
            embeds = [os.path.normpath(os.path.join(os.path.dirname(path), e.replace("%S", ".").replace("%p", ".")))
                      for e in re.findall(r"\s--embed-dir=(\S+)", run)]
            write_job(folder, path, "c++" if cxx else "c", extra, includes, embeds)
            # (A run that expects no diagnostics in one language may expect some in the other.)
            # (Where it is not known which #if blocks are skipped, the run is taken as one that expects none.)
            prefixes = verify_prefixes(run)
            errors_elsewhere = expects_an_error(text, prefixes)
            skipped = skipped_lines(args, folder, path, text, run, cxx, extra, includes) if errors_elsewhere else None
            all_read = errors_elsewhere and not any(CONDITIONAL.match(line) for line in text.splitlines())
            if (skipped is not None or all_read) and expected_diagnostics(text, prefixes, skipped or frozenset())[0]:
                continue
            compiled = True
            only_pp = preprocesses_only(run)
            rc, out = run_frontend(args.jcc_frontend, folder, ir=not only_pp, check=only_pp, warn_flags=re.findall(r"\s(-Wno-[\w+=-]+)", run))
            if rc is None:
                return "crash", out[-800:]
            errors = error_lines_of(out, run)
            if needs_blocks(run, errors):
                return "not-counted", "needs -fblocks, which our target does not enable"
            if errors:
                return "error", "\n".join(errors)[:800]
            # (And the errors sema reports anywhere in the translation unit, in bodies it does not generate.)
            rc, out_check = run_frontend(args.jcc_frontend, folder, ir=False, check=True, warn_flags=re.findall(r"\s(-Wno-[\w+=-]+)", run))
            if rc is None:
                return "crash", out_check[-800:]
            errors = error_lines_of(out_check, run)
            if needs_blocks(run, errors):
                return "not-counted", "needs -fblocks, which our target does not enable"
            if errors:
                return "error", "\n".join(errors)[:800]
            counts = None if only_pp else re.search(r"functions (\d+) generated (\d+)", out)
            if counts and counts.group(1) != counts.group(2):
                return "not-generated", not_generated_reasons(folder)
        return ("pass", "") if compiled else ("not-counted", "every run expects diagnostics")
    finally:
        shutil.rmtree(folder, ignore_errors=True)


# clang's codegen tests: valid code, compiled by clang to IR (no -verify, no `not`), for a target and options we support.
VALID_DIRS = ("CodeGen", "CodeGenCXX", "CodeGenCoroutines", "Layout", "Headers", "Frontend", "Index", "Coverage", "CoverageMapping", "Profile", "AST", "ASTMerge", "Integration", "Analysis", "Misc", "Import", "PCH", "Refactor", "Rewriter", "Templight", "Tooling")
VALID_UNSUPPORTED = re.compile(r"-x\s*(objective|cl|cuda|hip|hlsl|ir|assembler|c-header|c\+\+-header)|-fobjc|-fobjc-arc|-cl-std|-fopenmp|-fsycl|-fcuda|-fclangir|-fmodules|-fmodule|-emit-pch|-emit-module|-triple\s+(?!x86_64|i[3-6]86)|-fpcc|-fno-delayed|-gen-pch|-include-pch|-fcxx-modules|-std=c\+\+20.*-fmodules|-fblocks|-ffixed-point|-fexperimental|-fenable-matrix|-fvisibility-dllexport|-cc1as|-S\b.*-x\s*ir")
# A driver run for another target: "-target aarch64-...", "--target=arm...".
DRIVER_OTHER_TARGET = re.compile(r"\s-(?:-target=|target\s+)(?!x86_64|i[3-6]86|%)|\s-arch\s")
VALID_SKIP_TEXT = re.compile(r"REQUIRES:\s*(?!x86-registered-target|asserts|clang-target-64-bits|linux|x86|system-linux|!system-windows)[^\n]*(arm|aarch64|riscv|ppc|powerpc|spirv|nvptx|amdgpu|wasm|mips|sparc|systemz|hexagon|loongarch|bpf|msp430|avr|xcore|lanai|webassembly|s390|objc|cuda|hip|opencl|hlsl|openmp)|UNSUPPORTED:\s*x86|XFAIL:\s*\*|REQUIRES:.*(aarch64|arm-registered|riscv|powerpc|systemz|nvptx|amdgpu|wasm|spirv|hexagon|mips)")


# Tests whose runs as C++ name no standard and are not valid C++20, which such a run gets here: as clang's own default, C++17.
VALID_IN_CXX17 = {
    "CodeGen/string-literal.c",  # const char* g = u8"def";
}


def valid_tests(cache):
    root = os.path.join(cache, CLANG_TEST)
    found = []
    for top in VALID_DIRS:
        for folder, dirs, files in os.walk(os.path.join(root, top)):
            dirs[:] = [d for d in dirs if d != "Inputs"]
            for name in files:
                if os.path.splitext(name)[1] in (".c", ".cpp", ".cc", ".cxx"):
                    found.append(os.path.relpath(os.path.join(folder, name), root).replace(os.sep, "/"))
    return sorted(found)


def run_valid_test(args, relative):
    if relative in OTHER_ABI:
        return "not-counted", "clang rejects it for Windows"
    if relative in NOT_COUNTED:
        return "not-counted", NOT_COUNTED[relative]
    path = os.path.join(args.cache, CLANG_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    if "expected-error" in text or "-verify" in text:
        return "not-counted", "expects diagnostics"
    if VALID_SKIP_TEXT.search(text) or OTHER_HOST.search(text):
        return "not-counted", "a target or host we do not compile for"
    runs = []
    for r in run_lines(text):
        r = re.sub(r"\s*\|.*$", "", r)  # (what a pipe sends the output to is not the compile)
        r = re.sub(r"\s*>\s*\S+\s*$", "", r)
        if ("%clang_cc1" in r or "%clang " in r) and not r.strip().startswith("not ") and "%clang_cl" not in r and "-cc1" not in r.split("%clang")[0]:
            runs.append(r)
    cc1 = [r for r in runs if "%clang_cc1" in r]
    # (A test with no -cc1 run drives clang as a user does. Those that only print what would run, preprocess, or
    # link compile nothing to check; the others' code is valid.)
    runs = cc1 or [r for r in runs if re.search(r"%clang(xx)?(?=\s)", r) and re.search(r"\s-(c|S|fsyntax-only)(?=\s|$)", r)
                   and not re.search(r"\s-(###|E|M+)(?=\s|$)", r) and not DRIVER_OTHER_TARGET.search(r)]
    if not runs:
        return "not-counted", "no RUN line that compiles the file"
    for r in runs:
        m = VALID_UNSUPPORTED.search(r) or re.search(r"\s-(?:E(?=\s|$)|dump-tokens|rewrite)", r)
        if m:
            return "not-counted", "a language, target or mode we do not compile: " + " ".join(m.group(0).split())
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        for run in runs:
            cxx = compiles_as_cxx(run, path)
            extra = run_defines(run)
            extra += "".join(f"#undef {m.group(1)}\n" for m in re.finditer(r"\s-U\s*(\S+)", run))
            if cxx and relative in VALID_IN_CXX17 and "-std=" not in run:
                run += " -std=c++17"
            extra = std_defines(run, cxx) + optimize_defines(run) + extra
            # (A coroutine of a -cc1 run without exceptions needs no "unhandled_exception": the predefines are those of /EHsc.)
            if "%clang_cc1" in run and not re.search(r"\s-f(?:cxx-)?exceptions", run) and re.search(r"\bco_(?:await|return|yield)\b", text):
                extra += "#undef _CPPUNWIND\n"
            includes = [os.path.normpath(os.path.join(os.path.dirname(path), i.replace("%S", ".").replace("%p", ".")))
                        for i in re.findall(r"\s-(?:I|isystem|iquote|idirafter)\s*(\S+)", run)] + [os.path.dirname(path)]
            if "-ffreestanding" in run:
                includes.append(os.path.join(args.cache, "llvm-project", "clang", "lib", "Headers"))
            write_job(folder, path, "c++" if cxx else "c", extra, includes)
            # (clang's "-w" silences the warnings that are errors by default too.)
            off = re.findall(r"\s(-Wno-[\w+=-]+)", run)
            if re.search(r"\s-w(?=\s|$)", run):
                off += ["-Wno-implicit-function-declaration", "-Wno-incompatible-function-pointer-types"]
            rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True, warn_flags=off)
            if rc is None:
                return "crash", out[-800:]
            errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
            if errors and all("file not found" in e for e in errors):
                return "not-counted", "needs a system header this machine lacks"
            if errors:
                return "error", "\n".join(errors)[:800]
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
# reference, and ours is compiled by jcc.exe (the shim, which sends a compile to our frontend)
# with the same command line. Nothing of Microsoft's is kept here: the runner has it.
# (The runner's newest STL asks for a newer clang than the suite's LLVM, and stops at its version
# check unless told to go on: both compilers are told, so both read the same headers.)
CXX_FLAGS = ["/nologo", "/std:c++20", "/EHsc", "/w", "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]


# ---- GCC's g++.dg ------------------------------------------------------------------------------

GXX_TEST = "gcc/gcc/testsuite/g++.dg"
# Folders of tests for tools and targets we do not have: sanitizers, OpenMP, plugins, modules, the
# optimizers' dump checks, other targets.
GXX_SKIP_DIRS = {"analyzer", "asan", "tsan", "ubsan", "gomp", "tm", "vect", "lto", "pch", "plugin", "debug", "gcov", "bprob", "tree-prof",
                 "modules", "simulate-thread", "cilk-plus", "cpp0x/modules", "ipa", "opt", "guality", "other", "dfp", "ext/arm", "ext/arm-fp16"}
GXX_SOURCE = (".C", ".cc", ".cpp", ".cxx")
GXX_STD = {"98": 98, "03": 98, "0x": 11, "11": 11, "1y": 14, "14": 14, "1z": 17, "17": 17, "2a": 20, "20": 20, "2b": 23, "23": 23, "2c": 26, "26": 26}
GXX_DEFAULT_STD = 17  # (what GCC 14 compiles as without -std=)
# The level g++.dg's own runner compiles a directory's tests at (cpp2a.exp, cpp23.exp, ...) where
# they say none: the level its name stands for, not the default one.
GXX_DIR_STD = {"cpp2a": 20, "cpp23": 23, "cpp26": 26}


def gxx_plan(text, want, relative=""):
    """(std, defines, reason): the C++ level and the -D options to compile a g++.dg test with, or (None, [], why it is
    not counted). want: "run", "compile" or "errors" (a compile test that says where errors are). A test's other options, its conditions on the target and its checks of the
    assembly are not looked at: both compilers go without them, and the reference says whether what is left is a program."""
    kind, std, need, most, defines = None, None, 0, None, []
    for line in text.splitlines():
        if "dg-" not in line:
            continue
        for m in re.finditer(r"dg-([\w-]+)([^{}]*(?:\{[^{}]*\}[^{}]*)*)", line):
            name, rest = m.group(1), m.group(2)
            if name == "do":
                k = re.match(r"\s*(\w+)\s*(.*)", line[m.start(2):])  # (the rest of the line: a selector nests braces)
                if k is None or kind is not None:
                    continue
                kind = k.group(1)
                if re.search(r"xfail|shouldfail", k.group(2)):
                    return None, [], "expected to fail"
                for level, bound in re.findall(r"c\+\+(\w\w)(_only|_down)?", k.group(2)):
                    if level in GXX_STD and "!" not in k.group(2):
                        if bound != "_down":
                            need = max(need, GXX_STD[level])
                        if bound:
                            most = GXX_STD[level]
            elif name == "require-effective-target":
                t = re.match(r"\s*c\+\+(\w\w)\s*$", rest)
                if t and t.group(1) in GXX_STD:
                    need = max(need, GXX_STD[t.group(1)])
            elif name in ("options", "additional-options"):
                q = re.match(r'\s*"([^"]*)"\s*(.*)', rest)
                if q is None:
                    continue
                for opt in q.group(1).split():
                    level = re.match(r"-std=(?:gnu|c)\+\+(\w+)$", opt)
                    if level and level.group(1) in GXX_STD:
                        # (One under a condition, "{ target c++14 }", only ever raises the level.)
                        if q.group(2).startswith("{"):
                            need = max(need, GXX_STD[level.group(1)])
                        else:
                            std = GXX_STD[level.group(1)]
                    elif opt == "-ansi":
                        std = 98
                    elif opt.startswith("-D"):
                        defines.append(opt)
            elif name in ("additional-sources", "shouldfail", "lto-do") or (name == "error" and want != "errors") or name.startswith("lto"):
                return None, [], "dg-" + name
    if kind is None:
        kind = "compile"
    if want == "run" and kind != "run":
        return None, [], "dg-do " + kind
    if want != "run" and kind not in ("compile", "assemble", "link"):
        return None, [], "dg-do " + kind
    if std == 98 and need != 0:
        return None, [], "asks for C++98 and needs a later one"  # (g++'s runner does not compile it either)
    std = max(std or GXX_DIR_STD.get(relative.split("/")[0], GXX_DEFAULT_STD), need)
    if most:
        std = min(std, most)
    if std < 11:
        return None, [], "C++98"
    return std, defines, ""


DG_ERROR = re.compile(r'\{\s*dg-error\s+("(?:[^"\\]|\\.)*"|\{[^{}]*\}|\S+)')


def dg_error_lines(text, std):
    """The lines of a g++.dg test where its dg-error directives say there is an error, compiled at C++`std`, or None
    when one does not say which line. After the pattern come an optional comment, an optional "{ target c++NN }" and
    an optional line: a number, or ".-1" and ".+1" from the directive's own."""
    lines = set()
    for number, line in enumerate(text.splitlines(), 1):
        for m in DG_ERROR.finditer(line):
            # (The rest of the directive: up to the brace that closes it.)
            depth, end = 1, m.end()
            while end < len(line) and depth:
                depth += {"{": 1, "}": -1}.get(line[end], 0)
                end += 1
            rest = re.sub(r'"(?:[^"\\]|\\.)*"', "", line[m.end():end - 1])
            selector = re.search(r"\{(.*)\}", rest)
            if selector:
                wanted = True
                for level, bound in re.findall(r"c\+\+(\w\w)(_only|_down)?", selector.group(1)):
                    value = GXX_STD.get(level, 0)
                    value = 3 if value == 98 else value
                    wanted = std == value if bound == "_only" else std <= value if bound else std >= value
                if wanted == ("!" in selector.group(1)):
                    continue
                rest = rest[:selector.start()] + rest[selector.end():]
            at = rest.split()
            if not at:
                lines.add(number)
            elif re.fullmatch(r"\.[+-]\d+", at[-1]):
                lines.add(number + int(at[-1][1:]))
            elif at[-1].isdigit() and int(at[-1]):
                lines.add(int(at[-1]))
            else:
                return None
    return lines


def run_gxx_error_test(args, relative):
    """A test of errors: where clang, the reference, gives errors on exactly the lines the test says, so must we."""
    path = os.path.join(args.cache, GXX_TEST, relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    if not DG_ERROR.search(text):
        return "not-counted", "expects no error"
    std, defines, why = gxx_plan(text, "errors", relative)
    if std is None:
        return "not-counted", why
    expected = dg_error_lines(text, std)
    if expected is None:
        return "not-counted", "expects an error on no particular line"
    if not expected:
        return "not-counted", "expects no error at this level of C++"
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-nostdinc++", "-isystem", os.path.join(SYSROOT, "include_cxx"),
                   "-isystem", os.path.join(SYSROOT, "include"), "-w", "-fsyntax-only", "-ferror-limit=0", "-fno-caret-diagnostics",
                   "-x", "c++", f"-std=gnu++{std}", "-I", os.path.dirname(path), *defines, path]
        rc, out = sh(command, folder)
        if "file not found" in out:
            return "not-counted", "clang: " + out[-800:]
        errors = re.findall(r"^(.*?):(\d+):\d+: (?:fatal )?error: ", out, re.M)
        if rc is None or any(os.path.realpath(f) != os.path.realpath(path) for f, _ in errors) or {int(n) for _, n in errors} != expected:
            return "not-counted", "clang does not give its errors on the lines the test says"
        extra = std_defines(f"-std=gnu++{std}", True) + run_defines("".join(" " + d for d in defines))
        write_job(folder, path, "c++", extra, [os.path.dirname(path)], library=True)
        rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True, warn_flags=["--strict"])
        if rc is None:
            return "crash", out[-800:]
        got = {(os.path.realpath(m.group(1)), int(m.group(2))) for m in re.finditer(r"^\s*error (.*?)\((\d+)\): ", out, re.M)}
        mine = {n for f, n in got if f == os.path.realpath(path)}
        extra_lines = len(mine - expected) + len(got) - len(mine)
        if not expected - mine and not extra_lines:
            return "pass", ""
        status = "missing-error" if expected - mine else "unexpected-diagnostic"
        return status, json.dumps({"miss": [["error", n] for n in sorted(expected - mine)], "extra": extra_lines})
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def gxx_tests(cache, want):
    root = os.path.join(cache, GXX_TEST)
    found = []
    for folder, dirs, names in os.walk(root):
        rel = os.path.relpath(folder, root).replace(os.sep, "/")
        dirs[:] = sorted(d for d in dirs if (d if rel == "." else rel + "/" + d) not in GXX_SKIP_DIRS)
        for n in sorted(names):
            if not n.endswith(GXX_SOURCE) or re.search(r"_[b-z]\.\w+$", n):  # (a _b file goes with another test)
                continue
            path = os.path.join(folder, n)
            text = open(path, encoding="utf-8", errors="replace").read()
            if "dg-do" not in text and want == "run":
                continue
            if want == "run" and not re.search(r"dg-do\s+run", text):
                continue
            if want == "compile" and re.search(r"dg-do\s+(?!compile|assemble|link)\w+", text):
                continue
            found.append(os.path.relpath(path, root).replace(os.sep, "/"))
    return found


def gxx_reference(args, folder, path, std, defines, run):
    """(status, detail): clang compiles the test for our target; for a program, links and runs it."""
    command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-nostdinc++", "-isystem", os.path.join(SYSROOT, "include_cxx"),
               "-isystem", os.path.join(SYSROOT, "include"), "-w", "-O0", "-x", "c++", f"-std=gnu++{std}", "-I", os.path.dirname(path), *defines]
    if run:
        rc, out = sh(command + ["-S", "-emit-llvm", "-o", "ref.ll", path], folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        status, detail = link_and_run(args.clang, folder, "ref.ll", "ref")
        return ("pass", "") if status == "pass" else ("not-counted", f"clang's program: {status} {detail}")
    rc, out = sh(command + ["-fsyntax-only", path], folder)
    return ("pass", "") if rc == 0 else ("not-counted", "clang: " + out[-800:])


def gxx_compile(args, folder, path, std, defines, run):
    extra = std_defines(f"-std=gnu++{std}", True) + run_defines("".join(" " + d for d in defines))
    write_job(folder, path, "c++", extra, [os.path.dirname(path)], library=True)
    rc, out = run_frontend(args.jcc_frontend, folder, ir=True)
    if rc is None:
        return "crash", out[-800:]
    errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
    if errors:
        return "error", "\n".join(errors)[:800]
    if not run:
        # (And the errors sema reports anywhere in the translation unit, in bodies it does not generate.)
        rc, out_check = run_frontend(args.jcc_frontend, folder, ir=False, check=True)
        if rc is None:
            return "crash", out_check[-800:]
        errors = [line.strip() for line in out_check.splitlines() if line.strip().startswith("error ")]
        if errors:
            return "error", "\n".join(errors)[:800]
    counts = re.search(r"functions (\d+) generated (\d+)", out)
    if counts and counts.group(1) != counts.group(2):
        return "not-generated", not_generated_reasons(folder)
    return "pass", ""


# Tests clang builds that ask for what we leave out on purpose.
GXX_NOT_COUNTED = {
    "torture/darwin-cfstring-3.C": "__builtin___CFStringMakeConstantString, the constant strings of Apple's CoreFoundation",
}


def run_gxx_test(args, relative, run):
    if relative.replace(os.sep, "/") in GXX_NOT_COUNTED:
        return "not-counted", GXX_NOT_COUNTED[relative.replace(os.sep, "/")]
    path = os.path.join(args.cache, GXX_TEST, relative)
    std, defines, why = gxx_plan(open(path, encoding="utf-8", errors="replace").read(), "run" if run else "compile", relative)
    if std is None:
        return "not-counted", why
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        status, detail = gxx_reference(args, folder, path, std, defines, run)
        if status != "pass":
            return status, detail
        status, detail = gxx_compile(args, folder, path, std, defines, run)
        if status != "pass" or not run:
            return status, detail
        status, detail = link_and_run(args.clang, folder, "jcc.ll", "jcc")
        return ("pass", "") if status == "pass" else (status, detail)
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def jcc_environment(args, folder):
    """The shim's settings for one test's compiles; its log goes to <folder>/frontend.log."""
    env = {"JCC_REAL_COMPILER": args.clang_cl, "JCC_CLANG": os.path.join(os.path.dirname(args.clang_cl), "clang.exe"),
           "JCC_FRONTEND_LOG": os.path.join(folder, "frontend.log"), "JCC_CACHE_DIR": os.path.join(folder, "cache"), "JCC_VERBOSE": "1"}
    # (Always set, so that a run is what its name says whatever the caller's environment has.)
    env["JCC_BACKEND"] = args.backend
    return env


def frontend_log(folder):
    log = os.path.join(folder, "frontend.log")
    return open(log, encoding="utf-8", errors="replace").read().splitlines() if os.path.exists(log) else []


def made_by_llvm(args, lines):
    """With --backend ours: why LLVM made some of the objects of the compiles these log lines are of
    (each reason once, with the source and the function), or "" when our backend made them all."""
    if args.backend != "ours":
        return ""
    why = {}
    for line in lines:
        fields = line.split("\t")
        said = fields[3] if len(fields) > 3 else ""
        if line.startswith("ours") and not said.startswith("backend: ours"):
            reason = said.removeprefix("backend: LLVM: ") or "the log does not say who made the object"
            why.setdefault(reason, "in " + " ".join([os.path.basename(fields[2]), *fields[4:]]))
    return "\n".join(f"{reason}\n{where}" for reason, where in why.items())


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
    rc, out = sh([os.path.join(folder, name + ".exe")], folder, PROGRAM_TIMEOUT)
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
        env = jcc_environment(args, folder)
        status, got = cxx_compile_and_run(args, folder, args.jcc, "jcc", path, level, env)
        lines = frontend_log(folder)
        # (Compiled by clang-cl, not by us: why our frontend did not make the object.)
        if not any(line.startswith("ours") for line in lines):
            # (With the functions our module left out, and why: what JCC_VERBOSE prints.)
            compiled = open(os.path.join(folder, "jcc.compile.txt"), encoding="utf-8", errors="replace").read()
            missing = [line.strip() for line in compiled.splitlines() if "not generated" in line]
            why = "\n".join([line.split("\t")[-1] for line in lines] + missing)
            return "fallback", why[:800] or "no frontend log"
        if status != "pass":
            return status, got
        if got != expected:
            first = next((i for i, (a, b) in enumerate(zip(got.splitlines(), expected.splitlines())) if a != b), None)
            where = f"line {first + 1}: got {got.splitlines()[first]!r}, expected {expected.splitlines()[first]!r}" if first is not None else "output lengths differ"
            return "output", where[:800]
        why = made_by_llvm(args, lines)
        return ("llvm", why[:1200]) if why else ("pass", "")
    finally:
        shutil.rmtree(folder, ignore_errors=True)


# Each MSVC STL test is built with one configuration of its env.lst matrix: the first for clang-cl
# in C++20, else the first for clang-cl. (Our frontend has one language mode; the STL's tests run
# each in many.) Warnings are not asked for: our frontend's are not clang-cl's. A test whose
# matrix has no clang-cl configuration is built with STL_DEFAULT.
STL_DEFAULT = "-fno-ms-compatibility -fno-delayed-template-parsing /EHsc /std:c++20 /permissive- /MD"
STL_DROP = re.compile(r"^(/W\d|/WX|/w1\d+|/sdl|/analyze.*|--start-no-unused-arguments|-Wno-.*)$")
STL_OPT_LEVEL = re.compile(r"^[/-]O[012dsxg]$")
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
    # (Our backend does not optimize yet, and GH_001017 draws numbers for more than 300 s.)
    rc, out = sh([os.path.join(folder, name + ".exe")], folder, 1200 if args.backend == "ours" else 300)
    if rc is None:
        return "run", "timed out"
    if rc != 0:
        return "run", f"exit {rc}\n{(out or '')[-1200:]}"
    return "pass", ""


# How the detail of a test clang-cl cannot build, judged without it, starts.
STL_NO_CLANG_CL = "clang-cl cannot build it: "


def stl_ours(args, folder, sources, flags, link, compile_only):
    """(status, detail) of the test built with our frontend, through jcc.exe."""
    env = jcc_environment(args, folder)
    status, detail = stl_build_and_run(args, folder, args.jcc, "jcc", sources, flags, link, compile_only, env)
    lines = frontend_log(folder)
    ours = sum(1 for line in lines if line.startswith("ours"))
    if status == "error" and ours >= len(sources):
        return "error", detail
    if ours < len(sources):
        # (With the functions our module left out, and why: what JCC_VERBOSE prints.)
        compiled_path = os.path.join(folder, "jcc.compile.txt")
        compiled = open(compiled_path, encoding="utf-8", errors="replace").read() if os.path.exists(compiled_path) else ""
        # (Our frontend's own errors, "jcc:   file(line): what", stand before those of the clang-cl that compiled the file instead.)
        missing = [line.strip() for line in compiled.splitlines()
                   if "not generated" in line or ": error" in line or line.startswith("jcc:   ")]
        why = [line.split("\t")[-1] for line in lines if not line.startswith("ours")] + missing[:6]
        return ("error" if status == "error" else "fallback"), "\n".join(why)[:1200] or detail or "no frontend log"
    why = made_by_llvm(args, lines) if status == "pass" else ""
    return ("llvm", why[:1200]) if why else (status, detail)


# Tests that cl.exe builds and clang-cl cannot, where ours does as clang-cl does.
STL_NOT_COUNTED = {
    "VSO_0512710_terminate_current_exception_from_unwind": "uncaught_exceptions() in a terminate handler entered from a destructor: clang-cl's program fails the same assertion",
    "VSO_0512710_terminate_current_exception_from_noexcept_function_2": "uncaught_exceptions() in a terminate handler entered from a destructor: clang-cl's program fails the same assertion",
    "P1208R6_source_location": "a lambda's function_name() as clang writes it: clang-cl's program fails the same assertion",
    "GH_000431_equal_memcmp_is_safe": "a pointer to a function compared with a void*, which clang takes outside of templates only: clang-cl fails the same static_asserts",
    "VSO_0971246_legacy_await_headers": "the coroutines of cl.exe's old /await option, which clang does not compile (<experimental/generator> says so)",
}


def run_stl_test(args, test):
    if test in STL_NOT_COUNTED:
        return "not-counted", STL_NOT_COUNTED[test]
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
        # (clang-cl's program is built at /O2, as our backend always builds ours: a test whose result
        # depends on the optimization level is then judged the same way on both sides.)
        ref_flags = [f for f in flags if not STL_OPT_LEVEL.match(f)] + ["/O2"]
        status, detail = stl_build_and_run(args, folder, args.clang_cl, "ref", sources, ref_flags, link, compile_only)
        if status == "pass":
            return stl_ours(args, folder, sources, flags, link, compile_only)
        # clang-cl cannot build it, mostly headers that need a newer clang. It is counted only if it is shown to be right: ours
        # builds it and it runs to success, or cl.exe's build of it does, and then ours is judged against that. (A test that is
        # only compiled shows nothing by compiling with ours: cl.exe must compile it too.)
        why = f"clang-cl's program: {status} {detail[-800:]}"
        ours, ours_detail = stl_ours(args, folder, sources, flags, link, compile_only)
        if ours == "pass" and not compile_only:
            return "pass", STL_NO_CLANG_CL + why
        cl, _ = stl_build_and_run(args, folder, args.cl, "cl", sources, ref_flags, link, compile_only)
        if cl != "pass":
            return "not-counted", why
        return ours, STL_NO_CLANG_CL + why + ("\n" + ours_detail if ours_detail else "")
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

REFERENCE_TIMEOUT, CANDIDATE_TIMEOUT = 180, 360
# The interpreter runs a program some twenty times slower than the machine does.
INTERP_TIMEOUT = 1800


def first_difference(got, expected):
    a, b = got.splitlines(), expected.splitlines()
    first = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), None)
    if first is None:
        return f"{len(a)} lines, expected {len(b)}"
    return f"line {first + 1}: got {a[first]!r}, expected {b[first]!r}"


MIXED_SEED = 1


def functions_with_assembly(module):
    """The functions of a split_module.Module that hold inline assembly with text, which the
    interpreter does not read, and that can move to another module."""
    movable = set(module.movable())
    return [f.plain for f in module.functions() if f.plain in movable and
            any(m.group(1) not in ASSEMBLY_INTERPRETED for line in module.lines[f.first:f.last] for m in ASSEMBLY.finditer(line))]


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
            if args.candidate == backends.INTERP_BACKEND and " asm " in text:
                held = set(functions_with_assembly(module))
                chosen = [name for name in chosen if name not in held]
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


# The backends that are ours. The interpreter has no reader of assembly text.
OUR_OWN = (backends.INTERP_BACKEND, *backends.OURS, *backends.OPTIMIZED_BACKENDS)
# `asm "text", "constraints"` in a call, with the words that may stand before the text.
ASSEMBLY = re.compile(r'\basm\s+(?:(?:sideeffect|alignstack|inteldialect|unwind)\s+)*"([^"]*)"')
# The assembly the interpreter does itself: none (clang's way to hide a value from the optimiser) and `nop`.
ASSEMBLY_INTERPRETED = ("", "nop")


def assembly_pieces(args, folder, modules):
    """[(module path, backend)] for the interpreter: it works on IR, and the text of inline
    assembly is the machine's own, which no reading of the IR gives a meaning to. So a function that
    holds assembly with text is compiled by the reference backend, in a module of its own
    (tools/backend/split_module.py), and the interpreter does everything else of the program and calls
    it. A module with no such function, or whose function cannot move, stays whole."""
    pieces = []
    for i, path in enumerate(modules):
        text = open(path, encoding="utf-8", errors="surrogateescape", newline="").read()
        chosen = []
        if " asm " in text:
            try:
                module = split_module.Module(text)
                chosen = functions_with_assembly(module)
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
    if status in ("pass", "not-counted") or args.candidate not in OUR_OWN or not other:
        return status, detail
    # Our backend did something else than the reference. Before that counts against it, LLVM is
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
    """(None, the module's path) for the C or C++ program `path`, or (status, detail) when there is none."""
    cxx = path.endswith(".cpp")
    if args.ir == "clang":
        language = ["-x", "c", "-std=gnu17"]
        if cxx:
            language = ["-x", "c++", "-std=gnu++14", "-fexceptions", "-fcxx-exceptions"]
            flags = ["-isystem", os.path.join(SYSROOT, "include_cxx"), *flags]
        # (Not marked optnone: the module is the same for every backend, and one that optimises may.)
        command = [args.clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", os.path.join(SYSROOT, "include"), "-I", os.path.dirname(path),
                   *flags, "-O0", "-Xclang", "-disable-O0-optnone", "-S", "-emit-llvm", "-fno-builtin", "-o", "clang.ll", *language, path]
        rc, out = sh(command, folder)
        if rc != 0:
            return "not-counted", "clang: " + out[-800:]
        return None, os.path.join(folder, "clang.ll")
    write_job(folder, path, "c++" if cxx else "c", includes=[os.path.dirname(path)], library=cxx, predefines_extra=std_defines("-std=c++14", True) if cxx else "")
    rc, out = run_frontend(args.jcc_frontend, folder, ir=True, warn_flags=() if cxx else TORTURE_OFF)
    errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
    counts = re.search(r"functions (\d+) generated (\d+)", out)
    if rc is None or errors or (counts and counts.group(1) != counts.group(2)):
        return "not-counted", "our frontend did not write the whole module (the frontend's suites count that)"
    return None, os.path.join(folder, "jcc.ll")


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


# ---- libc++'s own tests ------------------------------------------------------------------------
# libcxx/test/std and libcxx/test/libcxx: each `.pass.cpp` is compiled against libc++'s headers by
# `jcc-frontend --check`, and passes when it reports no error. The tests carry lit directives (which
# standard they need, which features): the newest standard each test allows is the one it is
# compiled with. The C library's headers are the machine's (/usr/include): this suite runs on Linux.
LIBCXX = "llvm-project/libcxx"
LIBCXX_STANDARDS = ["26", "23", "20", "17", "14", "11", "03"]
LIBCXX_SKIP_DIRS = ("modules", "Inputs", "inputs")
# Tests that cannot be run by this harness whatever the compiler does: (path ends with, why).
LIBCXX_NOT_COUNTED = (
    ("filesystems/class.directory_entry/directory_entry.mods/last_write_time.pass.cpp", "includes a private header (filesystem/time_utils.h) the harness does not put on the path"),
    ("input.output/filesystems/convert_file_time.pass.cpp", "includes a private header (filesystem/time_utils.h) the harness does not put on the path"),
    ("time/time.zone/time.zone.db/rules.pass.cpp", "includes a private header (tzdb/*) the harness does not put on the path"),
    ("time/time.zone/time.zone.db/zones.pass.cpp", "includes a private header (tzdb/*) the harness does not put on the path"),
    ("vector/exception_safety_exceptions_disabled.pass.cpp", "needs -fno-exceptions, which the harness does not model"),
    ("path.nonmember/path.io.unicode_bug.pass.cpp", "is an error in clang too (XFAIL: *): std::quoted of char16_t asks for a facet with no id"),
    ("coroutine.handle.noop/noop_coroutine.pass.cpp", "needs a coroutine runtime the harness does not model"),
    ("pairs.pair/assign_pair_cxx03.pass.cpp", "tests the C++03 emulation mode, which the harness does not model"),
    ("charconv.msvc/test.pass.cpp", "bit_cast<double>(uint64_t) needs sizeof(uint64_t) == 8, but the machine's C library says unsigned long for uint64_t and the data model here is Windows's (long is 4 bytes); clang rejects that mix too"),
    ("numerics/bit/bit.cast/bit_cast.pass.cpp", "bit_cast<double>(std::int64_t) needs sizeof(std::int64_t) == 8, but the machine's C library says long for it and the data model here is Windows's (long is 4 bytes); clang rejects that mix too"),
    ("range.iota.view/iterator/member_typedefs.compile.pass.cpp", "says long for the difference type of iota_view<int> where _WIN32 is not defined, and the data model here is Windows's (long is 4 bytes)"),
    ("range.iota.view/iterator/minus.pass.cpp", "says long for the difference type of iota_view<int> where _WIN32 is not defined, and the data model here is Windows's (long is 4 bytes)"),
)
# The same, for what clang refuses at the same line, since the machine's headers are written for a 64-bit
# long and the data model and ABI here are Windows's: (what the whole path matches, why).
LIBCXX_NOT_COUNTED_LIKE = (
    (r"libcxx/selftest/.*/compile-error\..*", "is an error in clang too (XFAIL: *): a test of the test runner"),
    (r"std/numerics/rand/rand\.eng/rand\.eng\.(mers|sub)/(assign|copy|ctor_result_type|ctor_sseq|default|discard|eval|io|result_type|seed_result_type|seed_sseq|values)\.pass\.cpp"
     r"|std/numerics/rand/rand\.adapt/rand\.adapt\.disc/(assign|copy|ctor_result_type|ctor_sseq|default|discard|eval|io|result_type|seed_result_type|seed_sseq|values)\.pass\.cpp"
     r"|std/numerics/rand/rand\.adapt/rand\.adapt\.ibits/(assign|copy|ctor_result_type|ctor_sseq|default|discard|io|seed_result_type|seed_sseq|values)\.pass\.cpp"
     r"|std/numerics/rand/rand\.adapt/rand\.adapt\.shuf/eval\.pass\.cpp"
     r"|std/numerics/rand/rand\.predef/(mt19937_64|ranlux48|ranlux48_base)\.pass\.cpp"
     r"|std/algorithms/alg\.sorting/alg\.sort/sort/pstl\.sort\.pass\.cpp"
     r"|libcxx/algorithms/robust_against_cpp20_hostile_iterators\.compile\.pass\.cpp",
     "an engine of 48 or 64 bits over uint_fast64_t or uint64_t, which the machine's C library says is unsigned long: 32 bits here"),
    (r"std/numerics/rand/rand\.dist/(rand\.dist\.bern/rand\.dist\.bern\.bin|rand\.dist\.samp/rand\.dist\.samp\.(pconst|plinear))/eval(_param)?\.pass\.cpp"
     r"|std/numerics/rand/rand\.dist/rand\.dist\.uni/rand\.dist\.uni\.(int|real)/eval\.pass\.cpp",
     "draws from an engine of 48 or 64 bits, which the machine's C library says is unsigned long: 32 bits here"),
    (r"std/containers/container\.adaptors/flat\.(multi)?map/op_compare\.pass\.cpp|std/language\.support/cmp/cmp\.alg/(compare_strong_order_fallback|strong_order)\.pass\.cpp",
     "std::strong_order of a double needs sizeof(int64_t) == 8, but the machine's C library says long for it: 4 bytes here"),
    (r"std/algorithms/robust_against_adl\.compile\.pass\.cpp", "libc++ takes an unsigned long to be as large as a pointer: 4 bytes here"),
    (r"std/utilities/meta/meta\.unary\.prop\.query/alignment_of\.pass\.cpp", "takes sizeof(std::intptr_t) for a pointer's alignment, and the machine's C library says long for it: 4 bytes here"),
    (r"std/utilities/meta/meta\.trans/meta\.trans\.other/underlying_type\.pass\.cpp",
     "an enumeration without a fixed type may be unsigned for it, and is always an int in Windows's ABI (the test says so where _WIN32 is defined)"),
    (r"std/containers/views/mdspan/(mdspan|extents)/types\.pass\.cpp|libcxx/ranges/range\.adaptors/range\.move\.wrap/no_unique_address\.pass\.cpp",
     "needs [[no_unique_address]] to take no room, which Windows's ABI ignores"),
    (r"libcxx/ranges/range\.adaptors/range\.(chunk\.by|elements)/(elements_view\.|sentinel\.)?no_unique_address\.compile\.pass\.cpp"
     r"|libcxx/ranges/range\.factories/range\.(single|repeat)\.view/no_unique_address\.compile\.pass\.cpp"
     r"|libcxx/utilities/expected/expected\.(expected|void)/no_unique_address\.compile\.pass\.cpp"
     r"|std/algorithms/algorithms\.results/no_unique_address\.compile\.pass\.cpp"
     r"|std/utilities/expected/expected\.(expected|void)/observers/has_value\.pass\.cpp",
     "states the size a class has where [[no_unique_address]] members take no room and share it, which Windows's ABI does not do; clang for Windows refuses the same lines"),
    (r"libcxx/utilities/function\.objects/refwrap/layout\.(binary|unary)\.compile\.pass\.cpp|libcxx/utilities/tuple/tuple\.tuple/empty_member\.pass\.cpp"
     r"|libcxx/utilities/optional/optional\.object/optional_size\.pass\.cpp|libcxx/utilities/variant/variant\.variant/variant_size\.pass\.cpp",
     "states the size a class has where several empty bases take no room, and in Windows's ABI only one does; clang for Windows refuses the same lines"),
    (r"std/ranges/range\.access/(begin|end)\.sizezero\.pass\.cpp|std/utilities/smartptr/unique\.ptr/unique\.ptr\.create/make_unique\.sizezero\.pass\.cpp",
     "a class that holds only an array of no elements has a size in Windows's ABI, and is to have none here; clang for Windows refuses the same line"),
    (r"libcxx/type_traits/(datasizeof|is_trivially_comparable)\.compile\.pass\.cpp|std/depr/depr\.c\.headers/stdint_h\.pass\.cpp"
     r"|std/language\.support/cstdint/cstdint\.syn/cstdint\.pass\.cpp",
     "needs sizeof(std::int64_t) == 8, but the machine's C library says long for it: 4 bytes here"),
    (r"std/utilities/format/format\.formatter/format\.formatter\.spec/formatter\.pointer\.pass\.cpp",
     "reads a std::nullptr_t as a std::uintptr_t, which the machine's C library makes a long: 4 bytes here, too small for a pointer"),
)
# What the harness makes of the machine: not Windows, as libc++'s own configuration reads it.
LIBCXX_PREDEFINES = """#undef _MSC_VER
#undef _MSC_FULL_VER
#undef _MSC_EXTENSIONS
#undef _MSC_BUILD
#undef _WIN32
#undef _WIN64
#undef _M_X64
#undef _M_AMD64
#undef _MT
#undef _DLL
#define __linux__ 1
#define __unix__ 1
#define __gnu_linux__ 1
#define __GNUC__ 4
#define __GNUC_MINOR__ 2
#define __ELF__ 1
#define _GNU_SOURCE 1
#define _LIBCPP_ENABLE_EXPERIMENTAL 1
#define _LIBCPP_SHORT_WCHAR 1
"""
LIBCXX_FEATURES = {"clang", "clang-20", "linux", "libcpp-hardening-mode=none", "libcpp-abi-version=1", "can-create-symlinks", "has-unix-headers"}


# What a test may require to run and not to compile: locales the machine has, and leave to take long. Ours are only compiled.
LIBCXX_RUN_FEATURES = {"long_tests", "large_tests", "c++experimental"} | {
    "locale." + name for name in ("en_US.UTF-8", "fr_FR.UTF-8", "ja_JP.UTF-8", "ru_RU.UTF-8", "zh_CN.UTF-8", "fr_CA.ISO8859-1", "cs_CZ.ISO8859-2")}


def libcxx_tests(cache, suffix=".pass.cpp"):
    root = os.path.join(cache, LIBCXX, "test")
    found = []
    for top in ("std", "libcxx"):
        for folder, dirs, files in os.walk(os.path.join(root, top)):
            dirs[:] = [d for d in dirs if d not in LIBCXX_SKIP_DIRS]
            for name in files:
                if name.endswith(suffix):
                    found.append(os.path.relpath(os.path.join(folder, name), root).replace(os.sep, "/"))
    return sorted(found)


def lit_terms(text, key):
    """The boolean expressions the lines "// KEY: a, b" of a test give, each a list of comma-separated terms."""
    return [[t.strip() for t in m.group(1).split(",") if t.strip()] for m in re.finditer(r"^\s*//\s*" + key + r":(.*)$", text, re.M)]


def lit_eval(term, features):
    """(value, unknown): the lit expression `term` where each name is true if in `features`."""
    unknown = []

    def name(m):
        n = m.group(0)
        if n in ("and", "or", "not"):
            return n
        if n in features:
            return "True"
        if re.match(r"^(std-at-least-c\+\+|c\+\+)\d\d$", n) or n in LIBCXX_FEATURES:
            return "False"
        unknown.append(n)
        return "False"
    expression = term.replace("&&", " and ").replace("||", " or ")
    expression = re.sub(r"!(?!=)", " not ", expression)
    expression = re.sub(r"[A-Za-z_][\w+.:=*-]*", name, expression)
    try:
        return bool(eval(expression, {"__builtins__": {}}, {"True": True, "False": False})), unknown
    except Exception:
        return False, ["?"]


def libcxx_standard(text):
    """(standard, flags, why not): the newest standard the test's directives allow, and its extra compile flags."""
    requires, unsupported = lit_terms(text, "REQUIRES"), lit_terms(text, "UNSUPPORTED")
    for std in LIBCXX_STANDARDS:
        value = lambda n: 3 if n == "03" else int(n)
        features = set(LIBCXX_FEATURES) | {"c++" + std} | {"std-at-least-c++" + n for n in LIBCXX_STANDARDS if value(n) <= value(std)}
        features |= LIBCXX_RUN_FEATURES
        ok = True
        for group in requires:
            for term in group:
                value, unknown = lit_eval(term, features)
                if unknown:
                    return None, [], "REQUIRES a feature we do not model: " + unknown[0]
                ok = ok and value
        for group in unsupported:
            for term in group:
                value, _ = lit_eval(term, features)
                if value:
                    ok = False
        if ok:
            flags = []
            for m in re.finditer(r"^\s*//\s*ADDITIONAL_COMPILE_FLAGS:(.*)$", text, re.M):
                flags += m.group(1).split()
            return std, flags, ""
    return None, [], "no standard it supports"


def write_libcxx_job(args, folder, path, std, flags):
    """The job that compiles a test of libc++'s against its headers, as `std` with the test's own flags."""
    macros = "".join(f"#define {m.group(1)} {m.group(2) if m.group(2) is not None else 1}\n" for f in flags for m in [re.match(r"^-D([^=]+)(?:=(.*))?$", f)] if m)
    root = os.path.join(args.cache, LIBCXX)
    includes = [os.path.join(HERE, "libcxx"), os.path.join(root, "include"), os.path.join(root, "test", "support"), os.path.dirname(path)]
    # (The language feature macros of the newer standards the machine's predefines, those of C++20, do not have.)
    newer = {"23": 202211, "26": 202406}.get(std)
    std_macros = f"#undef __cpp_constexpr\n#define __cpp_constexpr {newer}L\n" if newer else ""
    # (clang's C++14 and later sized deallocation: "operator delete(void*, size_t)".)
    if std in ("14", "17", "20", "23", "26"):
        std_macros += "#define __cpp_sized_deallocation 201309L\n"
    write_job(folder, path, "c++", std_defines(f"-std=c++{std}", True) + std_macros + LIBCXX_PREDEFINES + macros, includes)
    # (The machine's C library, and clang's own headers, instead of the sysroot's few.)
    job = [l for l in open(os.path.join(folder, "t.job")).read().split("\n") if l and not (l.startswith("S ") and l[2:].startswith(SYSROOT))]
    job += [f"S {os.path.join(args.cache, 'llvm-project', 'clang', 'lib', 'Headers')}", "S /usr/include", "S /usr/include/x86_64-linux-gnu"]
    with open(os.path.join(folder, "t.job"), "w") as f:
        f.write("\n".join(job) + "\n")


# A diagnostic that a .verify.cpp expects in a header, "expected-error@array:* {{...}}", or in no file in particular,
# "expected-error@*:* {{...}}": the severity, the file, the line or "*", and a count ("2", "0-1", "1+").
# ("@file:line", and "@*" alone: any line of any file.)
ELSEWHERE = re.compile(r"expected-(error|warning)(?:-re)?@(?!#)(?:\*(?=[\s{])|(\S+?):(\d+|\*))(?:\s+(\d+)(?:[-+]\d*)?)?(?=\s*\{\{)")


def expected_elsewhere(text):
    """[(severity, file, line or "*", whether it need not be given)]."""
    return [(m.group(1), m.group(2) or "*", m.group(3) or "*", m.group(4) == "0" or m.group(2) == "optional") for m in ELSEWHERE.finditer(text)]


def in_file(expected, path, line):
    """Whether a diagnostic at `path` (ours), `line` is where `expected` (of expected_elsewhere) says."""
    _, name, at, _ = expected
    if name in ("*", "any", "optional"):
        return at == "*" or int(at) == line
    return ("/" + path.replace("\\", "/")).endswith("/" + name) and (at == "*" or int(at) == line)


def libcxx_skipped(args, folder, path, text, std, flags, includes):
    """The lines of the #if blocks that the test's standard does not compile, as the host's clang reads them; empty without one."""
    lines = text.splitlines()
    if not (args.clang and shutil.which(args.clang)) or not any(CONDITIONAL.match(line) for line in lines):
        return frozenset()
    _, clangs, blocks = marked_blocks(lines)
    copied = os.path.join(folder, "marks.cpp")
    end = len(lines) + 1
    with open(copied, "w", encoding="utf-8") as f:
        # (An older host's clang does not know a warning that clang has since 20.)
        f.write("\n".join(clangs).replace('__has_warning("-Winvalid-specialization")', "1") + f"\nuc_block_{end}\n")
    command = [args.clang, "-E", "-P", "-w", "-x", "c++", f"-std=c++{std}", "-nostdinc++", "-D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER"]
    command += [f"-I{i}" for i in includes] + [f for f in flags if f.startswith(("-D", "-f"))]
    _, out = sh([*command, copied], folder)
    marks = {int(n) for n in re.findall(r"\buc_block_(\d+)\b", out)}
    if end not in marks:  # (it did not read to the end)
        return frozenset()
    return frozenset(line for mark, of in blocks.items() if mark not in marks for line in of)


def run_libcxx_verify_test(args, relative):
    """One of libc++'s .verify.cpp tests: what it expects must be said at the line it expects it, or, of "@*:*", anywhere;
    and no error may be said that it does not expect. The wording is not compared, and neither are warnings nobody
    asked for (libc++'s runner turns on more warnings than we know)."""
    path = os.path.join(args.cache, LIBCXX, "test", relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    for tail, reason in LIBCXX_NOT_COUNTED:
        if relative.endswith(tail):
            return "not-counted", reason
    if relative.startswith("libcxx/assertions/") or re.search(r"ADDITIONAL_COMPILE_FLAGS:.*_LIBCPP_HARDENING_MODE", text):
        return "not-counted", "needs a hardening mode, which we do not compile in this suite"
    std, flags, why = libcxx_standard(text)
    if std is None:
        return "not-counted", why
    if any(f.startswith(("-fmodules", "-fcxx-modules")) for f in flags):
        return "not-counted", "a language, target or mode we do not compile"
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        # (libc++'s runner compiles with its warnings on, and so that headers give theirs too.)
        # (glibc's headers say a 64-bit type is "long", which is 32 bits for our target: not a mistake of the test.)
        write_libcxx_job(args, folder, path, std, [*flags, "-D_LIBCPP_HAS_NO_PRAGMA_SYSTEM_HEADER"])
        warn_flags = ["--strict", "-Wall", "-Wextra", "-Wno-c++11-narrowing", "-Wdeprecated-declarations", "-Wunused-result", "-Wunused-value", "-Wunused-comparison"]
        warn_flags += CLANG_DEFAULT_WARNINGS + [f for f in flags if f.startswith("-W")]
        rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True, warn_flags=warn_flags)
        if rc is None:
            return "crash", out[-800:]
        got, headers = collections.Counter(), []
        for m in re.finditer(r"^\s*(error|warning) (.*?)\((\d+)\): ", out, re.M):
            if os.path.realpath(m.group(2)) == os.path.realpath(path):
                got[(m.group(1), int(m.group(3)))] += 1
            else:
                headers.append((m.group(1), m.group(2), int(m.group(3))))
        root = os.path.join(args.cache, LIBCXX)
        skipped = libcxx_skipped(args, folder, path, text, std, flags, [os.path.join(HERE, "libcxx"), os.path.join(root, "include"), os.path.join(root, "test", "support"), os.path.dirname(path)])
        kept = "\n".join("" if number in skipped else line for number, line in enumerate(text.splitlines(), 1))
        expected, _ = expected_diagnostics(kept, {"expected"})
        labelled = labelled_diagnostics(kept, {"expected"})
        missed = sorted(set(expected) - set(got))
        elsewhere = expected_elsewhere(kept)
        # (What a header or "anywhere" is expected to say may also be said at a line of the test that expects nothing.)
        loose = headers + [(s, path, line) for s, line in got if (s, line) not in expected]
        for e in elsewhere:
            if not e[3] and not any(s == e[0] and in_file(e, f, line) for s, f, line in loose):
                missed.append((e[0], 0))
        missed = sorted(set(missed))
        unwanted = [(s, f, line) for s, f, line in loose if s == "error" and (f != path or (s, line) not in labelled)
                    and not any(e[0] == s and in_file(e, f, line) for e in elsewhere)]
        extra = [(f, line) for _, f, line in unwanted]
        ignored = any(f.startswith("-verify-ignore-unexpected") and ("=" not in f or "error" in f) for f in flags)
        if ignored:
            extra = []
        if missed:
            status = "missing-error" if any(s == "error" for s, _ in missed) else "missing-warning"
            return status, json.dumps({"miss": missed, "extra": len(extra)})
        if extra:
            return "unexpected-diagnostic", "\n".join(l.strip() for l in out.splitlines() if l.strip().startswith("error "))[:800]
        return "pass", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def run_libcxx_test(args, relative):
    path = os.path.join(args.cache, LIBCXX, "test", relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    for tail, reason in LIBCXX_NOT_COUNTED:
        if relative.endswith(tail):
            return "not-counted", reason
    for pattern, reason in LIBCXX_NOT_COUNTED_LIKE:
        if re.fullmatch(pattern, relative):
            return "not-counted", reason
    std, flags, why = libcxx_standard(text)
    if std is None:
        return "not-counted", why
    if any("%{LOCALE_CONV" in f for f in flags):
        return "not-counted", "needs a locale's separators, which libc++'s own runner reads from the machine"
    root = os.path.join(args.cache, LIBCXX)
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        write_libcxx_job(args, folder, path, std, flags)
        rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        return ("error", "\n".join(errors)[:800]) if errors else ("pass", "")
    finally:
        shutil.rmtree(folder, ignore_errors=True)


# Programs of other LLVM projects (lldb's test programs, compiler-rt's and libc++abi's tests): ordinary
# C and C++ that clang compiles, so any error of --check is a false positive. C++ is compiled
# against libc++'s headers as the libcxx suite is, C against the machine's C library.
PROGRAM_DIRS = ("llvm-project/lldb/test/API", "llvm-project/compiler-rt/test", "llvm-project/libcxxabi/test")
PROGRAM_SKIP = re.compile(r"/(Inputs|Unit|Darwin|Windows|macosx|iOS|Android|Fuchsia|FreeBSD|NetBSD|AIX|SunOS)/|-fsanitize|-fopenmp|\.test\b|XFAIL:|REQUIRES:.*\blinux\b|REQUIRES:\s*(?!x86|linux|asan|msan)\S*(arm|aarch64|riscv|ppc|win|darwin|apple|android|fuchsia|ios|hexagon|mips|s390|wasm|nvptx|amdgpu)|UNSUPPORTED:.*(linux|x86)|must have the following defined before it is included|-x\s*objective|-fobjc|#import\b|__attribute__\(\(objc|@interface|@implementation|-fmodules|CUDA|__global__|\bdispatch/|CoreFoundation|\bBlock_|\^\s*\(|<Foundation|<windows\.h>|<Windows\.h>")


def program_tests(cache):
    found = []
    for top in PROGRAM_DIRS:
        root = os.path.join(cache, top)
        for folder, dirs, files in os.walk(root):
            for name in files:
                if os.path.splitext(name)[1] in (".c", ".cpp", ".cc", ".cxx"):
                    found.append(os.path.relpath(os.path.join(folder, name), os.path.join(cache, "llvm-project")).replace(os.sep, "/"))
    return sorted(found)


PROGRAMS_NOT_COUNTED = (
    ("test/msan/Linux/syscalls.cpp", "(long)nullptr, with a long of 4 bytes in Windows's data model: clang for our target rejects it too"),
    ("test/fuzzer/CompressedTest.cpp", "a size_t* given as zlib's uLongf*, unsigned long, 4 bytes in Windows's data model: clang for our target rejects it too"),
    ("lang/cpp/dynamic-value/anonymous-b.cpp", "std::auto_ptr, which C++17 took away: clang rejects it too"),
    ("lang/cpp/dynamic-value/pass-to-base.cpp", "std::auto_ptr, which C++17 took away: clang rejects it too"),
    ("tools/lldb-server/register-reading/main.cpp", "64-bit values in a list of uint64_t, which the machine's C library says is unsigned long, 4 bytes in Windows's data model: they narrow, which clang for our target rejects too"),
    ("test/tsan/Linux/epoll_norace.cpp", "EPOLLIN | EPOLLET in the braced initializer of a uint32_t: with Windows's data model an enumeration is an int, so the value is negative and narrows, which clang for our target rejects too"),
    ("test/asan/TestCases/copy_container_annotations.cpp", "reinterpret_cast<uintptr_t> of a size_t, with uintptr_t as above: two integer types, which clang for our target rejects too"),
)


def run_program_test(args, relative):
    for tail, reason in PROGRAMS_NOT_COUNTED:
        if relative.endswith(tail):
            return "not-counted", reason
    path = os.path.join(args.cache, "llvm-project", relative)
    text = open(path, encoding="utf-8", errors="replace").read()
    m = PROGRAM_SKIP.search("/" + relative) or PROGRAM_SKIP.search(text) or OTHER_HOST.search(text)
    if m:
        return "not-counted", "a mode, target or host we do not compile: " + " ".join(m.group(0).split())
    cxx = not path.endswith(".c")
    root = os.path.join(args.cache, LIBCXX)
    folder = tempfile.mkdtemp(prefix="uc-conf-")
    try:
        llvm = os.path.join(args.cache, "llvm-project")
        includes = ([os.path.join(HERE, "libcxx"), os.path.join(root, "include"), os.path.join(llvm, "libcxxabi", "include")] if cxx else []) + [
            os.path.join(llvm, "compiler-rt", "include"), os.path.join(llvm, "compiler-rt", "lib"), os.path.join(llvm, "compiler-rt", "lib", "sanitizer_common"),
            os.path.join(llvm, "compiler-rt", "test", "sanitizer_common"), os.path.join(llvm, "compiler-rt", "test"),
            os.path.join(root, "test", "support"), os.path.dirname(path)]
        # (What the RUN lines define with -D, and what lldb's Makefiles do: "-DRT=\"%shared_libasan\"" is some string.)
        extra = LIBCXX_PREDEFINES + ("" if cxx else "#define __STDC__ 1\n") + "#define LLDB_TEST_API\n#define LLDB_DYLIB_EXPORT\n#define LLDB_DYLIB_IMPORT\n" + ("#define _GNU_SOURCE 1\n" if cxx else "")
        for run_line in re.findall(r"RUN:(.*)", text):
            for m in re.finditer(r"\s-D\s*([A-Za-z_]\w*)(?:=(\S*))?", run_line):
                value = (m.group(2) or "1").replace('\\"', '"')
                extra += f"#define {m.group(1)} {re.sub(r'%[A-Za-z_]+', 'x', value)}\n"
        write_job(folder, path, "c++" if cxx else "c", (std_defines("-std=c++17", True) if cxx else "") + extra, includes)
        job = [l for l in open(os.path.join(folder, "t.job")).read().split("\n") if l and not (l.startswith("S ") and l[2:].startswith(SYSROOT))]
        job += [f"S {os.path.join(args.cache, 'llvm-project', 'clang', 'lib', 'Headers')}", "S /usr/include", "S /usr/include/x86_64-linux-gnu"]
        with open(os.path.join(folder, "t.job"), "w") as f:
            f.write("\n".join(job) + "\n")
        rc, out = run_frontend(args.jcc_frontend, folder, ir=False, check=True)
        if rc is None:
            return "crash", out[-800:]
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        if any("file not found" in e for e in errors):
            return "not-counted", "needs a header this machine lacks"
        if errors and all("#error" in e for e in errors):
            return "not-counted", "the program says it does not support this platform"
        makefile = os.path.join(os.path.dirname(path), "Makefile")
        if errors and ("/BlocksRuntime/" in "/" + relative or (os.path.exists(makefile) and "-fblocks" in open(makefile, errors="replace").read())):
            return "not-counted", "needs -fblocks (Apple's blocks, ^), which our target does not enable: clang rejects it without that flag"
        if errors and any("static_assert" in e for e in errors):
            return "not-counted", "static_assert as an identifier in C: with Microsoft's extensions, our target's, it is a keyword (clang for our target rejects it too)"
        if errors and all("the width of a bit-field exceeds the width of its type" in e for e in errors):
            return "not-counted", "a bit-field of long wider than 32 bits: written for LP64, where long is 64 bits; with Windows's data model (long is 4 bytes) clang rejects it too"
        if errors and getattr(args, "clang", None) and shutil.which(args.clang):
            # (A program clang cannot compile on this machine either is not ours to compile: it needs a define
            # its Makefile gives, a platform's header, an extension of another target.)
            command = [args.clang, "-fsyntax-only", "-w", "-x", "c++" if cxx else "c", "-std=gnu++17" if cxx else "-std=gnu17", "-ferror-limit=1"]
            for line in extra.split("\n"):
                m = re.match(r"#define (\w+)(?: (.*))?$", line)
                if m:
                    command.append(f"-D{m.group(1)}={m.group(2) or '1'}")
            command += [f"-I{i}" for i in includes[2:] if os.path.isdir(i)] + [path]
            rc2, out2 = sh(command, folder)
            if rc2 != 0:
                return "not-counted", "clang: " + out2[-400:]
        return ("error", "\n".join(errors)[:800]) if errors else ("pass", "")
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def backend_candidate_name(args):
    mixed = "mixed." if args.mixed else ""
    if args.candidate in backends.LLVM_BACKENDS or args.candidate in backends.PRINTED_BACKENDS or args.candidate in OUR_OWN:
        return mixed + args.candidate
    if not args.candidate_name:
        sys.exit("conformance.py: a --candidate that is a command needs --candidate-name (its baseline's name)")
    return mixed + args.candidate_name


# The suites that --backend ours is for.
OUR_BACKEND_SUITES = ("torture", "singlesource", "singlesource-cxx", "msvc-stl")


def run(args):
    args.jcc_frontend = os.path.abspath(args.jcc_frontend) if args.jcc_frontend else None
    args.cache = os.path.abspath(args.cache)
    if args.backend == "ours":
        if args.suite not in OUR_BACKEND_SUITES:
            sys.exit(f"conformance.py: --backend ours is for {', '.join(OUR_BACKEND_SUITES)}")
        if args.suite in ("torture", "singlesource"):
            if os.name != "nt" or not args.jcc_frontend:
                sys.exit("conformance.py: --backend ours runs on Windows, with --jcc-frontend for the C suites (on Linux: the backend-* suites with --candidate ours)")
            args.jcc_backend = os.path.join(os.path.dirname(args.jcc_frontend), "jcc-backend.exe")
    suite_name = args.suite + (".backend-ours" if args.backend == "ours" else "")
    # (These two count more on Windows, where their programs link and read variable arguments as they were built to:
    # their runs there have baselines of their own.)
    if os.name == "nt" and args.backend != "ours" and args.suite in ("torture", "gxx-run"):
        suite_name = args.suite + "-windows"
    if args.suite == "singlesource-cxx":
        if os.name != "nt" or not args.jcc or not args.clang_cl:
            sys.exit("conformance.py: singlesource-cxx runs on Windows, in a developer prompt, with --jcc and --clang-cl")
        args.jcc = os.path.abspath(args.jcc)
        args.clang_cl = os.path.abspath(args.clang_cl)
        # (The shim reads its settings beside it: our frontend for every compile it can take.)
        with open(os.path.join(os.path.dirname(args.jcc), "jcc.cfg"), "w") as f:
            f.write(f"real_compiler = {args.clang_cl}\nfrontend = 1\n")
        root = os.path.join(args.cache, SINGLE_SOURCE)
        tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                       for top in SINGLE_SOURCE_CXX_DIRS for f, _, names in os.walk(os.path.join(root, top))
                       for n in names if n.endswith(".cpp") and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
        one = lambda t: run_single_source_cxx_test(args, os.path.join(root, t))
    elif args.suite == "msvc-stl":
        if os.name != "nt" or not args.jcc or not args.clang_cl:
            sys.exit("conformance.py: msvc-stl runs on Windows, in a developer prompt, with --jcc and --clang-cl")
        args.jcc = os.path.abspath(args.jcc)
        args.clang_cl = os.path.abspath(args.clang_cl)
        if not shutil.which(args.cl):
            sys.exit(f"conformance.py: msvc-stl needs cl.exe ({args.cl}): run it in a developer prompt")
        with open(os.path.join(os.path.dirname(args.jcc), "jcc.cfg"), "w") as f:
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
            sys.exit("conformance.py: the backend suites run on Linux x86-64 (jcc-objrun loads the objects)")
        args.objrun = os.path.abspath(args.objrun) if args.objrun else backends.default_objrun()
        if args.ir == "jcc" and not args.jcc_frontend and args.suite != "backend-cases":
            sys.exit("conformance.py: --ir jcc needs --jcc-frontend")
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
            tops, ending = (SINGLE_SOURCE_CXX_DIRS, ".cpp") if args.suite.endswith("-cxx") else (SINGLE_SOURCE_DIRS, ".c")
            tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                           for top in tops for f, _, names in os.walk(os.path.join(root, top))
                           for n in names if n.endswith(ending) and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
            one = lambda t: run_backend_program(args, os.path.join(root, t), ["-w"])
            suite_name = f"{args.suite}.{args.ir}-ir.{backend_candidate_name(args)}"
    elif args.suite == "torture":
        root = os.path.join(args.cache, TORTURE)
        tests = torture_tests(args.cache)
        one = lambda t: run_torture_test(args, os.path.join(root, t))
    elif args.suite in ("gxx-run", "gxx-accept"):
        run_it = args.suite == "gxx-run"
        tests = gxx_tests(args.cache, "run" if run_it else "compile")
        one = lambda t: run_gxx_test(args, t, run_it)
    elif args.suite == "gxx-errors":
        tests = gxx_tests(args.cache, "compile")
        one = lambda t: run_gxx_error_test(args, t)
    elif args.suite == "singlesource":
        root = os.path.join(args.cache, SINGLE_SOURCE)
        tests = sorted(os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")
                       for top in SINGLE_SOURCE_DIRS for f, _, names in os.walk(os.path.join(root, top))
                       for n in names if n.endswith(".c") and not SINGLE_SOURCE_SKIP.search("/" + os.path.relpath(os.path.join(f, n), root).replace(os.sep, "/")))
        one = lambda t: run_single_source_test(args, os.path.join(root, t))
    elif args.suite == "programs":
        tests = program_tests(args.cache)
        one = lambda t: run_program_test(args, t)
    elif args.suite == "libcxx":
        tests = libcxx_tests(args.cache)
        one = lambda t: run_libcxx_test(args, t)
    elif args.suite == "libcxx-verify":
        tests = libcxx_tests(args.cache, ".verify.cpp")
        one = lambda t: run_libcxx_verify_test(args, t)
    elif args.suite == "multisource":
        root = os.path.join(args.cache, MULTI_SOURCE)
        tests = multi_source_programs(root)
        one = lambda t: run_multi_source_test(args, os.path.join(root, t))
    elif args.suite == "multisource-cxx":
        root = os.path.join(args.cache, MULTI_SOURCE)
        tests = multi_source_cxx_programs(root)
        one = lambda t: run_multi_source_cxx_test(args, os.path.join(root, t))
    elif args.suite == "clang-accept":
        tests = verify_tests(args.cache)
        one = lambda t: run_accept_test(args, t)
    elif args.suite == "clang-valid":
        tests = valid_tests(args.cache)
        one = lambda t: run_valid_test(args, t)
    else:
        tests = verify_tests(args.cache)
        one = lambda t: run_verify_test(args, t)
    if args.only:
        tests = [t for t in tests if args.only in t]
    if args.skip:
        tests = [t for t in tests if not any(text in t for text in args.skip)]
    with ThreadPoolExecutor(args.jobs) as pool:
        results = list(pool.map(one, tests))
    out = {"suite": suite_name, "tests": {t: {"status": s, "detail": d} for t, (s, d) in zip(tests, results)}}
    if getattr(args, "shard", None):
        out["shard"] = args.shard
    with open(args.out, "w", encoding="utf-8") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    summarize(out)


# Why a test is left out, in four groups. The first that matches a test's reason (short_reason's) is its group, so a
# reason that names none is ours to fix (LEFT_OUT_RUNNER).
LEFT_OUT_OTHER = "not for JCC (another language, target or mode)"
LEFT_OUT_REFERENCE = "the reference compiler fails it too"
LEFT_OUT_ELSEWHERE = "for another suite"
LEFT_OUT_RUNNER = "our runner cannot run it yet"
LEFT_OUT_GROUPS = (LEFT_OUT_OTHER, LEFT_OUT_REFERENCE, LEFT_OUT_ELSEWHERE, LEFT_OUT_RUNNER)
LEFT_OUT = (
    # What we have not built, among reasons that otherwise read like another target's.
    (LEFT_OUT_RUNNER, r"header (is )?missing|does not link here|needs Windows|skips the whole file"
                      r"|do not compile: -(E$|ast-|analyze|rewrite|dump|fdump|fsanitize|fprofile|fcoverage|flto|mllvm)"
                      r"|host we do not compile: (-fsanitize|/Unit/)"
                      r"|needs a target: .*(x86_64|c\+\+|concepts)|a feature we do not model: (locale|long_tests|large_tests|c\+\+experimental|libcpp|no-|\?)"),
    (LEFT_OUT_REFERENCE, r"does not give its errors"),
    (LEFT_OUT_ELSEWHERE, r"^expects no error$|^expects diagnostics|^no %clang_cc1 -verify RUN line$|^every run expects diagnostics"),
    (LEFT_OUT_REFERENCE, r"clang(-cl|\+\+)? rejects|clang(-cl)?'s program|rejects it|clang says|clang for (Windows|our target)|for Windows"
                         r"|Windows's (ABI|data model|folders)|32 bits here|4 bytes here|takes it for 4|host we do not compile: XFAIL"),
    (LEFT_OUT_OTHER, r"we do not (compile|run on)|needs a host|needs a target|no standard it supports|expected to fail|C\+\+98|-fblocks"
                     r"|needs -std=c90|not a test|\.cxx files|-remap-file|-funknown-anytype|does not support this platform"
                     r"|^needs (arm|dfp)|a feature we do not model"),
)


def short_reason(detail):
    """A test's reason for being left out, without what is particular to it, so that tests with the same one add up."""
    first = detail.split("\n")[0]
    if first.startswith(("clang:", "clang++:", "clang's program:", "clang-cl's program:")):
        who = first.split(":")[0]
        if "file not found" in detail:
            return f"{who}: a header is missing"
        if re.search(r"undefined reference|unresolved external|linker command failed", detail):
            return f"{who} does not link here"
        return who + " fails it" if "program" in who else who + " rejects it"
    return "a header is missing" if re.match(r"needs a (system )?header", first) else first[:160]


def left_out_group(reason):
    return next((group for group, pattern in LEFT_OUT if re.search(pattern, reason)), LEFT_OUT_RUNNER)


def left_out(results):
    """Lines that say how many tests a run left out, by group, with each group's most common reasons."""
    reasons = collections.Counter(short_reason(r["detail"]) for r in results["tests"].values() if r["status"] == "not-counted")
    groups = collections.defaultdict(list)
    for reason, n in reasons.most_common():
        groups[left_out_group(reason)].append((reason, n))
    lines = []
    for group in LEFT_OUT_GROUPS:
        if groups[group]:
            lines.append(f"  left out, {group}: {sum(n for _, n in groups[group])}")
            lines += [f"    {n:5} {reason}" for reason, n in groups[group][:8]]
    return lines


def summarize(results):
    counts = collections.Counter(r["status"] for r in results["tests"].values())
    counted = sum(n for s, n in counts.items() if s != "not-counted")
    print(f"{results['suite']}: {counts['pass']} of {counted} pass ({100 * counts['pass'] / max(counted, 1):.1f}%), "
          f"{counts['not-counted']} not counted; " + ", ".join(f"{s} {n}" for s, n in counts.most_common() if s not in ("pass", "not-counted")))
    # (Why LLVM made objects our backend was asked for: each reason, and how many programs have it.)
    llvm = [r["detail"] for r in results["tests"].values() if r["status"] == "llvm"]
    reasons = collections.Counter(line for detail in llvm for line in set(detail.splitlines()) if not line.startswith("in "))
    for reason, n in reasons.most_common(30):
        print(f"  LLVM made an object of {n} programs: {reason}")
    beyond = [r["status"] for r in results["tests"].values() if r["detail"].startswith(STL_NO_CLANG_CL)]
    if beyond:
        print(f"  of those, clang-cl cannot build {len(beyond)}: {beyond.count('pass')} of them pass")
    lines = left_out(results)
    print("\n".join(lines))
    # (As an annotation too, which can be read off a CI run without its log.)
    if lines and os.environ.get("GITHUB_ACTIONS"):
        totals = [line.strip() for line in lines if line.startswith("  left out")]
        print(f"::notice title=Left out of {results['suite']}::" + "%0A".join(totals))


def show(args):
    """Every test that does not pass, with why: for a run whose results file cannot be fetched."""
    results = json.load(open(args.results, encoding="utf-8"))
    for t, r in sorted(results["tests"].items(), key=lambda x: (x[1]["status"], x[0])):
        if r["status"] != "pass" or r["detail"].startswith(STL_NO_CLANG_CL):
            print(f"{r['status']}: {t}\n    " + r["detail"].strip().replace("\n", "\n    "))
    return 0


def check(args):
    results = json.load(open(args.results, encoding="utf-8"))
    baseline_path = os.path.join(HERE, "baseline", results["suite"] + ".txt")
    passing = sorted(t for t, r in results["tests"].items() if r["status"] == "pass")
    if args.update:
        if results.get("shard") and os.path.exists(baseline_path):
            # (A shard says nothing about the tests it did not run: they stay as they are.)
            passing = sorted(set(passing) | set(open(baseline_path, encoding="utf-8").read().split()) - set(results["tests"]))
        with open(baseline_path, "w", encoding="utf-8", newline="\n") as f:
            f.write("".join(t + "\n" for t in passing))
        summarize(results)
        print(f"wrote {baseline_path}")
        return 0
    if not os.path.exists(baseline_path):
        print(f"no baseline {os.path.relpath(baseline_path, REPO)} yet, so nothing can be lost: check --update writes it")
    before = set(open(baseline_path, encoding="utf-8").read().split()) if os.path.exists(baseline_path) else set()
    now = set(passing)
    # (A run of part of a suite, a shard, answers for the tests it ran.)
    lost = sorted(t for t in before - now if (args.only is None or args.only in t) and not any(text in t for text in args.skip or ()) and
                  (not results.get("shard") or t in results["tests"]))
    # (One whose reference failed this time, clang's own program timing out on a busy machine:
    # ours was not run, so it is not known to be lost. Said, but not counted against the change.)
    unchecked = [t for t in lost if results["tests"].get(t, {}).get("status") == "not-counted" and results["tests"][t].get("detail", "").startswith(("clang's program:", "clang-cl's program:", "clang:"))]
    lost = [t for t in lost if t not in unchecked]
    summarize(results)
    for t in sorted(now - before):
        print(f"now passes: {t}")
    for t in unchecked:
        print(f"not checked this time: {t}\n    " + results["tests"][t]["detail"].replace("\n", "\n    "))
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
    p.add_argument("suite", choices=["torture", "singlesource", "multisource", "multisource-cxx", "singlesource-cxx", "msvc-stl", "clang-verify", "clang-accept", "clang-valid", "programs", "libcxx", "libcxx-verify", "gxx-run", "gxx-accept", "gxx-errors",
                                    "backend-torture", "backend-singlesource", "backend-singlesource-cxx", "backend-cases"])
    p.add_argument("--objrun", help="backend suites: jcc-objrun (default: the one in build/)")
    p.add_argument("--reference", default="llvm-O2", help="backend suites: the backend whose object is right (tools/backend/backends.py)")
    p.add_argument("--candidate", default="llvm-O0", help="backend suites: the backend under test: llvm-O0, llvm-O1, llvm-O2, printed-O0, printed-O2, interp (our interpreter), or a command with {in} and {out}")
    p.add_argument("--candidate-timeout", type=int, help="backend suites: seconds the candidate's program may run (default 360; 1800 for interp)")
    p.add_argument("--candidate-name", help="backend suites: what a --candidate command is called in the suite's name and baseline")
    p.add_argument("--mixed", action="store_true",
                   help="backend suites: the candidate compiles a random half of each module's functions and the reference the rest, in one program")
    p.add_argument("--ir", choices=["clang", "jcc"], default="clang", help="backend suites: whose module of each C program the backends compile")
    p.add_argument("--backend", choices=["llvm", "ours"], default="llvm", help="torture, singlesource, singlesource-cxx, msvc-stl, on Windows: who makes our objects")
    p.add_argument("--shard", help="msvc-stl: k/n, every n-th test from the k-th")
    p.add_argument("--cache", required=True)
    p.add_argument("--jcc-frontend", help="jcc-frontend (every suite but singlesource-cxx)")
    p.add_argument("--jcc", help="singlesource-cxx: jcc.exe (jcc-shim.exe), which sends compiles to our frontend")
    p.add_argument("--clang-cl", help="singlesource-cxx: LLVM's clang-cl, the reference and the linker")
    p.add_argument("--clang", default="clang")
    p.add_argument("--cl", default="cl", help="msvc-stl: MSVC's compiler, for a test clang-cl cannot build")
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
