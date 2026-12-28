#!/usr/bin/env python3
r"""Narrows a failure of one backend to a module, then to a function (docs/backend-bisect.md).

    python3 tools/backend/bisect_backends.py --work <dir> --good llvm-O2 --bad "<command> {in} {out}" \
        --link "clang -no-pie {objects} -o {exe}"  a.ll b.ll ...
    python3 tools/backend/bisect_backends.py --work <dir> --good llvm-O2 --bad llvm-O0 \
        --test "python3 link_and_check.py {rsp}"  @modules.txt

Two backends make objects from the same modules: `--good`, the reference, and `--bad`, the one
under suspicion. A build with every module from the reference works and one with every module
from the other does not. The bisector builds mixtures and tests each one:

  1. By module: which modules must come from the suspect backend for the failure to show. Each
     module is compiled whole by one backend or the other.
  2. By function, in each of those modules: the module is split in two (split_module.py), the
     chosen functions for the suspect backend and the rest, with all the data, for the reference.

Both steps are delta debugging: they end at a set from which nothing can be taken away without
the failure going, which is one function when one function is wrong, found in about
2 x log2(count) tests, and is still right when the failure needs two.

A backend is a command that makes an object from a module, with {in} and {out} in it, or one of
llvm-O0, llvm-O1, llvm-O2 (clang, as --clang names it, on the module), ours (our own backend), ours-opt (with its optimizer).

How a mixture is tested, one of:
  --test CMD    CMD is run with {objects} (the objects, in the modules' order) or {rsp} (a file
                with an object on each line). Exit status 0: works. 125: cannot tell (the
                mixture is passed over, as `git bisect` does). Anything else, or no end within
                --timeout: fails.
  --link CMD    CMD links {objects} into {exe}, which is run. The program fails when its exit
                status or output is not what the all-reference build's is.
  --runner CMD  CMD runs {objects} itself (an object runner): fails as with --link.

A mixture that a backend cannot compile is passed over. Objects are kept in <work>/objects by
backend and module text, so nothing is compiled twice. The result is printed, written to
<work>/result.json, and <work>/repro holds the two modules of each split with the functions found.

From Python: Bisector(modules, good, bad, test, work).run(), with good and bad as
callables (module path, object path) -> (ok, log) and test as a callable (objects) -> what was
seen (anything that compares equal for the same behaviour; None when it cannot tell).
"""
import argparse
import hashlib
import json
import os
import re
import shlex
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import backends  # noqa: E402
import split_module  # noqa: E402

OBJ = ".obj"


def run_command(command, timeout=None, cwd=None):
    """(exit status or None when it did not end in time, output)."""
    try:
        r = subprocess.run(command, cwd=cwd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                           encoding="utf-8", errors="replace", timeout=timeout)
        return r.returncode, r.stdout
    except subprocess.TimeoutExpired:
        return None, "timed out"
    except OSError as e:
        return 127, str(e)


def fill(template, **values):
    """The command of a template: each {name} that is a whole word becomes its value (a list
    becomes several words), and one inside a word is replaced there."""
    out = []
    for word in shlex.split(template, posix=os.name != "nt"):
        if os.name == "nt" and len(word) > 1 and word[0] == word[-1] == '"':
            word = word[1:-1]  # (Windows paths keep their backslashes this way, and lose their quotes here.)
        for name, value in values.items():
            if word == "{" + name + "}" and isinstance(value, (list, tuple)):
                out.extend(value)
                break
        else:
            for name, value in values.items():
                word = word.replace("{" + name + "}", " ".join(value) if isinstance(value, (list, tuple)) else str(value))
            out.append(word)
    return out


