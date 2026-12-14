#!/usr/bin/env python3
r"""Compare our parser with clang's on the quick benchmark's compiles: same declarations, same order.

For every captured compile, clang parses the translation unit and lists every named
declaration it made (`clang-cl -fsyntax-only -Xclang -ast-list`: one qualified name per line,
in the order the declarations appear in its syntax tree), and our `ucc-parse` tool writes the
same list from our parser. The two must be equal line for line once clang's spelling of a few
things is reduced to what both sides can give without types: template arguments and parameter
types are dropped from qualifiers, and unnamed things lose their source positions.

    python tools/parse/compare_with_clang.py --ucc-parse build/tests/parse/Release/ucc-parse.exe ^
        --quick-cache bench-results/quick-cache/ucc

Getting a declaration list right needs most of what a parser does: every declaration found,
attached to the right parent, in the right scope, every type told from a value so that the
declarations after it are still found.

It also reports the CPU time each side took. clang's includes its semantic analysis, which our
side does not do yet, so the two numbers are not yet for the same work.

Options: --only NAME keeps the compiles whose source path contains NAME; --reuse-clang keeps
clang's lists from an earlier run; --passes N times our side N times in one session.
"""
import argparse
import concurrent.futures
import json
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "pp"))
import clang_args  # noqa: E402
from compare_with_clang import DATE, SOURCE_DATE_EPOCH, TIME, run_timed, split_job  # noqa: E402

OPERATORS = sorted(["()", "[]", "->*", "->", "<=>", "<<=", ">>=", "<<", ">>", "<=", ">=", "<", ">", "==", "!=", "&&", "||", "++",
                    "--", "+=", "-=", "*=", "/=", "%=", "^=", "&=", "|=", "+", "-", "*", "/", "%", "^", "&", "|", "~", "!", "=",
                    ","], key=len, reverse=True)
WORD_OPERATORS = [" new[]", " delete[]", " new", " delete", " co_await"]
PLACEHOLDERS = ("(anonymous", "(unnamed", "(lambda")


def closing(text, start, open_char, close_char):
    """Index just past the bracket that closes the one at `start`."""
    depth = 0
    for i in range(start, len(text)):
        if text[i] == open_char:
            depth += 1
        elif text[i] == close_char:
            depth -= 1
            if depth == 0:
                return i + 1
    return len(text)


