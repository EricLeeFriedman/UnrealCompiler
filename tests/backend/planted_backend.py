#!/usr/bin/env python3
"""A backend with one wrong instruction, for bisect_test.py: compiles a module as clang -O0 does,
but in the function named by --function the first `add` is a `sub`, and the function named by
--hang never returns: its first `ret` is a jump to a block that jumps to itself.

    planted_backend.py --clang <clang> [--function <name>] [--hang <name>] <in.ll> <out.obj>
"""
import argparse
import re
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--clang", default="clang")
    parser.add_argument("--function", action="append", default=[])
    parser.add_argument("--hang", action="append", default=[])
    parser.add_argument("module")
    parser.add_argument("out")
    args = parser.parse_args()
    lines = open(args.module, encoding="utf-8", newline="").read().split("\n")
    inside = None
    hanging = False  # in a function that must not return, and its `ret` is still to come
    hung = False     # ... and it has been replaced, so the block it jumps to is owed
    for i, line in enumerate(lines):
        if line.startswith("define "):
            name = re.search(r'@"?([^"(]+)"?\(', line).group(1)
            # (A local function that a split made external has ".ucs<tag>" after its name.)
            plain = re.sub(r"\.ucs[0-9a-f]+$", "", name)
            inside = name if plain in args.function else None
            hanging, hung = plain in args.hang, False
        elif line.startswith("}"):
            inside = None
            if hung:
                lines[i] = "uc.hang:\n  br label %uc.hang\n}"
            hanging = hung = False
        elif hanging and re.match(r"\s*ret\b", line):
            lines[i] = "  br label %uc.hang"
            hanging, hung = False, True
        elif inside and re.search(r"= add ", line):
            lines[i] = line.replace("= add ", "= sub ", 1)
            inside = None
    planted = args.out + ".planted.ll"
    with open(planted, "w", encoding="utf-8", newline="") as f:
        f.write("\n".join(lines))
    return subprocess.run([args.clang, "-c", "-w", "-O0", planted, "-o", args.out]).returncode


if __name__ == "__main__":
    sys.exit(main())
