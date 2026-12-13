#!/usr/bin/env python3
"""Compile each inline function of one DLL (or EXE) once: the share step of `full_build.py plan
--share-inline` (design: the project's perf/share-inline.md).

Every module defines, as `linkonce_odr` in its own COMDAT, each inline function and template
instance it uses, and LLVM optimizes and code-generates them in every module, while the linker
keeps one copy. Here, for the modules of one link, made by `sema_dump --ir --share-index` (their
`.ll` and `.share` index side by side), each function that more than one of them defines gets one
owner: of the modules that define it, the one with the smallest hash of (function name, module
name), so a rebuild picks the same one. In the owner the function becomes `weak_odr` (always
kept, in its COMDAT). In the others it becomes `available_externally`, without its COMDAT: LLVM
can still inline it exactly as before, but generates no code for it. (On 40 ControlRig modules,
all 5,288 function bodies the optimizer kept in both builds came out identical.)
With `--declare-over N`, one of N or more lines is instead only declared there, so it is not
even optimized there. That saves more (LLVM CPU over the whole corpus: -22.6% at 100, against -14.1%),
but the line count, taken before optimization, does not tell what LLVM inlines: on ControlRig,
declaring at 100 lines kept 2,141 call sites from being inlined (a format check that folds away,
a bit-array scan, a hash mix), and at 30 lines 6,185. So it is off by default (0).
With `--profile FILE` (made by `--make-profile` after a build whose LLVM steps recorded what they
inlined, llvm_step.py), the shared functions that no module of the link inlined are instead only
declared outside their owner: LLVM inlined them nowhere, so nothing is lost, and they are neither
optimized nor generated there. A missing profile, or one that does not name a function, leaves it
available_externally; a stale one can only cost inlining, as the owner still defines every
function. (ControlRig: LLVM CPU -23.4% against -10.7% without; Core: -17.7% against -8.1%.)
A function of fewer than `--min-lines` lines is left as it is: it is mostly inlined everywhere,
and owning it would make one module keep a copy that nothing may call.

The sizes are the definers' smallest, so every module makes the same choice for a function.

The modules are patched in place (fixed-width fields the index points at); only bodies made into
declarations are read. A module whose index says it is incomplete (some function was not
generated, so a clang-cl compile may replace it) takes no part, nor does one without an index.

    share_inline.py [--min-lines N] [--declare-over N] [--profile FILE] --out share.json <module.ll>... | @<list file>
    share_inline.py --make-profile FILE <module.ll>... | @<list file>
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path

WIDTH = 20  # len("available_externally"), the width of each linkage field
OWNER = b"weak_odr".ljust(WIDTH)
OTHER = b"available_externally"
COMDAT = b" comdat"
DEFAULT_MIN_LINES = 10
DEFAULT_DECLARE_OVER = 0


def read_index(ll: Path):
    """(complete, [(field offset, comdat offset, body lines, name)]) of a module, or None."""
    try:
        text = ll.with_suffix(".share").read_text(encoding="utf-8", errors="surrogateescape")
    except OSError:
        return None
    lines = text.split("\n")
    entries = []
    for line in lines[1:]:
        if line:
            field, comdat, body, name = line.split(" ", 3)
            entries.append((int(field), int(comdat), int(body), name))
    return lines[0] == "complete 1", entries


def owner_key(name: str, module: str) -> bytes:
    return hashlib.blake2b(f"{name}\0{module}".encode("utf-8", "surrogateescape"), digest_size=8).digest()


def declare(f, data: bytes, field: int, comdat: int) -> None:
    """Turns the define into a declaration, in place: "declare" and no linkage, nothing after the
    parameters (comdat, personality, !dbg, "{"), and each line of the body, to its "}", a comment."""
    first = data.index(b"\n", comdat) + 1
    close = data.index(b"\n}\n", comdat) + 1
    f.seek(field - 7)
    f.write(b"declare" + b" " * WIDTH)
    f.seek(comdat)
    f.write(b" " * (first - 1 - comdat))
    at = first
    while at <= close:
        f.seek(at)
        f.write(b";")
        at = data.index(b"\n", at) + 1


def share(modules: list[Path], min_lines: int = DEFAULT_MIN_LINES, declare_over: int = DEFAULT_DECLARE_OVER,
          declare_names: set | None = None) -> dict:
    indexes = {}
    skipped = []
    for ll in modules:
        index = read_index(ll)
        if index is None or not index[0]:
            skipped.append(str(ll))
            continue
        indexes[ll] = index[1]
    # Each function's modules and smallest size; then its owner, if it is shared.
    definers: dict[str, list[Path]] = {}
    size: dict[str, int] = {}
    for ll, entries in indexes.items():
        for _, _, lines, name in entries:
            definers.setdefault(name, []).append(ll)
            size[name] = min(size.get(name, lines), lines)
    owner = {}
    for name, lls in definers.items():
        if len(lls) > 1 and size[name] >= min_lines:
            owner[name] = min(lls, key=lambda ll: owner_key(name, ll.name))
    per_module = {}
    for ll, entries in indexes.items():
        owns = gives = declared = 0
        data = None
        with open(ll, "r+b") as f:
            for field, comdat, _, name in entries:
                o = owner.get(name)
                if o is None:
                    continue
                f.seek(field)
                if f.read(12) != b"linkonce_odr":
                    raise SystemExit(f"share_inline: {ll} at {field}: not a padded linkonce_odr field (patched already?)")
                f.seek(field)
                if o == ll:
                    f.write(OWNER)
                    owns += 1
                elif (name in declare_names) if declare_names is not None else (declare_over and size[name] >= declare_over):
                    if data is None:
                        data = ll.read_bytes()
                    declare(f, data, field, comdat)
                    declared += 1
                else:
                    f.write(OTHER)
                    f.seek(comdat)
                    f.write(b" " * len(COMDAT))
                    gives += 1
        per_module[ll.name] = {"owns": owns, "available_externally": gives, "declared": declared, "functions": len(entries)}
    return {
        "modules": len(indexes),
        "skipped": skipped,
        "shared_functions": len(owner),
        "available_externally": sum(m["available_externally"] for m in per_module.values()),
        "declared": sum(m["declared"] for m in per_module.values()),
        "per_module": per_module,
    }


def read_profile(path: Path | None) -> set | None:
    """The never-inlined names of a profile, or None where there is none to read."""
    if path is None:
        return None
    try:
        return set(json.loads(path.read_text(encoding="utf-8", errors="surrogateescape"))["never_inlined"])
    except (OSError, ValueError, KeyError, TypeError):
        return None


def make_profile(modules: list[Path]) -> dict:
    """The link's shared functions (in the .share indexes) that no module inlined (in the
    .inlined records llvm_step.py wrote beside them). A function a module without a record
    defines is left out: what that module inlined is not known."""
    defined: dict[str, list[Path]] = {}
    inlined = set()
    unrecorded = set()
    for ll in modules:
        index = read_index(ll)
        if index is None or not index[0]:
            continue
        try:
            inlined.update(ll.with_suffix(".inlined").read_text(encoding="utf-8", errors="surrogateescape").split("\n"))
        except OSError:
            unrecorded.add(ll)
        for _, _, _, name in index[1]:
            defined.setdefault(name, []).append(ll)
    never = sorted(n for n, lls in defined.items() if len(lls) > 1 and n not in inlined and not any(ll in unrecorded for ll in lls))
    return {"never_inlined": never, "modules": len(modules), "unrecorded": len(unrecorded)}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter, fromfile_prefix_chars="@")
    ap.add_argument("--out", type=Path, help="write the summary here (JSON)")
    ap.add_argument("--min-lines", type=int, default=DEFAULT_MIN_LINES, metavar="N",
                    help=f"leave functions of fewer than N lines as they are (default {DEFAULT_MIN_LINES})")
    ap.add_argument("--declare-over", type=int, default=DEFAULT_DECLARE_OVER, metavar="N",
                    help=f"outside its owner, a function of N or more lines is only declared; 0: never (default {DEFAULT_DECLARE_OVER})")
    ap.add_argument("--profile", type=Path, help="declare outside their owners the functions this profile says no module inlined")
    ap.add_argument("--make-profile", type=Path, metavar="FILE", help="write the link's profile from its modules' .inlined records, and change nothing")
    ap.add_argument("modules", nargs="+", type=Path, help="the link's modules (.ll), each with its .share index")
    args = ap.parse_args()
    if args.make_profile:
        profile = make_profile(args.modules)
        args.make_profile.write_text(json.dumps(profile), encoding="utf-8", errors="surrogateescape")
        print(f"share_inline: profile of {profile['modules']} modules: {len(profile['never_inlined'])} shared functions never inlined"
              f" ({profile['unrecorded']} modules had no record)")
        return 0
    summary = share(args.modules, args.min_lines, args.declare_over, read_profile(args.profile))
    if args.out:
        args.out.write_text(json.dumps(summary, indent=1))
    print(f"share_inline: {summary['modules']} modules, {summary['shared_functions']} shared functions; outside their "
          f"owners {summary['available_externally']} copies made available_externally and {summary['declared']} declared; "
          f"{len(summary['skipped'])} modules left out")
    return 0


if __name__ == "__main__":
    sys.exit(main())
