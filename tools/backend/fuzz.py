#!/usr/bin/env python3
r"""Random C programs through two backends, compared (docs/backend-bisect.md).

    python3 tools/backend/fuzz.py setup --tools <dir>
    python3 tools/backend/fuzz.py run --tools <dir> --work <dir> --good llvm-O2 --bad llvm-O0 \
        [--seconds N | --count N] [--seed N] [--generator csmith|yarpgen|both] [--ucc-frontend <exe>]
    python3 tools/backend/fuzz.py check --tools <dir> --work <dir> --good ... --bad ... <program.c> [more.c]

`setup` fetches Csmith and YARPGen at the commits pinned below and builds them (git, cmake and a
C++ compiler are needed).

`run` makes programs until the time or the count is up. Each program is made from a seed, so a
failure is made again from its generator and seed. A program is compiled once to a module for
x86_64-pc-windows-msvc, by clang with LLVM's passes off (the form our frontend writes) and, with
--ucc-frontend, by our frontend as well. Each module is built by the reference backend (--good)
and by the other (--bad), and both programs are run. Both generators make programs with no
undefined behaviour that print a checksum of their variables, so the two must print the same.

A program whose reference build does not compile, link or finish in --timeout seconds is not
counted. One the other backend's build does not finish in that time is run again with three times
as long. If it still has not ended, the question is whether it is slow or will never end, and
from outside a program the two look the same: LLVM -O0 can take minutes over a loop -O2 removes.
So the module is built once more, by the slowest backend that is known to be right (--slowest,
LLVM -O0 by default), and run with the same patience. If that program ends, the other backend's
program had the time to end and did not: it is a "hang", a failure like a difference, saved and
bisected the same way. If the slowest backend's program does not end either (or it is the backend
under test), the program is "timed out", counted apart and not a failure.
A module the other backend cannot compile is a "fallback", counted apart, but one that makes it
crash is a "crash", a failure too. A difference
is saved under <work>/failures/<generator>-<seed>-<frontend>, with the sources, the modules and
what each program printed, then bisected to a function (bisect_backends.py): report.md there
names it. With --file-issues <owner/repo>, the first few differences of a run are filed as
issues labelled "backend" (through `gh`), unless one with the same title is open.

The run prints its counts, writes them to <work>/summary.json, and exits 1 if any program
differed.

How programs run, one of:
  (default)     The module is retargeted to this machine and linked by clang, as
                tests/conformance/conformance.py runs programs off Windows.
  --runner CMD  The objects are made for Windows and CMD runs them, with {objects} in it. When one
                of the backends is our own (`ours`, `ours-opt`), CMD is ucc-objrun unless given.

`check` does one program from its source files: exit status 0 when the backends differ and 1 when
they agree. It is the test a source reducer (cvise, creduce) wants: `--reduce` on `run` starts one
on each failure if it is installed, keeping only programs that still differ and that clang's
sanitizers find no undefined behaviour in.
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(REPO, "tests", "conformance"))
import backends  # noqa: E402
import bisect_backends  # noqa: E402
import conformance  # noqa: E402  (the small C library headers, retargeting, our frontend's jobs)

PINS = {
    "csmith": ("https://github.com/csmith-project/csmith.git", "0cdc710315cfee9035e22ef4363ca479270d1934"),
    "yarpgen": ("https://github.com/intel/yarpgen.git", "95bbeab657f1dbcbc37d3b55c6f06455aed02b54"),
}
TRIPLE = "x86_64-pc-windows-msvc"
# Csmith's runtime header takes a Microsoft compiler's own <stdint.h> and <limits.h> for granted, so
# it is compiled as for any other compiler, and it names one function the small <math.h> lacks.
CSMITH_PREFIX = "#undef _MSC_VER\nfloat ldexpf(float, int);\n"
# YARPGen's arrays of more dimensions come to over 2 GB of variables, which no program built for the
# small code model (ours, and Windows's) can hold.
YARPGEN_ARRAY_DIMS = 2
EXE = ".exe" if os.name == "nt" else ""


def setup(args):
    os.makedirs(args.tools, exist_ok=True)
    for name, (url, commit) in PINS.items():
        source = os.path.join(args.tools, name + "-src")
        if not os.path.isdir(os.path.join(source, ".git")):
            subprocess.check_call(["git", "init", "-q", source])
            subprocess.check_call(["git", "-C", source, "remote", "add", "origin", url])
        subprocess.check_call(["git", "-C", source, "fetch", "-q", "--depth", "1", "origin", commit])
        subprocess.check_call(["git", "-C", source, "checkout", "-q", "FETCH_HEAD"])
        build = os.path.join(source, "build")
        subprocess.check_call(["cmake", "-S", source, "-B", build, "-DCMAKE_BUILD_TYPE=Release", "-DCMAKE_INSTALL_PREFIX=" + os.path.join(args.tools, name)],
                              stdout=subprocess.DEVNULL)
        if name == "csmith":
            subprocess.check_call(["cmake", "--build", build, "--target", "install", "-j", str(os.cpu_count() or 4)], stdout=subprocess.DEVNULL)
        else:
            subprocess.check_call(["cmake", "--build", build, "--target", "yarpgen", "-j", str(os.cpu_count() or 4)], stdout=subprocess.DEVNULL)
            os.makedirs(os.path.join(args.tools, name, "bin"), exist_ok=True)
            shutil.copy2(os.path.join(build, "yarpgen" + EXE), os.path.join(args.tools, name, "bin"))
        print("%s at %s" % (name, commit))
    return 0


def tool(args, name):
    path = os.path.join(args.tools, name, "bin", name + EXE)
    return path if os.path.exists(path) else None


# ---- one program ------------------------------------------------------------------------------------

def generate(args, generator, seed, folder):
    """The program's source files, or (None, why)."""
    if generator == "csmith":
        rc, out = bisect_backends.run_command([tool(args, "csmith"), "--seed", str(seed), "-o", os.path.join(folder, "prog.c")], 120)
        return (["prog.c"], "") if rc == 0 else (None, out[-400:])
    rc, out = bisect_backends.run_command([tool(args, "yarpgen"), "--std=c", "--seed=%d" % seed, "--emit-pragmas=none", "--max-array-dims=%d" % YARPGEN_ARRAY_DIMS, "-o", folder], 120)
    return (["driver.c", "func.c"], "") if rc == 0 else (None, out[-400:])