def normalize(line):
    """clang's qualified name, reduced to what our side writes."""
    out = []
    i, n = 0, len(line)
    while i < n:
        c = line[i]
        if line.startswith("operator", i) and (i == 0 or line[i - 1] == ":") and (i + 8 == n or not (line[i + 8].isalnum() or line[i + 8] == "_")):
            rest = line[i + 8:]
            if rest.startswith('""'):
                j = 2
                while j < len(rest) and (rest[j].isalnum() or rest[j] == "_"):
                    j += 1
                out.append("operator" + rest[:j])
                i += 8 + j
                continue
            word = next((w for w in WORD_OPERATORS if rest.startswith(w)), None)
            if word:
                out.append("operator" + word)
                i += 8 + len(word)
                continue
            symbol = next((o for o in OPERATORS if rest.startswith(o)), None)
            if symbol:
                out.append("operator" + symbol)
                i += 8 + len(symbol)
                continue
            # A conversion function: "operator <type>" to the end.
            out.append("operator conv")
            break
        if c == "<":
            if line.startswith("<using-directive>", i):
                out.append("(using-directive)")
                i += len("<using-directive>")
            elif line.startswith("<deduction guide for ", i):
                end = line.index(">", i)
                out.append("(guide " + line[i + len("<deduction guide for "):end] + ")")
                i = end + 1
            else:
                i = closing(line, i, "<", ">")
            continue
        if c == "(":
            end = closing(line, i, "(", ")")
            out.append("(anon)" if line.startswith(PLACEHOLDERS, i) else "()")
            i = end
            continue
        out.append(c)
        i += 1
    return "".join(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-parse", "--parse-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "parse-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--passes", type=int, default=1)
    parser.add_argument("--show", type=int, default=3, help="how many differing compiles to describe")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's lists from an earlier run")
    args = parser.parse_args()

    ucc_parse = os.path.abspath(args.ucc_parse)
    work = os.path.abspath(args.work)
    os.makedirs(work, exist_ok=True)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    actions = [a for a in capture["sample"] if not args.only or any(o in a["args"] or o in a.get("source", "") for o in args.only)]
    if not actions:
        sys.exit("no compiles selected")

    env = dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH)
    empty = os.path.join(work, "empty.cpp")
    open(empty, "w").close()
    predefines_cache = {}
    jobs = []
    for action in actions:
        flat = clang_args.flatten(action["args"], action["cwd"])
        source, includes, systems, forced, rest = split_job(flat)
        for arg in rest:
            if arg.startswith("-resource-dir="):
                systems.insert(0, arg[len("-resource-dir="):] + "\\include")
        name = f"{capture['sample'].index(action):03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "flat": flat,
               "clang_out": os.path.join(work, name + ".clang.txt"), "clang_norm": os.path.join(work, name + ".clang.norm"),
               "ours": os.path.join(work, name + ".ours.txt"), "job_file": os.path.join(work, name + ".job")}
        key = (action["cwd"], tuple(rest))
        if key not in predefines_cache:
            path = os.path.join(work, f"predefines_{len(predefines_cache)}.h")
            result = subprocess.run([args.clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=action["cwd"], capture_output=True, env=env)
            if result.returncode != 0:
                sys.exit(f"clang could not list its predefined macros:\n{result.stderr.decode(errors='replace')}")
            open(path, "wb").write(result.stdout.replace(b"\r\n", b"\n"))
            predefines_cache[key] = path
        with open(job["job_file"], "w", encoding="utf-8", newline="\n") as f:
            f.write(f"cwd {action['cwd']}\nmain {source}\npredefines {predefines_cache[key]}\ndate {DATE}\ntime {TIME}\n")
            f.writelines(f"I {d}\n" for d in includes)
            f.writelines(f"S {d}\n" for d in systems)
            f.writelines(f"FI {d}\n" for d in forced)
        jobs.append(job)

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["clang_norm"]):
            return job, 0.0, None
        with open(job["clang_out"], "wb") as out:
            code, _, err, cpu = run_timed([args.clang, *job["flat"], "-fsyntax-only", "-Xclang", "-ast-list"], job["cwd"], out, env)
        if code != 0:
            return job, cpu, err.decode(errors="replace")[:2000]
        text = open(job["clang_out"], "rb").read().decode("utf-8", errors="replace").replace("\r\n", "\n")
        with open(job["clang_norm"], "w", encoding="utf-8", newline="\n") as f:
            f.writelines(normalize(line) + "\n" for line in text.split("\n")[:-1])
        return job, cpu, None

    clang_cpu, clang_start = 0.0, time.time()
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for job, cpu, error in pool.map(run_clang, jobs):
            clang_cpu += cpu
            if error:
                sys.exit(f"clang failed on {job['source']}:\n{error}")
    clang_wall = time.time() - clang_start

    list_path = os.path.join(work, "jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours']}\n" for job in jobs)
    code, out, err, ours_cpu = run_timed([ucc_parse, "--jobs", list_path, "--kinds", "--passes", str(args.passes)], None, subprocess.PIPE)
    if code not in (0, 1):
        sys.exit(f"ucc-parse failed ({code}): {err.decode(errors='replace')[-2000:]}")
    lines = out.decode(errors="replace").splitlines()
    problems = [line for line in lines if line.startswith("error ")]
    guesses = {"guessed_member_templates": 0, "guessed_templates": 0, "guessed_types": 0}
    for line in lines:
        if line.startswith("job "):
            words = line.split()
            for key in guesses:
                guesses[key] += int(words[words.index(key) + 1])

    different = []
    declarations = 0
    instantiations = 0
    reparented = 0
    canonical = 0
    moved = 0
    befriended = 0
    inherited = 0
    for job in jobs:
        entries = []
        if os.path.exists(job["ours"]):
            entries = [line.partition(b"\t")[::2] for line in open(job["ours"], "rb").read().split(b"\n")[:-1]]
        # A static data member of a class template is listed again where clang instantiated it.
        variable_templates = {name for name, kind in entries if kind == b"VarTemplate" or kind == b"VarOfTemplate"}
        ours = [name for name, kind in entries if kind != b"End"]
        theirs = open(job["clang_norm"], "rb").read().split(b"\n")[:-1]
        kinds = [kind for name, kind in entries if kind != b"End"]
        # clang's list is walked next to ours, and rewritten where it differs in a way that
        # only says what clang's semantic analysis did, not what the source declares:
        #
        # - clang also lists the variable template specializations it instantiated, where it
        #   instantiated them or at the end of the template's namespace or class. Its lines
        #   that name a variable template are dropped where our next declaration is another.
        # - When clang looks for a class template's deduction guides it makes implicit ones, and
        #   the template's own parameters end up belonging to one of those: "T", not "C::T".
        #   Our side does the same at a deduction guide, but not at a use of the template, and
        #   then may pick another of its declarations. The same happens to a
        #   requires-expression's parameters once clang has checked the constraint.
        # - An inherited constructor's using-declaration goes by the name of a type: the class
        #   that inherits, or the base as clang's type checking spells it when it depends on
        #   template parameters. Our side gets the common cases right; any name is accepted.
        # - A friend declaration that names a specialization of a function template ("friend int
        #   f<>(int);") is the specialization clang made: listed with the template's parameter
        #   names and, if clang instantiated the body, with all that declares. clang's lines up
        #   to our next declaration are dropped.
        # - A function declared again inherits its default arguments, and clang lists the
        #   parameters of a lambda in one again under the new declaration. Only the unnamed ones
        #   are dropped here.
        # - Once a class has been used in certain ways, clang lists its fields after its other
        #   members: a field our side lists first is looked for further down clang's list,
        #   along with the parameters its type declares.
        kept = []
        waiting = {}  # fields our side has listed and clang has not yet, each with its parameters
        waiting_in = {}  # how many of them, by class
        i = j = 0
        template_params = (b"TypeParam", b"ValueParam", b"TemplateParam")
        while i < len(ours) or j < len(theirs):
            mine = ours[i] if i < len(ours) else None
            theirs_now = theirs[j] if j < len(theirs) else None
            # While fields of a class are being waited for, its next fields wait as well: an
            # unnamed bit-field and an unnamed union after it are spelled alike.
            held = mine is not None and kinds[i] == b"Field" and waiting_in.get(mine.rpartition(b"::")[0], 0) != 0
            if mine is not None and theirs_now is not None and not held:
                kind = kinds[i]
                same = mine == theirs_now
                if not same and (kind in template_params or kind == b"Param") and mine.endswith(b"::" + theirs_now):
                    same = True
                    reparented += 1
                elif not same and kind in template_params and theirs_now.endswith(b"::" + mine):
                    same = True
                    reparented += 1
                elif not same and kind == b"UsingDeclOfConstructors":
                    same = True
                    canonical += 1
                if same and kind == b"FunctionOfFriend":
                    end = i + 1
                    while end < len(ours) and kinds[end] == b"Param":
                        end += 1
                    after = j + 1
                    while end < len(ours) and after < len(theirs) and after < j + 400 and theirs[after] != ours[end]:
                        after += 1
                    if end == len(ours) or (after < len(theirs) and theirs[after] == ours[end]):
                        kept.extend(ours[i:end])
                        befriended += 1
                        i = end
                        j = after
                        continue
                if same:
                    kept.append(mine)
                    i += 1
                    j += 1
                    continue
            if not held and theirs_now is not None and waiting.get(theirs_now):
                params = waiting[theirs_now][0]
                after = theirs[j + 1:j + 1 + len(params)]
                if len(after) == len(params) and all(a == b or a.endswith(b"::" + b) for a, b in zip(params, after)):
                    waiting[theirs_now].pop(0)
                    waiting_in[theirs_now.rpartition(b"::")[0]] -= 1
                    moved += 1
                    j += 1 + len(params)
                    continue
            if theirs_now == b"" and mine != b"" and i != 0 and kinds[i - 1] == b"Param":
                inherited += 1
                j += 1
                continue
            if theirs_now is not None and theirs_now in variable_templates:
                instantiations += 1
                j += 1
                continue
            if mine is not None and kinds[i] == b"Field":
                end = i + 1
                while end < len(ours) and kinds[end] == b"Param":
                    end += 1
                waiting.setdefault(mine, []).append(ours[i + 1:end])
                scope = mine.rpartition(b"::")[0]
                waiting_in[scope] = waiting_in.get(scope, 0) + 1
                kept.extend(ours[i:end])
                i = end
                continue
            # A difference.
            if theirs_now is not None:
                kept.append(theirs_now)
                j += 1
            if mine is not None:
                i += 1
        missing = sorted(name for name, lists in waiting.items() if lists)
        if missing:
            kept.append(b"(clang has no such fields: " + b", ".join(missing[:8]) + b")")
        with open(job["clang_norm"] + ".kept", "wb") as f:
            f.write(b"\n".join(kept) + b"\n")
        with open(job["ours"] + ".names", "wb") as f:
            f.write(b"\n".join(ours) + b"\n")
        declarations += len(kept)
        if ours != kept:
            different.append(job)
            if len(different) <= args.show:
                at = next((k for k, (a, b) in enumerate(zip(ours, kept)) if a != b), min(len(ours), len(kept)))
                print(f"\n{job['source']}: declaration {at} of {len(kept)} differs ({len(ours)} on our side)")
                for k in range(max(0, at - 6), min(at + 6, max(len(ours), len(kept)))):
                    a = ours[k].decode(errors="replace") if k < len(ours) else "(end)"
                    b = kept[k].decode(errors="replace") if k < len(kept) else "(end)"
                    print(f"  {'>' if k == at else ' '} ours: {a:<60} clang: {b}")

    for line in problems[:40]:
        print(line)
    for line in lines:
        if line.startswith("pass "):
            print("ours:", line)
    print(f"clang -fsyntax-only: {clang_cpu:.1f} CPU s over {len(jobs)} processes ({clang_wall:.1f} s wall with {args.jobs} at once)")
    print(f"ours: {ours_cpu:.2f} CPU s in one process, {args.passes} pass(es), preprocessing included")
    print(f"guesses: {guesses}")
    print(f"{len(jobs)} compiles, {declarations} declarations compared ({instantiations} variable template instantiations in "
          f"clang's lists skipped, {reparented} parameters accepted without their class or namespace, {canonical} inherited "
          f"constructors named by a canonical type, {moved} fields listed later by clang, {befriended} friend specializations as clang instantiated them, {inherited} parameters of lambdas in inherited default arguments), {len(different)} compiles differ, {len(problems)} syntax errors")
    return 1 if different or problems else 0


if __name__ == "__main__":
    sys.exit(main())
