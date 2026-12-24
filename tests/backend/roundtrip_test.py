#!/usr/bin/env python3
"""Reads every recorded module of tests/ir/cases with the backend's reader, verifies it, prints
it, reads the print and prints that: the two prints must be the same text.

    roundtrip_test.py <ucc-backend> <work dir>
"""
import pathlib
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]


def main():
    backend, work = sys.argv[1], pathlib.Path(sys.argv[2])
    work.mkdir(parents=True, exist_ok=True)
    modules = sorted((REPO / "tests/ir/cases").glob("*.ll"))
    if not modules:
        print("no modules in tests/ir/cases")
        return 1
    # (One run for all of them: the paths go in a file, since a command line has a length limit.)
    listing = work / "modules.txt"
    listing.write_text("".join(str(m) + "\n" for m in modules), encoding="utf-8")
    result = subprocess.run([backend, "roundtrip", "@" + str(listing)], capture_output=True, text=True, timeout=600)
    sys.stdout.write(result.stderr)
    print("%d modules, exit status %d" % (len(modules), result.returncode))
    return 1 if result.returncode else 0


if __name__ == "__main__":
    sys.exit(main())