def modules_of(args, generator, frontend, folder, sources):
    """The program's modules for Windows by one frontend, or (None, why)."""
    csmith = generator == "csmith" or any("csmith.h" in open(os.path.join(folder, s), encoding="utf-8", errors="replace").read() for s in sources)
    include = os.path.join(args.tools, "csmith", "include")
    modules = []
    for source in sources:
        module = os.path.join(folder, "%s.%s.ll" % (source[:-2], frontend))
        if frontend == "clang":
            prefix = os.path.join(folder, "prefix.h")
            with open(prefix, "w", encoding="utf-8") as f:
                f.write(CSMITH_PREFIX if csmith else "")
            command = [args.clang, "--target=" + TRIPLE, "-nostdinc", "-isystem", os.path.join(conformance.SYSROOT, "include"), "-include", prefix,
                       "-I", include, "-w", "-O2", "-Xclang", "-disable-llvm-passes", "-S", "-emit-llvm", "-x", "c", os.path.join(folder, source), "-o", module]
            rc, out = bisect_backends.run_command(command, 300)
            if rc != 0:
                return None, "clang: " + out[-600:]
        else:
            job = os.path.join(folder, "job-" + source[:-2])
            os.makedirs(job, exist_ok=True)
            conformance.write_job(job, os.path.join(folder, source), "c", CSMITH_PREFIX if csmith else "", includes=[include] if csmith else [])
            rc, out = conformance.run_frontend(args.ucc_frontend, job, ir=True)
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if rc != 0 or counts is None or counts.group(1) != counts.group(2):
                return None, "our frontend: " + out[-600:]
            shutil.copyfile(os.path.join(job, "ucc.ll"), module)
        modules.append(module)
    return modules, ""