def backend_from(spec, clang="clang", timeout=600):
    """A backend (module path, object path) -> (ok, log) from its name or command."""
    if spec in ("llvm-O0", "llvm-O1", "llvm-O2", "llvm-O3"):
        level = spec[len("llvm"):]

        def clang_module(module, obj):
            # (clang compiles a module for this machine unless told the module's own target.)
            with open(module, encoding="utf-8", errors="replace") as f:
                triple = re.search(r'^target triple = "([^"]+)"', f.read(65536), re.M)
            rc, out = run_command([clang, "-c", "-w", level] + (["--target=" + triple.group(1)] if triple else []) + [module, "-o", obj], timeout)
            return rc == 0 and os.path.exists(obj), out
        return clang_module
    if spec in backends.OURS:
        return lambda module, obj: backends.compile_module(spec, module, obj, clang, timeout)
    if "{in}" not in spec or "{out}" not in spec:
        raise ValueError("a backend's command needs {in} and {out}: " + spec)

    def compile_module(module, obj):
        rc, out = run_command(fill(spec, **{"in": module, "out": obj}), timeout)
        return rc == 0 and os.path.exists(obj), out
    return compile_module


def command_test(template, work, timeout):
    """--test: True when the command exits 0, None when it exits 125, else False."""
    counter = [0]

    def test(objects):
        counter[0] += 1
        rsp = os.path.join(work, "objects-%d.rsp" % counter[0])
        with open(rsp, "w", encoding="utf-8") as f:
            f.write("\n".join(objects) + "\n")
        rc, _ = run_command(fill(template, objects=objects, rsp=rsp), timeout)
        return None if rc == 125 else rc == 0
    return test


def program_test(link, runner, work, timeout):
    """--link and --runner: what the program did, as (how it ended, its output)."""
    counter = [0]

    def test(objects):
        counter[0] += 1
        command = None
        if link is not None:
            exe = os.path.join(work, "program-%d%s" % (counter[0], ".exe" if os.name == "nt" else ""))
            rc, out = run_command(fill(link, objects=objects, exe=exe), 600)
            if rc != 0:
                return ("does not link", "")
            command = [exe]
        else:
            command = fill(runner, objects=objects)
        rc, out = run_command(command, timeout)
        if link is not None:
            os.remove(command[0])
        return ("timed out", "") if rc is None else ("exit %d" % rc, out)
    return test


