#!/usr/bin/env python3
"""The action that stands in for a PCH create under full_build.py --stub-pch.

    python pch_stub.py <spec.json>

The spec (full_build.stub_pchs): {"object", "pchs", "exports", "links": [{"link", "lls"}]}.
Deletes the old .pch files (clang-cl would read one beside a forced include), checks that in
each link the PCH's object went into, our modules define every name that object exported, and
writes the empty object. Exits 1, naming what is missing, before anything is written: the link
then does not run.
"""
import json
import os
import re
import sys
from pathlib import Path
from typing import Iterable, Set

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coff  # noqa: E402

# A definition in LLVM text: "define ... @name(" or "@name = <not external> ...".
DEFINE = re.compile(r'^define [^@]*@("(?:[^"\\]|\\.)*"|[-\w$.]+)\(')
GLOBAL = re.compile(r'^@("(?:[^"\\]|\\.)*"|[-\w$.]+) = (?!external |extern_weak )')
ESCAPE = re.compile(r"\\([0-9A-Fa-f]{2})")


def llvm_name(token: str) -> str:
    if token.startswith('"'):
        return ESCAPE.sub(lambda m: chr(int(m.group(1), 16)), token[1:-1])
    return token


def missing(lls: Iterable[str], wanted: Set[str]) -> Set[str]:
    """The names in `wanted` that none of the modules define (reading only until all are found)."""
    left = set(wanted)
    for ll in lls:
        if not left:
            break
        try:
            with open(ll, encoding="utf-8", errors="replace") as f:
                for line in f:
                    if line[0] not in "d@":
                        continue
                    m = DEFINE.match(line) or GLOBAL.match(line)
                    if m:
                        left.discard(llvm_name(m.group(1)))
        except OSError:
            continue
    return left


def main() -> int:
    spec = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    for p in spec["pchs"]:
        try:
            os.remove(p)
        except FileNotFoundError:
            pass
    wanted = set(spec["exports"])
    failed = False
    for group in spec["links"]:
        gone = missing(group["lls"], wanted)
        if gone:
            failed = True
            print(f"full_build: PCH stub for {spec['object']}: {len(gone)} of the {len(wanted)} names its object exported are defined by no module "
                  f"of ours in {group['link']}, e.g. {sorted(gone)[:5]} (plan without --stub-pch)", file=sys.stderr)
    if failed:
        try:
            os.remove(spec["object"])
        except FileNotFoundError:
            pass
        return 1
    Path(spec["object"]).write_bytes(coff.EMPTY)
    return 0


if __name__ == "__main__":
    sys.exit(main())
