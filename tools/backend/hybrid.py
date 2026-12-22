#!/usr/bin/env python3
r"""An Unreal build with some of its modules compiled by our own backend, and the rest by LLVM.

It starts from a whole build of tools/bench/full_build.py (every module by LLVM, all .ll files and
objects still on disk) and swaps objects: the frontend does not run again, only our backend on the
modules chosen, and the links that read an object that changed.

    python tools/backend/hybrid.py set    --ours 1% [--ours link:UnrealEditor-Core ...]
    python tools/backend/hybrid.py status
    python tools/backend/hybrid.py bisect --ours 10% --check "python tools/bench/full_build.py check ..."

  set      The modules --ours names come from our backend and all others from LLVM. "none" puts the
           LLVM build back.
  status   How many modules of each link are ours.
  bisect   --check works (exit status 0) with every module from LLVM and fails with those --ours
           names. Finds the module, then the function (bisect_backends.py), and leaves the build with
           every module from LLVM. Exit status 125 of the check: cannot tell.

--ours, any number of times: all, none, N% (a fixed N% of the modules, by a hash of the name: 10%
includes the 1%), link:NAME (every module of that DLL or EXE, without its extension), or the name of a
module (plan-summary.json has them) or @FILE with one of these on each line.

A module our frontend left functions out of stays with the compiler it has (full_build.py --fallback
gives it to clang-cl). So does one our backend refuses: `set` lists it and ends with status 1,
as no module should be.

Everything is kept in <work>/hybrid. An object that is not the one put there last (the build ran
again since) counts as LLVM's.
"""
import argparse
import collections
import concurrent.futures
import hashlib
import json
import ntpath
import os
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(REPO / "tools" / "bench"))
import bisect_backends  # noqa: E402
import full_build  # noqa: E402
import incremental  # noqa: E402

READ_BY_LINKS = (".obj", ".lib", ".exp", ".o")


def stamp(path):
    """What tells one version of a file from another without reading it, or None."""
    try:
        s = os.stat(path)
    except OSError:
        return None
    return [s.st_size, s.st_mtime_ns]


def load(path, default):
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else default


def position(name):
    """Where a module is in the order N% takes them in: from 0 up to 1, the same in every build."""
    return int(hashlib.sha1(name.encode("utf-8")).hexdigest()[:12], 16) / float(1 << 48)


def is_link(action):
    """A link, or a library made of objects."""
    program = ntpath.basename(action.get("CommandPath", "")).lower()
    return action.get("Type") == "Link" or (action.get("Type") != "Compile" and ("link" in program or program.startswith(("lib", "llvm-lib"))))


def files_read(action):
    """The objects and libraries a link names, as full_build.norm_path has them."""
    cwd = action.get("WorkingDirectory") or ""
    lines = action.get("ResponseFileContents")
    if lines:
        args = [arg for line in lines for arg in full_build.clang_args.split_command_line(line)]
    else:
        try:
            args = full_build.clang_args.expand_response_files(full_build.clang_args.split_command_line(action.get("CommandArguments", "")), cwd)
        except OSError:
            args = []
    return {full_build.norm_path(x, cwd) for x in [*action.get("PrerequisiteItems", []), *args] if x.lower().endswith(READ_BY_LINKS)}


class Failed(Exception):
    pass


