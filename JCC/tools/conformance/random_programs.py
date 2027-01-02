#!/usr/bin/env python3
"""Random valid C++ programs through our frontend, compared with clang.

    python3 tools/conformance/random_programs.py run --jcc-frontend <exe> --objrun <exe> --clang <clang 20.1.8> \\
        [--seconds N] [--seed N] [--count N] [--out DIR] [GENERATOR ...]
    python3 tools/conformance/random_programs.py check --jcc-frontend <exe> --objrun <exe> --clang <clang> FILE ...
    python3 tools/conformance/random_programs.py list

Each file in generators/ is a program run as "<generator> SEED COUNT" that prints COUNT cases about one part of the
language, so a failure is made again from its generator and seed. A case starts with a line "%% name" and is one of:

    int run();                          its result and what it prints must be what clang's build gives
    common lines, "%%A", "%%B"          two files of one program: every mix of our objects and clang's must run alike
    a program with its own main         (a generator whose output has no "%%" line prints one such case)

A case with a line "// C++23" is compiled as C++23, one with a line "// C" as C, the others as C++20.

`run` goes round the generators (all of them, or those named), --count cases at a time with the next seed each round,
until the time is up; with --seconds 0 it does one round. `check` compares the cases of the files given.

A case fails when we report an error, crash, leave a function not generated, write a module clang's back end refuses, or
make a program that behaves differently at -O0 or -O2. One clang refuses, or whose own two builds differ from each
other, is not counted. A failing case is written to --out as <generator>-<seed>-<name>.txt, which `check` takes. To make one from the log of the
nightly run again: `run --seed <seed> --count 40 <generator>`.
Exits 1 if any case failed, or if a generator failed or gave no case that counts. known_failures.txt lists failures that
are being worked on (a generator and a regular expression for the reason): `run` counts those apart and does not print
them, and names the lines that matched nothing. --all ignores the list.

The clang must be the version we match, 20.1.8 (tools/conformance/install_clang.sh): older ones differ from it in ways
that look like our mistakes.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile
import time
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
GENERATORS = HERE / "generators"
KNOWN_FAILURES = HERE / "known_failures.txt"
PREDEFINES = HERE.parent.parent / "tests" / "conformance" / "sysroot" / "predefines_cxx.h"
PREDEFINES_C = PREDEFINES.with_name("predefines_c.h")
CLANG_VERSION = "20.1.8"
TARGET = "--target=x86_64-pc-windows-msvc"
CXX = [TARGET, "-std=c++20", "-mavx2", "-fexceptions", "-fcxx-exceptions", "-fsized-deallocation", "-w"]
CXX23 = [option.replace("c++20", "c++23") for option in CXX]
CXX17 = [option.replace("c++20", "c++17") for option in CXX] + ["-fdelayed-template-parsing"]  # (as clang-cl has it before C++20)
C = [TARGET, "-x", "c", "-mavx2", "-w"]
MAIN_IN_C = '\nint main(void) { int r = run(); printf("\\nrun() gave %d\\n", r); return 0; }\n'
MAIN = '\nextern "C" int printf(const char*, ...);\nint main() { int r = run(); printf("\\nrun() gave %d\\n", r); return 0; }\n'
TIMEOUT = 60

# Exit codes of a program that broke (SIGILL, SIGBUS, SIGFPE, SIGSEGV), and of jcc-objrun when it cannot load one
# (OBJRUN_REFUSED). One that calls abort or terminate is a result.
CRASHES = (-4, -7, -8, -11, 120)

# Which file's object comes from whom ("c" clang, "u" ours) and at which optimization level.
ONE_FILE = [("u0",), ("u2",)]
TWO_FILES = [("u0", "c0"), ("c0", "u0"), ("u0", "u0"), ("u2", "c2"), ("c2", "u2"), ("u2", "u2")]


def run(command, **options):
    """(exit code, standard output, standard error); the code is None when the time is up"""
    try:
        r = subprocess.run([str(c) for c in command], capture_output=True, text=True, errors="replace", timeout=TIMEOUT, **options)
        return r.returncode, r.stdout, r.stderr
    except subprocess.TimeoutExpired:
        return None, "", "timed out"


def in_c(text):
    return re.search(r"^// C$", text, re.M) is not None


def split_cases(text):
    """[(name, [the text of each file])]"""
    parts = re.split(r"^%% ?(?![AB]$)(.*)\n", text, flags=re.M)
    common = parts[0]
    if len(parts) == 1:
        return [("program", [text])] if text.strip() else []
    cases = []
    for name, body in zip(parts[1::2], parts[2::2]):
        if "%%A\n" in body:
            shared, rest = body.split("%%A\n")
            cases.append((name, [common + shared + half for half in rest.split("%%B\n")]))
        else:
            source = common + body
            cases.append((name, [source if re.search(r"\bint main\(", source) else source + (MAIN_IN_C if in_c(source) else MAIN)]))
    return cases


def first_error(text):
    lines = text.splitlines()
    return next((l.strip() for l in lines if "error" in l), lines[-1].strip() if lines else "no message")[:300]


def check_case(tools, folder, files):
    """("ok" | "FAIL" | "not counted", why)"""
    folder.mkdir(parents=True)
    names = [f"f{i}" for i in range(len(files))]
    c = in_c(files[0])
    ending = "c" if c else "cpp"
    for name, text in zip(names, files):
        (folder / f"{name}.{ending}").write_text(text)
    cxx23 = any(re.search(r"^// C\+\+23$", text, re.M) for text in files)
    cxx17 = any(re.search(r"^// C\+\+17$", text, re.M) for text in files)
    predefines = PREDEFINES_C if c else PREDEFINES
    if cxx23:
        predefines = folder / "predefines.h"
        predefines.write_text(re.sub(r"^(#define (?:_MSVC_LANG|__cplusplus)) .*", r"\1 202302L", PREDEFINES.read_text(), flags=re.M))
    if cxx17:
        predefines = folder / "predefines.h"
        text = re.sub(r"^#define __cpp_(?:aggregate_paren_init|char8_t|concepts|consteval|impl_coroutine) .*\n", "", PREDEFINES.read_text(), flags=re.M)
        predefines.write_text(re.sub(r"^(#define (?:_MSVC_LANG|__cplusplus)) .*", r"\1 201703L", text, flags=re.M))
    # clang's side first: a case it refuses is not ours to compile.
    for name in names:
        for level in "02":
            code, _, err = run([tools.clang, *(C if c else CXX23 if cxx23 else CXX17 if cxx17 else CXX), "-O" + level, "-c", f"{name}.{ending}", "-o", f"{name}.c{level}.o"], cwd=folder)
            if code != 0:
                return "not counted", "clang: " + first_error(err)

    def result(mix):
        code, out, err = run([tools.objrun, "--entry", "main", *(f"{n}.{m}.o" for n, m in zip(names, mix))], cwd=folder)
        return code, out, (first_error(err) if code else "")

    want = result(("c0",) * len(names))
    if want[0] is None or want[0] in CRASHES or result(("c2",) * len(names))[:2] != want[:2]:
        return "not counted", "clang's own builds crash, differ or do not end"

    for name in names:
        (folder / f"{name}.job").write_text(f"cwd {folder}\nmain {name}.{ending}\npredefines {predefines}\ndate Jan  1 2026\ntime 00:00:00\n")
    (folder / "jobs").write_text("".join(f"{folder / name}.job\t{folder / name}\n" for name in names))
    code, out, err = run([tools.jcc_frontend, "--jobs", folder / "jobs", "--ir", "--no-debug-info"], cwd=folder)
    said = out + err
    if code not in (0, 1):
        return "FAIL", f"our frontend ended with {code}: {first_error(err)}"
    error = re.search(r"^\s+error .*", said, re.M)
    if error:
        return "FAIL", "false " + error[0].strip()[:300]
    for name in names:
        module = folder / f"{name}.ll"
        if not module.exists():
            return "FAIL", "no module: " + first_error(said)
        missing = re.search(r"^; .*not generated.*", module.read_text(errors="replace"), re.M)
        if missing:
            return "FAIL", missing[0][:300]
        for level in "02":
            code, _, err = run([tools.clang, TARGET, "-mavx2", "-w", "-O" + level, "-c", f"{name}.ll", "-o", f"{name}.u{level}.o"], cwd=folder)
            if code != 0:
                return "FAIL", "clang refuses our module: " + first_error(err)
    for mix in TWO_FILES if len(names) == 2 else ONE_FILE:
        got = result(mix)
        if got[:2] != want[:2]:
            return "FAIL", f"{'+'.join(mix)} gives " + difference(got, want)
    return "ok", ""


def difference(got, want):
    """Ours and clang's (exit code, output, error), from a little before the place where they part"""
    if got[0] != want[0]:
        return f"exit code {got[0]} {got[2]}, clang {want[0]}"
    at = max(0, len(os.path.commonprefix([got[1], want[1]])) - 40)
    return f"{got[1][at:at + 120]!r}, clang {want[1][at:at + 120]!r}"


