#!/usr/bin/env python3
"""Runs an LLVM step (clang on our module) and records what it inlined, for the share profile
(share_inline.py --make-profile; full_build.py plan --share-profile).

    llvm_step.py --inlined <file> [--unless <profile>] -- <clang> <arguments>...

clang runs with -Rpass=inline added; <file> gets the name of each function it inlined somewhere,
once each, sorted. Every other line clang writes to stderr is passed on, and its exit code is
this script's. <file> is written only when clang succeeds, so a failed step leaves no record.

With --unless, where <profile> exists clang runs as given and nothing is recorded: writing the
remarks costs LLVM some 10% (a large module's are 20 MB of text), so only the build that makes
the profile pays it.
"""
from __future__ import annotations

import os
import re
import subprocess
import sys

REMARK = re.compile(rb"'([^'\n]+)' inlined into '")
REMARK_LINE = re.compile(rb"^remark: [^\n]*\[-Rpass=inline\]\r?\n", re.M)


def main(argv: list[str]) -> int:
    unless = None
    if len(argv) >= 4 and argv[2] == "--unless":
        unless = argv[3]
        argv = argv[:2] + argv[4:]
    if len(argv) < 4 or argv[0] != "--inlined" or argv[2] != "--":
        print(__doc__, file=sys.stderr)
        return 2
    out, command = argv[1], argv[3:]
    if unless is not None and os.path.exists(unless):
        return subprocess.run(command).returncode
    # (Read whole and searched in one pass: a large module's remarks are some 10 MB, and a loop
    # over their lines in Python would cost a tenth of the LLVM step.)
    p = subprocess.run([*command, "-Rpass=inline"], stderr=subprocess.PIPE)
    rest = REMARK_LINE.sub(b"", p.stderr)
    if rest:
        sys.stderr.buffer.write(rest)
        sys.stderr.flush()
    if p.returncode == 0:
        names = sorted(set(REMARK.findall(p.stderr)))
        with open(out, "wb") as f:
            f.write(b"".join(name + b"\n" for name in names))
    return p.returncode


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
