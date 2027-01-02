"""Programs that include libc++'s headers, run beside clang at O0 and O2.

    python3 tools/conformance/libcxx_programs/run.py --jcc-frontend <exe> --objrun <exe> --clang <clang++ 20> \\
        --cache <conformance cache> [--seed S --count N] [--out DIR] [FILE ...]

No other generator includes a header, and a library used in a new way is what real code is. With --count the programs
are written by generator.py; otherwise the files given are run, or those of programs/. libc++ is taken from the
cache's llvm-project, without threads, locales and wide characters; support/runtime.cpp stands in for its library
(add what a program lacks there). A program is a fault where ours gives an error, leaves a function out, or prints or
exits otherwise than clang's does. Those are kept in --out. Exit 1 if there is one.
"""

import argparse
import concurrent.futures
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
CONFORMANCE = os.path.join(ROOT, "tests", "conformance")
TARGET = "--target=x86_64-pc-windows-msvc"

sys.path.insert(0, CONFORMANCE)
sys.path.insert(0, HERE)
import conformance  # noqa: E402
import generator  # noqa: E402


def run(command, timeout=120, cwd=None):
    try:
        r = subprocess.run(command, capture_output=True, timeout=timeout, cwd=cwd)
    except subprocess.TimeoutExpired:
        return "timeout", ""
    return r.returncode, (r.stdout + r.stderr).decode("utf-8", "replace")


class Setup:
    """The headers, predefines and runtime every program is built with, in a folder of their own."""

    def __init__(self, args):
        self.args = args
        self.work = tempfile.mkdtemp(prefix="uc-libcxx-")
        libcxx = os.path.join(args.cache, "llvm-project", "libcxx", "include")
        if not os.path.isfile(os.path.join(libcxx, "vector")):
            sys.exit("no libc++ headers in " + libcxx)
        # (This program's libc++: nothing that needs an operating system.)
        config = os.path.join(self.work, "config")
        os.makedirs(config)
        site = open(os.path.join(CONFORMANCE, "libcxx", "__config_site")).read()
        off = "THREADS|MONOTONIC_CLOCK|TERMINAL|FILESYSTEM|RANDOM_DEVICE|LOCALIZATION|UNICODE|WIDE_CHARACTERS|TIME_ZONE_DATABASE|THREAD_API_PTHREAD"
        with open(os.path.join(config, "__config_site"), "w") as f:
            f.write(re.sub(r"(_LIBCPP_HAS_(?:%s)) 1" % off, r"\1 0", site))
        shutil.copy(os.path.join(CONFORMANCE, "libcxx", "__assertion_handler"), config)
        resource = run([args.clang, "-print-resource-dir"])[1].strip()
        self.includes = [config, os.path.join(HERE, "support", "before"), libcxx, os.path.join(resource, "include"),
                         os.path.join(HERE, "support", "after"), os.path.join(conformance.SYSROOT, "include")]
        own = ["_LIBCPP_DISABLE_EXTERN_TEMPLATE", "_LIBCPP_PROVIDES_DEFAULT_RUNE_TABLE"]
        predefines = open(os.path.join(conformance.SYSROOT, "predefines_cxx.h")).read()
        predefines += conformance.std_defines("-std=c++23", True) + conformance.LIBCXX_PREDEFINES
        predefines = "\n".join(line for line in predefines.split("\n") if not re.match(r"#define (_WIN32|_WIN64|_MSC_\w+|_MSVC_\w+) ", line))
        self.predefines = os.path.join(self.work, "predefines.h")
        with open(self.predefines, "w") as f:
            f.write(predefines + "".join(f"\n#define {name} 1" for name in own) + "\n")
        self.flags = [TARGET, "-nostdinc", "-std=c++23", "-fexceptions", "-fcxx-exceptions", "-w", "-U_WIN32", "-U_WIN64", "-U_MSC_VER",
                      *["-D" + name for name in own], *sum([["-isystem", i] for i in self.includes], [])]
        self.runtime = os.path.join(self.work, "runtime.obj")
        rc, out = run([args.clang, *self.flags, "-c", os.path.join(HERE, "support", "runtime.cpp"), "-o", self.runtime], 600)
        if rc != 0:
            sys.exit("the runtime does not compile:\n" + out[-2000:])