def generate(tools, name, seed, count, work):
    """The cases a generator prints. Those that ask clang about a line find ours first on PATH."""
    env = dict(os.environ, PATH=f"{work}{os.pathsep}{os.environ['PATH']}", TMPDIR=str(work))
    code, out, err = run([sys.executable, GENERATORS / f"{name}.py", seed, count], env=env, cwd=work)
    if code != 0:
        raise RuntimeError(first_error(err))
    return out


def read_known_failures():
    """[(generator, regular expression)]"""
    lines = (line.split("#")[0].strip() for line in KNOWN_FAILURES.read_text().splitlines())
    return [tuple(line.split(None, 1)) for line in lines if line]


def compare(tools, pool, work, label, text, total, known=(), seen=None):
    """Checks the cases of one text; returns how many counted, and prints and saves those that fail and are not known
    (the patterns that matched go into `seen`)."""
    cases = split_cases(text)
    with tempfile.TemporaryDirectory(dir=work) as folder:
        answers = list(pool.map(lambda c: check_case(tools, Path(folder) / str(c[0]), c[1][1]), enumerate(cases)))
    for (name, files), (status, why) in zip(cases, answers):
        match = next((k for k in known if re.search(k, why)), None) if status == "FAIL" else None
        if match is not None:
            status = "known"
            seen.add(match)
        total[status] += 1
        if status == "FAIL":
            saved = tools.out / f"{label}-{re.sub(r'[^A-Za-z0-9_]+', '_', name)[:60]}.txt"
            body = "%%A\n" + "%%B\n".join(files) if len(files) == 2 else files[0]
            saved.write_text(f"%% {name}\n{body}")
            print(f"FAIL {label} {name}: {why}\n     {saved}", flush=True)
        elif status == "not counted" and tools.verbose:
            print(f"not counted {label} {name}: {why}", flush=True)
    return sum(status != "not counted" for status, _ in answers)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("command", choices=["run", "check", "list"])
    p.add_argument("names", nargs="*", help="run: generators; check: files of cases")
    p.add_argument("--jcc-frontend")
    p.add_argument("--objrun")
    p.add_argument("--clang", default="/opt/clang20/bin/clang")
    p.add_argument("--seconds", type=float, default=0)
    p.add_argument("--seed", type=int, default=1)
    p.add_argument("--count", type=int, default=40, help="cases a generator makes at a time")
    p.add_argument("--jobs", type=int, default=os.cpu_count())
    p.add_argument("--out", type=Path, default=Path("random-program-failures"))
    p.add_argument("--all", action="store_true", help="also report the failures in known_failures.txt")
    p.add_argument("--verbose", action="store_true", help="also say why a case was not counted")
    tools = p.parse_args()
    known = sorted(f.stem for f in GENERATORS.glob("*.py"))
    if tools.command == "list":
        print("\n".join(known))
        return 0
    if not tools.jcc_frontend or not tools.objrun:
        p.error("--jcc-frontend and --objrun are needed")
    tools.jcc_frontend, tools.objrun, tools.clang = (os.path.abspath(x) for x in (tools.jcc_frontend, tools.objrun, tools.clang))
    if f"version {CLANG_VERSION}" not in run([tools.clang, "--version"])[1]:
        p.error(f"{tools.clang} is not clang {CLANG_VERSION}")
    tools.out.mkdir(parents=True, exist_ok=True)
    total = Counter()
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(tools.jobs) as pool:
        work = Path(tmp)
        for name in ("clang", "clang++"):
            (work / name).symlink_to(tools.clang if name == "clang" else tools.clang.removesuffix("++") + "++")
        if tools.command == "check":
            if not tools.names:
                p.error("no files given")
            for f in tools.names:
                compare(tools, pool, work, Path(f).stem, Path(f).read_text(), total)
            broken = []
        else:
            unknown = set(tools.names) - set(known)
            if unknown:
                p.error("no generator " + ", ".join(sorted(unknown)))
            names, seed, end = tools.names or known, tools.seed, time.monotonic() + tools.seconds
            counted, trouble = Counter(), {}
            known_failures = [] if tools.all else [k for k in read_known_failures() if k[0] in names]
            seen = {name: set() for name in names}
            while True:
                for name in names:
                    if seed > tools.seed and time.monotonic() >= end:
                        break
                    try:
                        text = generate(tools, name, seed, tools.count, work)
                    except RuntimeError as e:
                        trouble[name] = f"seed {seed}: {e}"
                        continue
                    counted[name] += compare(tools, pool, work, f"{name}-{seed}", text, total,
                                             [pattern for generator, pattern in known_failures if generator == name], seen[name])
                seed += 1
                if time.monotonic() >= end:
                    break
            broken = [f"{n}: {trouble.get(n, 'no case counted')}" for n in names if n in trouble or not counted[n]]
            print(f"seeds {tools.seed} to {seed - 1}; cases by generator: " + ", ".join(f"{n} {counted[n]}" for n in names))
            for name, pattern in known_failures:
                if pattern not in seen[name]:
                    print(f"known_failures.txt: nothing matched \"{name} {pattern}\" this time")
    for line in broken:
        print("GENERATOR FAILED " + line)
    print(f"{total['ok'] + total['FAIL'] + total['known']} cases compared: {total['FAIL']} failed, "
          f"{total['known']} known failures; {total['not counted']} not counted")
    return 1 if total["FAIL"] or broken or not (total["ok"] or total["known"]) else 0


if __name__ == "__main__":
    sys.exit(main())
