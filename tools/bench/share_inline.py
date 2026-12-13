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
With `--profile FILE`, the shared functions that no module of the link inlined are instead only
declared outside their owner: LLVM inlined them nowhere, so nothing is lost, and they are neither
optimized nor generated there. A missing profile, or one that does not name a function, leaves it
available_externally; a stale one can only cost inlining, as the owner still defines every
function. The profile is made in the build itself, by a wave: a fixed tenth of the link's modules
(in_wave, by a hash of the module's name) go first and record what LLVM inlined (llvm_step.py);
then `--after-wave` writes the profile from those records (make_profile) and declares, in the
other modules, the shared functions the wave defined and never inlined (declare_available). A
function the wave never inlined, the other modules almost never inline either: of the copies
declared, 38 of 4,852 on ControlRig and 17 of 6,090 on Core had been inlined somewhere. LLVM CPU against main, file by file: a clean build with no
profile (the wave's recording included) -19.4% on ControlRig and -13.4% on Core, against -11.6%
and -8.2% with available_externally alone; a build that finds the profile skips the wave and
declares in every module (-22.6%, -14.3%).
A function of fewer than `--min-lines` lines is left as it is: it is mostly inlined everywhere,
and owning it would make one module keep a copy that nothing may call.

The sizes are the definers' smallest, so every module makes the same choice for a function.

The modules are patched in place (fixed-width fields the index points at); only bodies made into
declarations are read. A module whose index says it is incomplete (some function was not
generated, so a clang-cl compile may replace it) takes no part, nor does one without an index.

    share_inline.py [--min-lines N] [--declare-over N] [--profile FILE] --out share.json <module.ll>... | @<list file>
    share_inline.py --after-wave --profile FILE <module.ll>... | @<list file>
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
WAVE_PER_MILLE = 100  # the share of a link's modules that record what LLVM inlined, for the rest


def in_wave(module: str) -> bool:
    """Whether a module (its name, without ".ll") goes first and records what LLVM inlined."""
    return int.from_bytes(hashlib.blake2b(module.encode("utf-8", "surrogateescape"), digest_size=8).digest(), "little") % 1000 < WAVE_PER_MILLE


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


def make_profile(modules: list[Path], recorded: list[Path] | None = None) -> dict:
    """The link's shared functions (in the .share indexes) that a recorded module defines and no
    recorded module inlined (in the .inlined records llvm_step.py wrote beside them). `recorded`:
    the modules whose records count, by default those that have one."""
    defined: dict[str, int] = {}
    seen = set()
    inlined = set()
    count = 0
    for ll in modules:
        index = read_index(ll)
        if index is None or not index[0]:
            continue
        names = [name for _, _, _, name in index[1]]
        for name in names:
            defined[name] = defined.get(name, 0) + 1
        if recorded is not None and ll not in recorded:
            continue
        try:
            inlined.update(ll.with_suffix(".inlined").read_text(encoding="utf-8", errors="surrogateescape").split("\n"))
        except OSError:
            continue
        count += 1
        seen.update(names)
    never = sorted(n for n in seen if defined[n] > 1 and n not in inlined)
    return {"never_inlined": never, "modules": len(modules), "recorded": count}


def declare_available(modules: list[Path], names: set) -> int:
    """Declares, in place, each of `names` that a module has made available_externally (share):
    never an owner's definition, or a function share left alone."""
    declared = 0
    for ll in modules:
        index = read_index(ll)
        if index is None or not index[0]:
            continue
        data = None
        with open(ll, "r+b") as f:
            for field, comdat, _, name in index[1]:
                if name not in names:
                    continue
                f.seek(field)
                if f.read(WIDTH) != OTHER:
                    continue
                if data is None:
                    data = ll.read_bytes()
                declare(f, data, field, comdat)
                declared += 1
    return declared


def after_wave(modules: list[Path], profile_path: Path) -> dict | None:
    """With no profile at `profile_path` yet: writes it from the wave's records, and declares what
    it names in the modules outside the wave. (With one, share declared from it already.)"""
    if read_profile(profile_path) is not None:
        return None
    wave = [ll for ll in modules if in_wave(ll.stem)]
    profile = make_profile(modules, wave)
    profile_path.write_text(json.dumps(profile), encoding="utf-8", errors="surrogateescape")
    profile["declared"] = declare_available([ll for ll in modules if ll not in wave], set(profile["never_inlined"]))
    return profile


def forget_wave_records(modules: list[Path]) -> None:
    """Before the wave records: no record left from an earlier build may stand in for its own."""
    for ll in modules:
        if in_wave(ll.stem):
            ll.with_suffix(".inlined").unlink(missing_ok=True)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter, fromfile_prefix_chars="@")
    ap.add_argument("--out", type=Path, help="write the summary here (JSON)")
    ap.add_argument("--min-lines", type=int, default=DEFAULT_MIN_LINES, metavar="N",
                    help=f"leave functions of fewer than N lines as they are (default {DEFAULT_MIN_LINES})")
    ap.add_argument("--declare-over", type=int, default=DEFAULT_DECLARE_OVER, metavar="N",
                    help=f"outside its owner, a function of N or more lines is only declared; 0: never (default {DEFAULT_DECLARE_OVER})")
    ap.add_argument("--profile", type=Path, help="declare outside their owners the functions this profile says no module inlined")
    ap.add_argument("--after-wave", action="store_true",
                    help="with --profile, where it does not exist: write it from the wave's records and declare what it names outside the wave")
    ap.add_argument("--make-profile", type=Path, metavar="FILE", help="write the link's profile from its modules' .inlined records, and change nothing")
    ap.add_argument("modules", nargs="+", type=Path, help="the link's modules (.ll), each with its .share index")
    args = ap.parse_args()
    if args.make_profile:
        profile = make_profile(args.modules)
        args.make_profile.write_text(json.dumps(profile), encoding="utf-8", errors="surrogateescape")
        print(f"share_inline: profile of {profile['modules']} modules: {len(profile['never_inlined'])} shared functions never inlined"
              f" ({profile['recorded']} modules recorded)")
        return 0
    if args.after_wave:
        if args.profile is None:
            ap.error("--after-wave needs --profile")
        profile = after_wave(args.modules, args.profile)
        if profile is None:
            print("share_inline: the profile was there already; nothing to do")
        else:
            print(f"share_inline: wave of {profile['recorded']} of {profile['modules']} modules: {len(profile['never_inlined'])} shared "
                  f"functions never inlined, {profile['declared']} copies declared outside the wave")
        return 0
    if args.profile is not None and read_profile(args.profile) is None:
        forget_wave_records(args.modules)
    summary = share(args.modules, args.min_lines, args.declare_over, read_profile(args.profile))
    if args.out:
        args.out.write_text(json.dumps(summary, indent=1))
    print(f"share_inline: {summary['modules']} modules, {summary['shared_functions']} shared functions; outside their "
          f"owners {summary['available_externally']} copies made available_externally and {summary['declared']} declared; "
          f"{len(summary['skipped'])} modules left out")
    return 0


if __name__ == "__main__":
    sys.exit(main())