def ddmin(items, fails, log=lambda text: None):
    """The delta debugging minimum of `items`: a subset for which fails() is still True and from
    which no one item can be dropped. fails(list) is True, False or None (cannot tell); fails(items)
    must be True."""
    seen = {}

    def check(subset):
        key = frozenset(subset)
        if key not in seen:
            seen[key] = fails(subset)
        return seen[key]

    pieces = 2
    while len(items) >= 2:
        size = len(items)
        bounds = [size * k // pieces for k in range(pieces + 1)]
        chunks = [items[bounds[k]:bounds[k + 1]] for k in range(pieces)]
        found = None
        for chunk in chunks:
            if check(chunk) is True:
                found, pieces = chunk, 2
                break
        if found is None and pieces > 2:
            for chunk in chunks:
                rest = [x for x in items if x not in chunk]
                if check(rest) is True:
                    found, pieces = rest, max(pieces - 1, 2)
                    break
        if found is not None:
            items = found
            log("down to %d" % len(items))
        elif pieces >= size:
            break
        else:
            pieces = min(size, pieces * 2)
    return items


class Bisector:
    def __init__(self, modules, good, bad, test, work, jobs=None, log=print, max_tests=0):
        self.modules = [os.path.abspath(m) for m in modules]
        self.good, self.bad, self.test = good, bad, test
        self.work = os.path.abspath(work)
        self.jobs = jobs or os.cpu_count() or 4
        self.log = log
        self.max_tests = max_tests
        self.tests = 0
        self.objects = {}   # (backend name, text hash) -> object path, or None when it did not compile
        self.parsed = {}    # module index -> split_module.Module
        self.seen = {}      # mixture -> what the test saw
        os.makedirs(os.path.join(self.work, "objects"), exist_ok=True)
        self.texts = []
        for path in self.modules:
            with open(path, encoding="utf-8", errors="surrogateescape", newline="") as f:
                self.texts.append(f.read())

    # ---- building a mixture ---------------------------------------------------------------------
    # A mixture is a tuple with, for each module, "good", "bad", or the frozenset of its functions
    # the suspect backend compiles.

    def _module(self, index):
        if index not in self.parsed:
            self.parsed[index] = split_module.Module(self.texts[index])
        return self.parsed[index]

    def _pieces(self, index, how):
        """[(backend name, text or None for the module's own file)] for one module of a mixture."""
        if how in ("good", "bad"):
            return [(how, None)]
        tag = hashlib.sha1((os.path.basename(self.modules[index]) + "\n" + self.texts[index]).encode("utf-8", "replace")).hexdigest()[:8]
        rest, chosen = self._module(index).split(how, tag)
        return [("good", rest), ("bad", chosen)]

    def _compile(self, index, backend, text):
        whole = self.texts[index] if text is None else text
        digest = hashlib.sha1(whole.encode("utf-8", "replace")).hexdigest()[:16]
        key = (backend, digest)
        if key in self.objects:
            return key
        stem = os.path.join(self.work, "objects", "%s-%s-%s" % (os.path.splitext(os.path.basename(self.modules[index]))[0][:40], digest, backend))
        source = self.modules[index]
        if text is not None:
            source = stem + ".ll"
            with open(source, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
                f.write(text)
        ok, out = (self.good if backend == "good" else self.bad)(source, stem + OBJ)
        if not ok:
            with open(stem + ".log", "w", encoding="utf-8", errors="replace") as f:
                f.write(out)
        self.objects[key] = stem + OBJ if ok else None
        return key

    def build(self, mixture):
        """The objects of a mixture, in the modules' order, or None when one did not compile."""
        jobs = []
        for index, how in enumerate(mixture):
            for backend, text in self._pieces(index, how):
                jobs.append((index, backend, text))
        with ThreadPoolExecutor(self.jobs) as pool:
            keys = list(pool.map(lambda job: self._compile(*job), jobs))
        objects = [self.objects[key] for key in keys]
        return None if None in objects else objects

    def observe(self, mixture, what):
        """What the test sees of a mixture: None when it cannot be built or the test cannot tell."""
        if mixture in self.seen:
            return self.seen[mixture]
        if self.max_tests and self.tests >= self.max_tests:
            raise RuntimeError("more than --max-tests %d tests" % self.max_tests)
        objects = self.build(mixture)
        seen = None if objects is None else self.test(objects)
        self.tests += 1
        self.seen[mixture] = seen
        verdict = "does not compile" if objects is None else "cannot tell" if seen is None else "works" if seen == self.expected else "fails"
        self.log("test %d: %s: %s" % (self.tests, what, verdict))
        return seen

    def fails(self, mixture, what):
        seen = self.observe(mixture, what)
        return None if seen is None else seen != self.expected

    # ---- the search -----------------------------------------------------------------------------

    def run(self):
        """The result, as a dict (see the end of this function)."""
        count = len(self.modules)
        all_good = ("good",) * count
        all_bad = ("bad",) * count
        self.expected = None
        objects = self.build(all_good)
        if objects is None:
            return self._done("the reference backend does not compile every module (see %s)" % os.path.join(self.work, "objects"))
        self.expected = self.test(objects)
        self.tests += 1
        self.seen[all_good] = self.expected
        if self.expected is None or self.expected is False or (isinstance(self.expected, tuple) and self.expected[0] in ("does not link", "timed out")):
            return self._done("the build with every module from the reference backend does not work")
        self.log("test 1: every module from the reference backend: works")
        failed = self.fails(all_bad, "every module from the suspect backend")
        if failed is None:
            return self._done("the suspect backend does not compile every module, or the test cannot tell (see %s)" % os.path.join(self.work, "objects"))
        if not failed:
            return self._done("the build with every module from the suspect backend works: nothing to find")

        def by_module(subset):
            chosen = set(subset)
            return self.fails(tuple("bad" if i in chosen else "good" for i in range(count)), "%d of %d modules from the suspect backend" % (len(chosen), count))

        culprits = sorted(ddmin(list(range(count)), by_module))
        self.log("modules: " + ", ".join(os.path.basename(self.modules[i]) for i in culprits))
        base = ["bad" if i in culprits else "good" for i in range(count)]
        found = []
        for index in culprits:
            module = self._module(index)
            movable = module.movable()
            entry = {"module": self.modules[index], "functions": None, "of": len(movable), "stay": module.pinned(), "why": ""}
            found.append(entry)

            def by_function(subset, index=index, total=len(movable)):
                mixture = list(base)
                mixture[index] = frozenset(subset)
                return self.fails(tuple(mixture), "%s: %d of %d functions from the suspect backend" % (os.path.basename(self.modules[index]), len(subset), total))

            if not movable:
                entry["why"] = "the module has no function that can move"
            elif by_function(movable) is not True:
                # With every function that can move from the suspect backend and the rest from the
                # reference, it works: the fault is in what stayed, or needs the whole module.
                entry["why"] = ("it fails only as a whole module: the fault is in its data or in a function that cannot move, "
                                "or it goes away when the module is split")
            else:
                entry["functions"] = ddmin(movable, by_function)
                base[index] = frozenset(entry["functions"])
                self._write_repro(index, entry)
        return self._done("", found)

    def _write_repro(self, index, entry):
        folder = os.path.join(self.work, "repro")
        os.makedirs(folder, exist_ok=True)
        stem = os.path.join(folder, os.path.splitext(os.path.basename(self.modules[index]))[0])
        pieces = self._pieces(index, frozenset(entry["functions"]))
        for (backend, text), suffix in zip(pieces, (".rest.ll", ".chosen.ll")):
            with open(stem + suffix, "w", encoding="utf-8", errors="surrogateescape", newline="") as f:
                f.write(text)
        entry["rest"], entry["chosen"] = stem + ".rest.ll", stem + ".chosen.ll"

    def _done(self, error, found=()):
        result = {"error": error, "tests": self.tests, "found": list(found)}
        with open(os.path.join(self.work, "result.json"), "w", encoding="utf-8") as f:
            json.dump(result, f, indent=1)
        return result


def describe(result):
    """The result in words, a line per finding."""
    if result["error"]:
        return "bisect: " + result["error"]
    lines = []
    for entry in result["found"]:
        if entry["functions"] is None:
            lines.append("%s: %s" % (entry["module"], entry["why"]))
        else:
            lines.append("%s: %d of %d functions: %s" % (entry["module"], len(entry["functions"]), entry["of"], ", ".join(entry["functions"])))
            lines.append("    the suspect backend's part: %s" % entry["chosen"])
            lines.append("    the reference's part:       %s" % entry["rest"])
    lines.append("%d tests" % result["tests"])
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("modules", nargs="+", help="the modules (.ll), or @file with one on each line")
    parser.add_argument("--work", required=True, help="a folder for objects, split modules and the result")
    parser.add_argument("--good", required=True, help="the reference backend")
    parser.add_argument("--bad", required=True, help="the backend under suspicion")
    parser.add_argument("--test")
    parser.add_argument("--link")
    parser.add_argument("--runner")
    parser.add_argument("--clang", default="clang", help="the clang of llvm-O0, llvm-O1 and llvm-O2")
    parser.add_argument("--timeout", type=float, default=60, help="seconds a test or a program may take (default 60)")
    parser.add_argument("--jobs", type=int, default=0)
    parser.add_argument("--max-tests", type=int, default=0, help="give up after this many tests (default: no limit)")
    args = parser.parse_args()
    if sum(x is not None for x in (args.test, args.link, args.runner)) != 1:
        parser.error("one of --test, --link and --runner is needed")
    modules = []
    for name in args.modules:
        if name.startswith("@"):
            modules += [line.strip() for line in open(name[1:], encoding="utf-8") if line.strip()]
        else:
            modules.append(name)
    os.makedirs(args.work, exist_ok=True)
    work = os.path.abspath(args.work)
    if args.test is not None:
        test = command_test(args.test, work, args.timeout)
    else:
        test = program_test(args.link, args.runner, work, args.timeout)
    bisector = Bisector(modules, backend_from(args.good, args.clang), backend_from(args.bad, args.clang), test, work, args.jobs, max_tests=args.max_tests)
    result = bisector.run()
    print(describe(result))
    return 2 if result["error"] else 0


if __name__ == "__main__":
    sys.exit(main())