def one(setup, path):
    """(status, detail) of the program at `path`."""
    args = setup.args
    folder = tempfile.mkdtemp(dir=setup.work)
    try:
        main = os.path.abspath(path)
        theirs = {}
        for level in ("0", "2"):
            obj = os.path.join(folder, f"clang{level}.obj")
            rc, out = run([args.clang, *setup.flags, f"-O{level}", "-c", main, "-o", obj], 300)
            if rc != 0:
                return "clang rejects it", "\n".join(line for line in out.splitlines() if "error" in line)[:1500]
            theirs[level] = run([args.objrun, "--entry", "main", obj, setup.runtime], 30)
        job = os.path.join(folder, "x.job")
        with open(job, "w") as f:
            lines = [f"cwd {folder}", f"main {main}", *[f"S {i}" for i in setup.includes], f"predefines {setup.predefines}", "lang c++",
                     "date Jan  1 2026", "time 00:00:00"]
            f.write("\n".join(lines) + "\n")
        with open(os.path.join(folder, "x.list"), "w") as f:
            f.write(f"{job}\t{folder}/ours\n")
        rc, out = run([args.jcc_frontend, "--jobs", os.path.join(folder, "x.list"), "--ir", "--no-debug-info"], 300)
        errors = [line.strip() for line in out.splitlines() if line.strip().startswith("error ")]
        module = os.path.join(folder, "ours.ll")
        if errors:
            return "error", "\n".join(errors[:5])
        if rc != 0 or not os.path.isfile(module):
            return "crash", f"the frontend ends with {rc}\n{out[-800:]}"
        left = [line[2:].strip() for line in open(module, errors="replace") if line.startswith("; not generated:")]
        # (std::format's writer of a 128-bit integer is not made yet: the evaluator holds constants of 64 bits. A program
        # that formats none does not call it, so the rest of the program is still compared.)
        left = [line for line in left if not ("$__format_integer@_L" in line or "$__format_integer@_M" in line)]
        if left:
            return "not generated", "\n".join(left[:5])
        for level in ("0", "2"):
            obj = os.path.join(folder, f"ours{level}.obj")
            rc, out = run([args.clang, TARGET, "-w", f"-O{level}", "-c", module, "-o", obj], 300)
            if rc != 0:
                return "bad module", out[-1500:]
            ours = run([args.objrun, "--entry", "main", obj, setup.runtime], 30)
            if ours != theirs[level]:
                if "undefined symbol" in theirs[level][1]:
                    return "runtime lacks", theirs[level][1][:600]
                return f"differs at O{level}", f"ours {ours[0]}: {ours[1][:700]}\nclang {theirs[level][0]}: {theirs[level][1][:700]}"
            if "undefined symbol" in ours[1]:
                return "runtime lacks", ours[1][:600]
        return "ok", ""
    finally:
        shutil.rmtree(folder, ignore_errors=True)


def main():
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("--jcc-frontend", required=True)
    p.add_argument("--objrun", required=True)
    p.add_argument("--clang", required=True, help="clang++ 20")
    p.add_argument("--cache", required=True, help="the conformance suites' cache, which holds llvm-project")
    p.add_argument("--seed", type=int, default=1)
    p.add_argument("--count", type=int, default=0)
    p.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    p.add_argument("--out", help="where the programs that are faults are kept")
    p.add_argument("files", nargs="*")
    args = p.parse_args()
    for name in ("jcc_frontend", "objrun", "clang", "cache"):
        setattr(args, name, os.path.abspath(getattr(args, name)))
    setup = Setup(args)
    try:
        files = list(args.files)
        for seed in range(args.seed, args.seed + args.count):
            path = os.path.join(setup.work, f"program_{seed}.cpp")
            with open(path, "w") as f:
                f.write(generator.program(seed))
            files.append(path)
        if not files:
            files = sorted(glob.glob(os.path.join(HERE, "programs", "*.cpp")))
        faults = 0
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            for path, (status, detail) in zip(files, pool.map(lambda f: one(setup, f), files)):
                if status == "ok":
                    continue
                faults += 1
                print(f"{os.path.basename(path)}: {status}\n{detail}\n", flush=True)
                if args.out:
                    os.makedirs(args.out, exist_ok=True)
                    shutil.copy(path, args.out)
        print(f"{len(files)} programs, {faults} faults")
        return 1 if faults else 0
    finally:
        shutil.rmtree(setup.work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
