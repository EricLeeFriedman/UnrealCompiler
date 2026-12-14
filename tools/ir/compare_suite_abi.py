#!/usr/bin/env python3
r"""Compares what our module and clang's say about how functions are called, for whole compile suite jobs.

    python3 tools/ir/compare_suite_abi.py --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
        --build build/ninja-release --clang /opt/llvm20/bin/clang++ [--out <dir>] <job name>...

A job name is one in <work>/jobs (with ".job" left off), such as
0001_10XSCA_N10XSourceCodeAccessModule.cpp. For each job, our preprocessor's tokens (ucc-preprocess)
are joined back into one file that clang compiles for x86_64-pc-windows-msvc, as clang-cl
would with /GR- (no RTTI data in the tables), and ucc-frontend writes our module for the same job.
Then, for every function both modules define or declare, the machine types of its result and
parameters must be the same (as tools/ir/gen_ir_cases.py compares them), and for every
variable both define, its linkage, whether it is a constant, and for a virtual table the
functions in its slots.

What it prints for each job: how many functions both have, how many only one defines, and each
difference. A function clang only takes the address of is declared by clang as "void ()": that
is no difference, and is left out. Differences in whether a variable is a constant are where one
side makes it when the program starts and the other writes its bytes: worth knowing, but not a
difference in how anything is called.

A test tool, run by hand.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_ir_cases  # noqa: E402

CLANG_FLAGS = ["--target=x86_64-pc-windows-msvc", "-std=c++20", "-fms-extensions", "-fms-compatibility", "-fms-compatibility-version=19.50",
               "-fdelayed-template-parsing", "-fcxx-exceptions", "-fexceptions", "-msse4.2", "-Xclang", "-fno-rtti-data", "-w", "-O0", "-S", "-emit-llvm",
               # (As clang-cl takes them: narrowing in a list is a warning under MSVC's rules, and
               # Unreal's YieldCycles calls _tpause, which needs WAITPKG, where it checks for it at
               # run time.)
               "-Wno-c++11-narrowing", "-mwaitpkg",
               "-Xclang", "-disable-llvm-passes"]
LINKAGES = ("internal", "private", "linkonce_odr", "weak_odr", "external", "linkonce", "weak", "common", "available_externally")


def join_tokens(lines):
    """Our tokens, one "spelling<TAB>file:line" per line (ucc-preprocess --locations), as one line of
    text. A pragma ("#", "pragma", then its own tokens) becomes "__pragma(...)", which may stand
    anywhere: its tokens are those of the line it was written on (one from a macro has the
    macro's location, so a group in parentheses is taken whole), up to a ")" it did not open."""
    toks = []
    for line in lines:
        if not line:
            continue
        spelling, tab, loc = line.rpartition("\t")
        if not tab:
            spelling, loc = line, ""
        toks.append((spelling, loc))
    out = []
    i = 0
    n = len(toks)
    while i < n:
        if toks[i][0] == "#" and i + 1 < n and toks[i + 1][0] == "pragma" and " pragma-tokens=" in toks[i + 1][1]:
            # (ucc-preprocess says how many tokens it has.)
            count = int(toks[i + 1][1].rpartition(" pragma-tokens=")[2])
            out.append("__pragma(" + " ".join(t[0] for t in toks[i + 2:i + 2 + count]) + ")")
            i += 2 + count
            continue
        if toks[i][0] == "#" and i + 1 < n and toks[i + 1][0] == "pragma":
            loc = toks[i + 2][1] if i + 2 < n else ""
            j = i + 2
            parts = []
            depth = 0
            while j < n and (toks[j][1] == loc or depth > 0) and not (toks[j][0] == "#" and j + 1 < n and toks[j + 1][0] == "pragma"):
                if toks[j][0] == "(":
                    depth += 1
                if toks[j][0] == ")":
                    if depth == 0:
                        break
                    depth -= 1
                parts.append(toks[j][0])
                j += 1
            out.append("__pragma(" + " ".join(parts) + ")")
            i = j
            continue
        if toks[i][0] == '""' and out and out[-1] == "operator" and i + 1 < n:
            # (A literal operator: its suffix written against the quotes, 'operator ""if', as
            # a keyword after a space is no suffix.)
            out.append('""' + toks[i + 1][0])
            i += 2
            continue
        out.append(toks[i][0])
        i += 1
    return " ".join(out)


def declared(text):
    """Each declared function's name to its shape, as gen_ir_cases.signatures gives it."""
    lines = [re.sub(r"^declare(.*)$", r"define\1 {", line) for line in text.split("\n") if line.startswith("declare")]
    return gen_ir_cases.signatures("\n".join(lines))


def variables(text):
    """Each defined variable's name to [linkage, "constant" or "global"], and for a virtual
    table, the names in its slots."""
    found = {}
    for line in text.split("\n"):
        m = re.match(r'^@("[^"]+"|[\w.$]+) = (.*)$', line)
        if not m:
            continue
        name, rest = m.group(1).strip('"'), m.group(2)
        link = [word for word in rest.split() if word in LINKAGES]
        entry = [link[0] if link else "external", "constant" if " constant " in " " + rest + " " else "global"]
        if name.startswith("??_7") or name.startswith("??_8"):
            entry.append(" ".join(re.findall(r'@"?([^",\]\s]+)"?', rest.split("comdat")[0])))
        found[name] = entry
    return found


def compare(args, name):
    job = os.path.join(args.work, "jobs", name + ".job")
    base = os.path.join(args.out, name)
    tests = os.path.join(args.build, "tests")
    with open(base + ".tok.list", "w") as f:
        f.write(f"{job}\t{base}.tok\n")
    r = subprocess.run([os.path.join(tests, "pp", "ucc-preprocess"), "--jobs", base + ".tok.list", "--locations", "--windows-root", args.windows_root], capture_output=True)
    if r.returncode != 0 and b".ispc.generated.h" in r.stdout:
        # (The headers ISPC generates are made by the build, and no compile suite has them: both sides
        # are compiled as a build without ISPC is, from a copy of the job that turns it off last.)
        # (The header goes in the job's own folder, under the Windows root, where its forced
        # includes are found.)
        with open(job, encoding="utf-8", errors="replace") as f:
            text = f.read()
        cwd = next((line[4:].strip() for line in text.split("\n") if line.startswith("cwd ")), "")
        drive, _, rest = cwd.replace("\\", "/").partition(":")
        with open(os.path.join(args.windows_root, drive, rest.lstrip("/"), "UcNoIspc.h"), "w") as f:
            f.write("#undef INTEL_ISPC\n#define INTEL_ISPC 0\n")
        job = base + ".no-ispc.job"
        with open(job, "w", encoding="utf-8") as f:
            f.write(text.rstrip("\n") + "\nFI UcNoIspc.h\n")
        with open(base + ".tok.list", "w") as f:
            f.write(f"{job}\t{base}.tok\n")
        r = subprocess.run([os.path.join(tests, "pp", "ucc-preprocess"), "--jobs", base + ".tok.list", "--locations", "--windows-root", args.windows_root], capture_output=True)
    if r.returncode != 0 or not os.path.exists(base + ".tok"):
        said = [line for line in r.stdout.decode(errors="replace").split("\n") if line.startswith("error ")]
        return "ucc-preprocess failed: " + ("; ".join(said[:3]) or r.stderr.decode(errors="replace"))[-300:]
    with open(base + ".tok", encoding="utf-8", errors="replace") as f:
        text = join_tokens(f.read().split("\n"))
    with open(base + ".cpp", "w", encoding="utf-8") as f:
        f.write(text)
    with open(base + ".ours.list", "w") as f:
        f.write(f"{job}\t{base}.ours\n")
    subprocess.run([os.path.join(tests, "sema", "ucc-frontend"), "--jobs", base + ".ours.list", "--ir", "--no-debug-info", "--windows-root", args.windows_root], capture_output=True)
    # (The job's packing, /Zp8 for Unreal's: without it clang lays out classes with members of
    # 16-byte alignment otherwise.)
    pack = []
    main = None
    with open(job, encoding="utf-8", errors="replace") as f:
        for line in f:
            if line.startswith("pack "):
                pack = [f"-fpack-struct={line.split()[1]}"]
            if line.startswith("main "):
                main = line[5:].rstrip("\n")
    # (Given to clang under the main file's name as the job gives it, from a folder of its own:
    # clang names an unnamed namespace "?A0x<digits>" from that name, as ours does.)
    source, folder = base + ".cpp", None
    if main and not os.path.isabs(main) and ".." not in main.replace("\\", "/").split("/"):
        folder = base + ".src"
        shutil.rmtree(folder, ignore_errors=True)
        source = os.path.join(folder, main)
        os.makedirs(os.path.dirname(source) or folder, exist_ok=True)
        os.link(base + ".cpp", source)
    c = subprocess.run([args.clang, *CLANG_FLAGS, *pack, "-o", os.path.abspath(base + ".clang.ll"), "-x", "c++", main if folder else source], capture_output=True, cwd=folder)
    if c.returncode != 0 and b"is ambiguous" in c.stderr:
        # (Templates parsed at the end of the file see a "using namespace" written after them, in a
        # later file of a unity file: Cast's "GetTypeName<To>()" against UE::Dataflow's, which a
        # name looked up where the template is written does not see. Then parsed where written.)
        c = subprocess.run([args.clang, *CLANG_FLAGS, "-fno-delayed-template-parsing", *pack, "-o", os.path.abspath(base + ".clang.ll"), "-x", "c++", main if folder else source],
                           capture_output=True, cwd=folder)
    if folder:
        shutil.rmtree(folder, ignore_errors=True)
    if c.returncode != 0:
        return "clang failed: " + c.stderr.decode(errors="replace")[:400]
    with open(base + ".ours.ll", encoding="utf-8", errors="replace") as f:
        ours = f.read()
    with open(base + ".clang.ll", encoding="utf-8", errors="replace") as f:
        theirs = f.read()
    defined_ours, defined_theirs = gen_ir_cases.signatures(ours), gen_ir_cases.signatures(theirs)
    all_ours = declared(ours)
    all_ours.update(defined_ours)
    all_theirs = declared(theirs)
    all_theirs.update(defined_theirs)
    lines = []
    for k, shape in all_ours.items():
        other = all_theirs.get(k)
        if other is not None and shape != other and other != ["void"]:
            lines.append(f"function {k}: ours {shape} clang {other}")
    vars_ours, vars_theirs = variables(ours), variables(theirs)
    for k, entry in vars_ours.items():
        other = vars_theirs.get(k)
        if other is not None and entry != other and not k.startswith("??_C@") and not k.startswith("__"):
            lines.append(f"variable {k}: ours {entry} clang {other}")
    common = len([k for k in all_ours if k in all_theirs])
    only_ours = len([k for k in defined_ours if k not in defined_theirs])
    only_theirs = len([k for k in defined_theirs if k not in defined_ours])
    return "\n".join([f"{common} functions in both, {only_ours} defined only by ours, {only_theirs} only by clang's"] + lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--work", required=True, help="the compile suite's work directory, with jobs/")
    parser.add_argument("--windows-root", required=True, help="where the unpacked compile suite keeps its drives")
    parser.add_argument("--build", required=True, help="the build directory, with tests/pp/ucc-preprocess and tests/sema/ucc-frontend")
    parser.add_argument("--clang", required=True, help="clang++ 20")
    parser.add_argument("--out", default="/tmp/compare_suite_abi", help="where the files compared are written")
    parser.add_argument("jobs", nargs="+")
    args = parser.parse_args()
    os.makedirs(args.out, exist_ok=True)
    for name in args.jobs:
        print(f"== {name}: {compare(args, name)}", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