# How many times --timeout the other backend's program gets before it counts as timed out.
PATIENCE = 3


class Program:
    """A program's modules, readied for the backends, and how to run what they make."""

    def __init__(self, args, folder, modules):
        self.args = args
        self.folder = folder
        if args.runner:
            self.modules = modules
            self.test = bisect_backends.program_test(None, args.runner, folder, args.timeout)
            self.patient_test = bisect_backends.program_test(None, args.runner, folder, args.timeout * PATIENCE)
        else:
            self.modules = []
            for module in modules:
                host = module[:-3] + ".host.ll"
                conformance.retarget(module, host)
                self.modules.append(host)
            # (libatomic: without optimisation LLVM calls it for an atomic load that is not aligned, which is what a
            # volatile read is under the Microsoft rules clang follows for this target.)
            link = '"%s" -w %s{objects} -o {exe} -lm%s' % (args.clang, "" if os.name == "nt" else "-no-pie ", "" if os.name == "nt" else " -latomic")
            self.test = bisect_backends.program_test(link, None, folder, args.timeout)
            self.patient_test = bisect_backends.program_test(link, None, folder, args.timeout * PATIENCE)

    def build_and_run(self, backend, name, patient=False):
        """What the program built by one backend did: ("does not compile", log), or what
        bisect_backends.program_test sees. `patient` gives it PATIENCE times as long to run."""
        objects = []
        for module in self.modules:
            obj = "%s.%s%s" % (module[:-3], name, bisect_backends.OBJ)
            ok, out = backend(module, obj)
            if not ok:
                return ("does not compile", out[-600:])
            objects.append(obj)
        return (self.patient_test if patient else self.test)(objects)


def compare(args, folder, modules):
    """(verdict, detail, program): "same", "different", "hang", "crash", "fallback", "timed out" or "not counted"."""
    program = Program(args, folder, modules)
    good = program.build_and_run(args.good_backend, "good")
    if good[0] != "exit 0" and not (good[0].startswith("exit ") and args.any_exit):
        return "not counted", "the reference build: " + good[0], program
    bad = program.build_and_run(args.bad_backend, "bad")
    if bad[0] == "does not compile":
        return "crash" if backends.CRASHED in bad[1] else "fallback", bad[1], program
    if bad[0] == "timed out":
        # Slower is not different: the reference may have finished just inside the limit, or
        # have removed a loop the other backend runs (LLVM -O2 against -O0).
        bad = program.build_and_run(args.bad_backend, "bad", patient=True)
        if bad[0] == "timed out":
            # Slow, or never ending? The slowest right backend's program gets the same time.
            if args.slowest == args.bad:
                return "timed out", "", program
            slowest = program.build_and_run(args.slowest_backend, "slowest", patient=True)
            # (Or it can't be loaded: LLVM without optimizing may call a function there is none of.)
            if slowest[0] in ("timed out", "does not compile", "exit %d" % backends.REFUSED):
                return "timed out", "", program
            return "hang", "the other backend's program had not ended after %g s; built by %s it ends (%s)" % (
                args.timeout * PATIENCE, args.slowest, slowest[0]), program
    if bad == good:
        return "same", "", program
    for name, seen in (("good", good), ("bad", bad)):
        with open(os.path.join(folder, name + ".txt"), "w", encoding="utf-8", errors="replace") as f:
            f.write(seen[0] + "\n" + seen[1])
    return "different", "the reference: %s, %s; the other: %s, %s" % (good[0], good[1].strip()[-60:], bad[0], bad[1].strip()[-60:]), program


def one_program(args, generator, seed):
    """[(frontend, verdict, detail)] for one seed."""
    folder = os.path.join(args.work, "programs", "%s-%d" % (generator, seed))
    shutil.rmtree(folder, ignore_errors=True)
    os.makedirs(folder)
    results = []
    sources, why = generate(args, generator, seed, folder)
    if sources is None:
        return [("", "not counted", "the generator: " + why)]
    for frontend in args.frontends:
        modules, why = modules_of(args, generator, frontend, folder, sources)
        if modules is None:
            results.append((frontend, "not counted", why))
            continue
        verdict, detail, program = compare(args, folder, modules)
        if verdict in FAILURES:
            detail = save_failure(args, generator, seed, frontend, folder, sources, program, detail, verdict)
        results.append((frontend, verdict, detail))
    if not args.keep:
        shutil.rmtree(folder, ignore_errors=True)
    return results