class Hybrid:
    def __init__(self, work, backend, clang, jobs, log=print):
        self.work = Path(work).resolve()
        self.store = self.work / "hybrid"
        self.backend, self.clang, self.jobs, self.log = backend, clang, jobs, log
        self.prefix = []   # what runs the two compilers (tests: Python)
        for d in ("llvm", "ours"):
            (self.store / d).mkdir(parents=True, exist_ok=True)
        summary = load(self.work / "plan-summary.json", None)
        plan = load(self.work / "plan.json", None)
        if summary is None or plan is None:
            raise Failed("no plan in %s: run full_build.py plan and build first" % self.work)
        self.objects = {o["name"]: o["object"] for o in summary["ours"]}
        compiled = {o["backend"] for o in summary["ours"]}
        by_id = {a["Id"]: a for a in plan["Actions"]}
        self.llvm_steps = {o["name"]: by_id.get(o["backend"]) for o in summary["ours"]}
        self.links = [a for a in plan["Actions"] if a["Id"] not in compiled and is_link(a)]
        self.reads = [files_read(a) for a in self.links]
        # placed: the stamp of each object of ours put in place, by module. from: the module and the backend
        # it was made from. ours: the same for what is in the store. whole: whether a module has every function.
        # unlinked: the files changed since the last links that read them succeeded.
        self.state = load(self.store / "state.json", {"placed": {}, "from": {}, "unlinked": [], "ours": {}, "whole": {}})

    def save(self):
        temporary = self.store / "state.json.new"
        temporary.write_text(json.dumps(self.state), encoding="utf-8")
        os.replace(temporary, self.store / "state.json")

    def ll(self, name):
        return self.work / "ll" / (name + ".ll")

    def llvm_flags(self, name):
        """How the plan's LLVM step compiles a module: its own instruction sets, not only BACKEND_FLAGS."""
        step = self.llvm_steps[name]
        args = full_build.clang_args.split_command_line(step.get("CommandArguments", "")) if step else []
        return args[:args.index("-c")] if "-c" in args else full_build.BACKEND_FLAGS

    # ---- which modules ----------------------------------------------------------------------------

    def link_names(self, action):
        return {ntpath.splitext(ntpath.basename(p))[0].lower() for p in action.get("ProducedItems", []) if p.lower().endswith((".dll", ".exe", ".lib"))}

    def choose(self, specs):
        chosen = set()
        for spec in specs:
            if spec.startswith("@"):
                chosen |= self.choose([x.strip() for x in open(spec[1:], encoding="utf-8") if x.strip()])
            elif spec == "all":
                chosen |= set(self.objects)
            elif spec == "none":
                pass
            elif spec.endswith("%"):
                chosen |= {n for n in self.objects if position(n) < float(spec[:-1]) / 100}
            elif spec.startswith("link:"):
                wanted = spec[len("link:"):].lower()
                read = set()
                for action, files in zip(self.links, self.reads):
                    if wanted in self.link_names(action):
                        read |= files
                found = {n for n, o in self.objects.items() if full_build.norm_path(o) in read}
                if not found:
                    raise Failed("no module of ours in a link named %s" % spec[len("link:"):])
                chosen |= found
            elif spec in self.objects:
                chosen.add(spec)
            else:
                raise Failed("no module named %s" % spec)
        return chosen

    def whole(self, names):
        """Those of `names` whose module has every function."""
        def check(name):
            now = stamp(self.ll(name))
            known = self.state["whole"].get(name)
            if known is None or known[0] != now:
                known = [now, now is not None and not full_build.incomplete(self.ll(name))]
            return name, known
        with concurrent.futures.ThreadPoolExecutor(self.jobs) as pool:
            for name, known in pool.map(check, sorted(names)):
                self.state["whole"][name] = known
        return {n for n in names if self.state["whole"][n][1]}

    # ---- objects ----------------------------------------------------------------------------------

    def is_ours(self, name):
        placed = self.state["placed"].get(name)
        return placed is not None and placed == stamp(self.objects[name])

    def compile_ours(self, names):
        """Makes the objects that are not there yet. {name: why} for those our backend did not make."""
        exe = incremental.content_hash(self.backend)
        if exe is None:
            raise Failed("no backend at %s" % self.backend)
        todo = []
        for name in sorted(names):
            key = [exe, stamp(self.ll(name))]
            if self.state["ours"].get(name) != key or not (self.store / "ours" / (name + ".obj")).exists():
                todo.append((name, key))
        refused = {}

        def run(batch):
            command = [*self.prefix, self.backend, "compile"]
            for name, _ in batch:
                command += [str(self.ll(name)), "-o", str(self.store / "ours" / (name + ".obj"))]
            try:
                r = subprocess.run(command, capture_output=True, text=True, errors="replace", timeout=600)
                return batch, r.returncode, (r.stdout + r.stderr).strip()
            except subprocess.TimeoutExpired:
                return batch, None, "no end within 600 s"

        with concurrent.futures.ThreadPoolExecutor(self.jobs) as pool:
            again = []
            for batch, code, _ in pool.map(run, [todo[i:i + 32] for i in range(0, len(todo), 32)]):
                if code == 0:
                    self.state["ours"].update(batch)
                else:
                    again += [[one] for one in batch]
            for batch, code, text in pool.map(run, again):
                if code == 0:
                    self.state["ours"].update(batch)
                else:
                    name = batch[0][0]
                    self.state["ours"].pop(name, None)
                    refused[name] = text.splitlines()[-1] if text else "exit status %s" % code
        self.save()
        return refused

    def place(self, ours):
        """Puts our objects in place for `ours` and LLVM's for all other modules."""
        changed = []
        for name, obj in self.objects.items():
            mine = self.is_ours(name)
            if (name in ours) == mine and not (mine and self.state["ours"].get(name) != self.state["from"].get(name)):
                continue
            changed.append((name, obj, mine))
        self.state["unlinked"] = sorted(set(self.state["unlinked"]) | {full_build.norm_path(obj) for _, obj, _ in changed})
        self.save()   # (Written first: a stop half way leaves too much to link, never too little.)

        def swap(item):
            name, obj, mine = item
            kept = self.store / "llvm" / (name + ".obj")
            if not mine:
                shutil.copy2(obj, kept)
            shutil.copyfile(self.store / "ours" / (name + ".obj") if name in ours else kept, obj)
            return name, stamp(obj) if name in ours else None

        with concurrent.futures.ThreadPoolExecutor(self.jobs) as pool:
            for name, placed in pool.map(swap, changed):
                if placed is None:
                    self.state["placed"].pop(name, None)
                    self.state["from"].pop(name, None)
                else:
                    self.state["placed"][name] = placed
                    self.state["from"][name] = self.state["ours"][name]
        self.save()
        return len(changed)

    # ---- links ------------------------------------------------------------------------------------

    def link(self, extra=None):
        """Runs the links that read a file that changed, and those that read what they made if that
        changed too. `extra`: {normalized object: another object to link beside it}. The number run."""
        extra = extra or {}
        changed = set(self.state["unlinked"])
        done, failed = set(), []
        while True:
            ready = [i for i, files in enumerate(self.reads) if i not in done and files & changed]
            # One that reads the output of another that is about to run waits for it.
            made = [{full_build.norm_path(p, self.links[i].get("WorkingDirectory") or "") for p in self.links[i].get("ProducedItems", [])} for i in ready]
            wave = [i for i in ready if not any(self.reads[i] & m for j, m in zip(ready, made) if j != i)]
            if not wave:
                if ready:
                    raise Failed("links that read each other's outputs")
                break

            def run(i):
                action = self.links[i]
                outputs = [p for p in action.get("ProducedItems", []) if p.lower().endswith(READ_BY_LINKS)]
                before = [incremental.content_hash(p) for p in outputs]
                beside = [extra[f] for f in sorted(self.reads[i]) if f in extra]
                arguments = action.get("CommandArguments", "") + "".join(' "%s"' % x for x in beside)
                command = subprocess.list2cmdline([action["CommandPath"]]) + " " + arguments
                if os.name != "nt":
                    command = [action["CommandPath"], *full_build.clang_args.split_command_line(arguments)]
                r = subprocess.run(command, cwd=action.get("WorkingDirectory") or None, capture_output=True, text=True, errors="replace")
                new = [full_build.norm_path(p) for p, old in zip(outputs, before) if incremental.content_hash(p) != old]
                return i, r.returncode, r.stdout + r.stderr, new

            with concurrent.futures.ThreadPoolExecutor(max(1, self.jobs // 4)) as pool:
                for i, code, text, new in pool.map(run, wave):
                    done.add(i)
                    changed |= set(new)
                    if code != 0:
                        failed.append((i, text))
        if failed:
            log = self.store / "links.log"
            log.write_text("\n".join("%s\n%s" % (self.links[i].get("ProducedItems", ["?"])[0], text) for i, text in failed), encoding="utf-8")
            raise Failed("%d of %d links failed (%s):\n%s" % (len(failed), len(done), log, "\n".join(failed[0][1].splitlines()[:12])))
        # With something linked beside an object, the next links must take it out again.
        self.state["unlinked"] = sorted(extra)
        self.save()
        return len(done)

    # ---- the commands -----------------------------------------------------------------------------

    def set(self, names):
        """(modules now ours, {module: why it is not})."""
        whole = self.whole(names)
        refused = self.compile_ours(whole)
        ours = whole - set(refused)
        swapped = self.place(ours)
        linked = self.link()
        self.log("%d of %d modules from our backend (%d objects changed, %d links)" % (len(ours), len(self.objects), swapped, linked))
        if len(whole) != len(names):
            self.log("%d modules stay as they were: our frontend left functions out" % (len(names) - len(whole)))
        return ours, refused

    def status(self):
        ours = {full_build.norm_path(o) for n, o in self.objects.items() if self.is_ours(n)}
        every = {full_build.norm_path(o) for o in self.objects.values()}
        self.log("%d of %d modules from our backend%s" % (len(ours), len(every), ", NOT LINKED yet" if self.state["unlinked"] else ""))
        counts = collections.Counter()
        for action, files in zip(self.links, self.reads):
            if files & ours:
                counts[(ntpath.basename(action.get("ProducedItems", ["?"])[0]), len(files & every))] = len(files & ours)
        for (name, total), count in counts.most_common(40):
            self.log("  %-60s %d of %d" % (name, count, total))

    def bisect(self, names, check):
        """`check`() is True (works), False or None (cannot tell). {"error", "found"}."""
        def fails(subset):
            try:
                self.set(set(subset))
            except Failed as e:
                self.log(str(e))
                return None
            seen = check()
            self.log("  %d modules: %s" % (len(subset), "cannot tell" if seen is None else "works" if seen else "fails"))
            return None if seen is None else not seen

        result = {"error": "", "found": []}
        self.log("every module from LLVM")
        if fails([]) is not False:
            result["error"] = "the check does not pass with every module from LLVM"
            return result
        names = sorted(self.whole(names), key=position)
        if fails(names) is not True:
            result["error"] = "the check does not fail with the modules given"
            self.set(set())
            return result
        found = bisect_backends.ddmin(names, fails, self.log)
        self.log("modules: " + ", ".join(found))
        for name in found:
            # The other modules found stay ours: the failure may need them.
            others = set(found) - {name}
            self.set(others)
            obj = self.objects[name]
            key = full_build.norm_path(obj)

            def test(objects, obj=obj, key=key):
                shutil.copyfile(objects[0], obj)
                self.state["unlinked"] = sorted({*self.state["unlinked"], key})
                try:
                    self.link({key: objects[1]} if len(objects) > 1 else None)
                except Failed as e:
                    self.log(str(e))
                    return None
                return check()

            def llvm(module, out, flags=self.llvm_flags(name)):
                code, text = bisect_backends.run_command([*self.prefix, self.clang, *flags, "-c", "-x", "ir", module, "-o", out], 1200)
                return code == 0, text

            def ours(module, out):
                code, text = bisect_backends.run_command([*self.prefix, self.backend, "compile", module, "-o", out], 600)
                return code == 0, text

            kept = self.store / "llvm" / (name + ".obj")
            shutil.copy2(obj, kept)
            try:
                inner = bisect_backends.Bisector([str(self.ll(name))], llvm, ours, test, str(self.store / "bisect" / name), self.jobs, self.log).run()
            finally:
                shutil.copyfile(kept, obj)
                self.state["unlinked"] = sorted({*self.state["unlinked"], key})
                self.save()
            self.log(bisect_backends.describe(inner))
            result["found"].append({"module": name, "result": inner})
        self.set(set())
        (self.store / "bisect.json").write_text(json.dumps(result, indent=1), encoding="utf-8")
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    exe = ".exe" if os.name == "nt" else ""
    parser.add_argument("command", choices=["set", "status", "bisect"])
    parser.add_argument("--work", default=str(REPO / "bench-results" / "full-build"), help="full_build.py's work folder")
    parser.add_argument("--ours", action="append", default=[], metavar="WHICH")
    parser.add_argument("--ucc-backend", default=str(REPO / "build" / "release" / "bin" / ("ucc-backend" + exe)))
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang.exe" if os.name == "nt" else "clang", help="LLVM, for the parts of a split module (bisect)")
    parser.add_argument("--check", help="bisect: the command that shows the failure")
    parser.add_argument("--timeout", type=float, default=1800, help="bisect: seconds the check may take; past that it fails")
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    args = parser.parse_args()
    try:
        hybrid = Hybrid(args.work, args.ucc_backend, args.clang, args.jobs)
        if args.command == "status":
            hybrid.status()
            return 0
        if not args.ours:
            parser.error("--ours is needed")
        names = hybrid.choose(args.ours)
        if args.command == "set":
            _, refused = hybrid.set(names)
            for name, why in sorted(refused.items()):
                print("not compiled by our backend: %s: %s" % (name, why))
            return 1 if refused else 0
        if not args.check:
            parser.error("bisect needs --check")

        def check():
            code, _ = bisect_backends.run_command(bisect_backends.fill(args.check), args.timeout)
            return None if code == 125 else code == 0

        result = hybrid.bisect(names, check)
        if result["error"]:
            print("bisect: " + result["error"])
        return 2 if result["error"] else 0
    except Failed as e:
        print(e, file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
