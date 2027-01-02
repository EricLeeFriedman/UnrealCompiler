#!/usr/bin/env python3
"""Runs `jcc-frontend --check` on each tests/sema/diag_cases/*.cpp, *.cxx or *.c (a case that declares a constructor is .cxx: the plain-data lint reads .cpp as our code) and compares the lines it reports
with the lines the case marks `// error`: every marked line gets one error, no other line does.
A case with no marked line is valid code (it must get none). A first line "// flags: <options>" gives the frontend those too (--ir --check-sources: what jcc.exe checks once the module is made),
and with a "-W" among them the warnings count as well."""
import os
import re
import subprocess
import sys
import tempfile


def main():
    frontend = sys.argv[1]
    cases = os.path.join(os.path.dirname(os.path.abspath(__file__)), "diag_cases")
    failed = 0
    names = sorted(n for n in os.listdir(cases) if n.endswith((".cpp", ".cxx", ".c")))
    with tempfile.TemporaryDirectory() as folder:
        for name in names:
            path = os.path.join(cases, name)
            lines = open(path, encoding="utf-8", errors="replace").read().split("\n")
            expected = {i + 1 for i, l in enumerate(lines) if "// error" in l}
            # "// predefines: #define X 1 #define Y 2" as the first line: the macros the case is read with.
            predefines = lines[0][len("// predefines:"):].strip().replace(" #define ", "\n#define ") + "\n" if lines[0].startswith("// predefines:") else ""
            # (C++20 as cl.exe and clang-cl have it where /Zc:__cplusplus is not given: __cplusplus says 199711 in each C++.)
            if not name.endswith(".c") and "_MSVC_LANG" not in predefines and "__cplusplus" not in predefines:
                predefines += "#define __cplusplus 199711L\n#define _MSVC_LANG 202002L\n"
            with open(os.path.join(folder, "pre.h"), "w") as f:
                f.write(predefines)
            job = os.path.join(folder, "job.txt")
            with open(job, "w") as f:
                f.write(f"cwd {cases}\nmain {name}\npredefines {os.path.join(folder, 'pre.h')}\ndate Jan  1 2026\ntime 00:00:00\npack 8\n")
            with open(os.path.join(folder, "jobs.txt"), "w") as f:
                f.write(f"{job}\t{os.path.join(folder, 'out')}\n")
            flags = lines[0][len("// flags:"):].split() if lines[0].startswith("// flags:") else []
            warnings = any(flag.startswith("-W") for flag in flags)
            r = subprocess.run([frontend, "--jobs", os.path.join(folder, "jobs.txt"), "--check", *flags], capture_output=True, text=True, errors="replace", timeout=120)
            got = {int(m.group(2)) for m in re.finditer(r"^\s*(error|warning) .*?\((\d+)\):", r.stdout, re.M) if m.group(1) == "error" or warnings}
            # "// error, meant 'name'" and "// error, meant nothing": what the message suggests (with "// flags: --messages").
            for i, line in enumerate(lines):
                m = re.search(r"// error, meant (?:'(\w+)'|nothing)", line)
                if not m:
                    continue
                said = re.findall(rf"\({i + 1},\d+\): error: .*", r.stdout)
                want = f"; did you mean '{m.group(1)}'?" if m.group(1) else ""
                if not said or (want and not said[0].endswith(want)) or (not want and "did you mean" in said[0]):
                    got.discard(i + 1)
            # "// says: text": the output holds the text (with "// flags: --messages").
            unsaid = [m.group(1) for l in lines if (m := re.search(r"// says: (.*)$", l)) and m.group(1) not in r.stdout]
            # "// not said: text": the messages do not hold it (what follows from another error and is left out of them).
            unsaid += [f"not {m.group(1)}" for l in lines if (m := re.search(r"// not said: (.*)$", l)) and m.group(1) in r.stdout]
            # "// first: text": the first error written holds the text (with "// flags: --messages").
            opening = re.search(r"^\S.*?\(\d+,\d+\): error: .*$", r.stdout, re.M)
            unsaid += [f"first: {m.group(1)}" for l in lines if (m := re.search(r"// first: (.*)$", l)) and (not opening or m.group(1) not in opening.group(0))]
            # "// asked": where an error in a template or a generic lambda is said to have been asked for (with "// flags: --messages").
            asked = {i + 1 for i, l in enumerate(lines) if "// asked" in l}
            noted = {int(n) for n in re.findall(r"\((\d+),\d+\): note: asked for here", r.stdout)}
            # "// considered": a function said to have been refused for a call.
            considered = {i + 1 for i, l in enumerate(lines) if "// considered" in l}
            refused = {int(n) for n in re.findall(r"\((\d+),\d+\): note: not taken", r.stdout)}
            if asked and noted != asked or considered and refused != considered:
                failed += 1
                print(f"FAIL {name}: expected notes on lines {sorted(asked | considered)}, got {sorted(noted | refused)}\n{r.stdout[-600:]}")
            elif unsaid:
                failed += 1
                print(f"FAIL {name}: not said: {unsaid}\n{r.stdout[-1200:]}")
            elif r.returncode not in (0, 1) or got != expected:
                failed += 1
                print(f"FAIL {name}: expected errors on lines {sorted(expected)}, got {sorted(got)}\n{r.stdout[-600:]}")
    print(f"diag cases: {len(names) - failed} of {len(names)} pass")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