# ---- a difference: saved, bisected, reduced, filed ---------------------------------------------------

FAILURES = ("different", "hang", "crash")


def save_failure(args, generator, seed, frontend, folder, sources, program, detail, verdict="different"):
    name = "%s-%d-%s" % (generator, seed, frontend)
    kept = os.path.join(args.work, "failures", name)
    shutil.rmtree(kept, ignore_errors=True)
    os.makedirs(kept)
    for file in os.listdir(folder):
        if file.endswith((".c", ".h", ".txt")) or file.endswith(frontend + ".ll") or file.endswith(frontend + ".host.ll"):
            shutil.copy2(os.path.join(folder, file), kept)
    modules = [os.path.join(kept, os.path.basename(m)) for m in program.modules]
    log = []
    try:
        if verdict == "crash":
            raise ValueError("a compiler that crashes has no program to compare")
        result = bisect_backends.Bisector(modules, args.good_backend, args.bad_backend, program.test, os.path.join(kept, "bisect"),
                                          jobs=2, log=log.append, max_tests=args.max_bisect_tests).run()
        found = bisect_backends.describe(result)
    except Exception as e:  # a failure to bisect must not lose the failure
        result, found = {"found": []}, "bisect: %s" % e
    found = found.replace(kept + os.sep, "")
    functions = [f for entry in result["found"] for f in (entry["functions"] or [])]
    title = "Backend fuzz: %s seed %d (%s's module): %s" % (generator, seed, frontend if frontend == "clang" else "our frontend",
                                                           ((("no end in " if verdict == "hang" else "wrong code in ") + ", ".join(functions[:3])) if functions
                                                            else "the program does not end" if verdict == "hang" else "the compiler crashes" if verdict == "crash" else "the programs differ"))
    report = [title, "", "Backends: reference `%s`, other `%s`." % (args.good, args.bad), "", detail, "", "Bisected:", "", "```", found, "```", "",
              "Made again by: `python3 tools/backend/fuzz.py run --generator %s --seed %d --count 1%s --good ... --bad ...`"
              % (generator, seed, "" if frontend == "clang" else " --ucc-frontend <exe>"), ""]
    with open(os.path.join(kept, "report.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(report))
    with open(os.path.join(kept, "bisect.log"), "w", encoding="utf-8") as f:
        f.write("\n".join(log) + "\n")
    if args.reduce:
        reduce_source(args, kept, sources)
    if args.file_issues:
        file_issue(args, title, "\n".join(report[2:]))
    return detail + "; " + found.replace("\n", "; ")


def reduce_source(args, kept, sources):
    """Runs cvise or creduce on the failure's sources, if one is installed."""
    reducer = shutil.which("cvise") or shutil.which("creduce")
    if reducer is None:
        return
    folder = os.path.join(kept, "reduce")
    os.makedirs(folder)
    for source in sources + [f for f in os.listdir(kept) if f.endswith(".h")]:
        shutil.copy2(os.path.join(kept, source), folder)
    include = os.path.join(args.tools, "csmith", "include")
    script = os.path.join(folder, "interesting.sh")
    forwarded = ["--tools", args.tools, "--clang", args.clang, "--good", args.good, "--bad", args.bad, "--slowest", args.slowest, "--timeout", str(args.timeout)]
    if args.runner:
        forwarded += ["--runner", args.runner]
    with open(script, "w", encoding="utf-8") as f:
        # A reduced program must still be one with no undefined behaviour, or the backends may
        # differ for that reason: clang's sanitizers run it first.
        f.write("#!/bin/sh\n"
                "clang -w -O0 -fsanitize=address,undefined -fno-sanitize-recover=all -I '%s' %s -o sanitized || exit 1\n"
                "timeout %d ./sanitized > /dev/null 2>&1 || exit 1\n"
                "exec '%s' '%s' check --work check-work %s %s\n"
                % (include, " ".join(sources), int(args.timeout), sys.executable, os.path.abspath(__file__),
                   " ".join("'%s'" % a for a in forwarded), " ".join(sources)))
    os.chmod(script, 0o755)
    subprocess.run([reducer, "--timeout", "120", script, *sources], cwd=folder, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=args.reduce_seconds)


FILED = []
FILE_LOCK = threading.Lock()


def file_issue(args, title, body):
    with FILE_LOCK:
        if len(FILED) >= args.max_issues:
            return
        FILED.append(title)
    listed = subprocess.run(["gh", "api", "-X", "GET", "repos/%s/issues" % args.file_issues, "-f", "state=open", "-f", "labels=backend", "-f", "per_page=100",
                             "--jq", ".[].title"], capture_output=True, encoding="utf-8", errors="replace")
    if listed.returncode != 0 or title in listed.stdout.split("\n"):
        return
    subprocess.run(["gh", "api", "repos/%s/issues" % args.file_issues, "-f", "title=" + title, "-f", "body=" + body, "-f", "labels[]=backend"],
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


# ---- the commands ------------------------------------------------------------------------------------

def ready(args):
    args.work = os.path.abspath(args.work)
    args.tools = os.path.abspath(args.tools)
    os.makedirs(args.work, exist_ok=True)
    args.good_backend = bisect_backends.backend_from(args.good, args.clang)
    args.bad_backend = bisect_backends.backend_from(args.bad, args.clang)
    args.slowest_backend = bisect_backends.backend_from(args.slowest, args.clang)
    if getattr(args, "ucc_frontend", None):
        args.ucc_frontend = os.path.abspath(args.ucc_frontend)
    if not args.runner and any(b in backends.OURS for b in (args.good, args.bad, args.slowest)):
        args.runner = '"%s" {objects}' % backends.default_objrun()   # (our own backend writes Windows objects only)
    args.frontends = ["clang"] + (["ucc"] if getattr(args, "ucc_frontend", None) else [])


def run(args):
    ready(args)
    generators = ["csmith", "yarpgen"] if args.generator == "both" else [args.generator]
    missing = [g for g in generators if tool(args, g) is None]
    if missing:
        sys.exit("fuzz.py: no %s under %s: run `fuzz.py setup --tools %s` first" % (" or ".join(missing), args.tools, args.tools))
    if args.count == 0 and args.seconds == 0:
        args.count = 20
    counts = {}
    different = []
    started = time.monotonic()
    lock = threading.Lock()
    next_index = [0]

    def worker():
        while True:
            with lock:
                index = next_index[0]
                if (args.count and index >= args.count) or (args.seconds and time.monotonic() - started >= args.seconds):
                    return
                next_index[0] += 1
            generator = generators[index % len(generators)]
            seed = args.seed + index // len(generators)
            for frontend, verdict, detail in one_program(args, generator, seed):
                with lock:
                    key = "%s %s" % (generator, frontend) if frontend else generator
                    counts.setdefault(key, {}).setdefault(verdict, 0)
                    counts[key][verdict] += 1
                    if verdict in FAILURES:
                        different.append("%s seed %d (%s): %s%s" % (generator, seed, frontend, {"hang": "does not end: ", "crash": "the compiler crashed: "}.get(verdict, ""), detail))
                        print("%s: %s" % ({"different": "DIFFERENT"}.get(verdict, verdict.upper()), different[-1]), flush=True)
                    elif verdict != "same" and args.verbose:
                        print("%s seed %d (%s): %s: %s" % (generator, seed, frontend, verdict, detail.strip().split("\n")[-1][:200]), flush=True)

    with ThreadPoolExecutor(args.jobs) as pool:
        for future in [pool.submit(worker) for _ in range(args.jobs)]:
            future.result()
    took = time.monotonic() - started
    for key in sorted(counts):
        c = counts[key]
        print("%-14s %5d programs: %d the same, %d different, %d that do not end, %d that crash the compiler, %d fallbacks, %d timed out, %d not counted"
              % (key, sum(c.values()), c.get("same", 0), c.get("different", 0), c.get("hang", 0), c.get("crash", 0), c.get("fallback", 0), c.get("timed out", 0),
                 c.get("not counted", 0)))
    print("%d programs in %.0f s, seeds %d to %d" % (next_index[0], took, args.seed, args.seed + max(0, (next_index[0] - 1) // len(generators))))
    with open(os.path.join(args.work, "summary.json"), "w", encoding="utf-8") as f:
        json.dump({"good": args.good, "bad": args.bad, "seed": args.seed, "programs": next_index[0], "seconds": round(took), "counts": counts,
                   "different": different}, f, indent=1)
    if args.require_same and not any(c.get("same", 0) for c in counts.values()):
        print("fuzz.py: no program was compared")
        return 1
    return 1 if different else 0


def check(args):
    ready(args)
    folder = os.path.join(args.work, "check")
    shutil.rmtree(folder, ignore_errors=True)
    os.makedirs(folder)
    sources = []
    for source in args.sources:
        shutil.copy2(source, folder)
        sources.append(os.path.basename(source))
    for header in os.listdir(os.path.dirname(os.path.abspath(args.sources[0]))):
        if header.endswith(".h"):
            shutil.copy2(os.path.join(os.path.dirname(os.path.abspath(args.sources[0])), header), folder)
    different = False
    for frontend in args.frontends:
        modules, why = modules_of(args, "", frontend, folder, sources)
        if modules is None:
            print("%s: %s" % (frontend, why))
            continue
        verdict, detail, _ = compare(args, folder, modules)
        print("%s: %s %s" % (frontend, verdict, detail))
        different = different or verdict in FAILURES
    return 0 if different else 1


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("setup")
    p.add_argument("--tools", required=True)
    p.set_defaults(function=setup)
    for name, function in (("run", run), ("check", check)):
        p = commands.add_parser(name)
        p.add_argument("--tools", required=True, help="where `setup` put Csmith and YARPGen")
        p.add_argument("--work", required=True)
        p.add_argument("--good", required=True, help="the reference backend: llvm-O0, llvm-O1, llvm-O2, or a command with {in} and {out}")
        p.add_argument("--bad", required=True, help="the backend under test, likewise")
        p.add_argument("--slowest", default="llvm-O0",
                       help="the slowest backend known to be right: a program it ends and --bad does not is a hang (default llvm-O0)")
        p.add_argument("--clang", default="clang")
        p.add_argument("--ucc-frontend", help="also compile each program with our frontend")
        p.add_argument("--runner", help="a command that runs Windows objects, with {objects}")
        p.add_argument("--timeout", type=float, default=10, help="seconds a program may run (default 10)")
        p.add_argument("--any-exit", action="store_true", help="count programs whose reference build exits with another status than 0")
        p.set_defaults(function=function, reduce=False, file_issues=None, keep=True)
        if name == "check":
            p.add_argument("sources", nargs="+")
            continue
        p.add_argument("--generator", choices=("csmith", "yarpgen", "both"), default="both")
        p.add_argument("--seed", type=int, default=1, help="the first seed (default 1)")
        p.add_argument("--count", type=int, default=0, help="how many programs (default 20 when --seconds is not given)")
        p.add_argument("--seconds", type=float, default=0, help="start no program after this long")
        p.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
        p.add_argument("--keep", action="store_true", help="keep every program's folder, not only the failures'")
        p.add_argument("--verbose", action="store_true", help="say why a program was not counted")
        p.add_argument("--require-same", action="store_true", help="fail if no program at all was compared")
        p.add_argument("--max-bisect-tests", type=int, default=200)
        p.add_argument("--reduce", action="store_true", help="reduce each failure's source with cvise or creduce, if installed")
        p.add_argument("--reduce-seconds", type=float, default=1800)
        p.add_argument("--file-issues", metavar="OWNER/REPO", help="file differences as issues there")
        p.add_argument("--max-issues", type=int, default=3)
    args = parser.parse_args()
    return args.function(args)


if __name__ == "__main__":
    sys.exit(main())
