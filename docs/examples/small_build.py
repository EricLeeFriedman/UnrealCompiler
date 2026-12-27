#!/usr/bin/env python3
"""A whole build system in one file, as an example of connecting one to ucc-build (docs/build-systems.md).

It compiles every src/*.cpp of a project and links them into one program, and builds only what is out of
date. What a real build system would do differently is where the sources and flags come from; the rest is
what every converter needs: find what is outdated, write the plan, run it, remember what succeeded.

    python small_build.py <project> --compiler <ucc.exe> --linker <lld-link.exe> --scheduler <ucc-build.exe>
                          [--cflag=/O2 ...] [--ldflag=/debug ...]

Run it where INCLUDE and LIB name Visual Studio's and the Windows SDK's folders (a developer command prompt).
"""

import argparse
import json
import re
import subprocess
import sys
import time
from pathlib import Path


def headers_read(depfile: Path) -> list:
    """The files a compile read, from the Makefile rule that /clang:-MF had it write: "x.obj: a.cpp b.h"."""
    text = depfile.read_text(encoding="utf-8").replace("\\\r\n", " ").replace("\\\n", " ")
    files = re.split(r":\s", text, maxsplit=1)[1]
    return [f.replace("\\ ", " ") for f in re.findall(r"(?:\\ |\S)+", files)]


def modified(path) -> float:
    try:
        return Path(path).stat().st_mtime
    except OSError:
        return float("inf")  # an input that is gone: whatever was made from it is out of date


def main() -> int:
    parser = argparse.ArgumentParser(description="Builds src/*.cpp of a folder into one program.")
    parser.add_argument("project", type=Path)
    parser.add_argument("--compiler", type=Path, required=True)
    parser.add_argument("--linker", type=Path, required=True)
    parser.add_argument("--scheduler", type=Path, required=True)
    parser.add_argument("--cflag", action="append", default=[])
    parser.add_argument("--ldflag", action="append", default=[])
    args = parser.parse_args()

    root = args.project.resolve()
    out = root / "build"
    out.mkdir(exist_ok=True)
    compiler, linker = args.compiler.absolute(), args.linker.absolute()

    # 1. Every command of the build, whether it has to run or not.
    commands = []
    objects = []
    for source in sorted((root / "src").glob("*.cpp")):
        obj = out / (source.stem + ".obj")
        dep = out / (source.stem + ".d")
        objects.append(obj)
        commands.append({
            "kind": "compile",
            "description": source.name,
            "program": str(compiler),
            "arguments": ["/nologo", "/c", f"/Fo{obj}", "/clang:-MD", f"/clang:-MF{dep}", *args.cflag, "--", str(source)],
            "outputs": [str(obj), str(dep)],
        })
    program = out / (root.name + ".exe")
    commands.append({
        "kind": "link",
        "description": program.name,
        "program": str(linker),
        "arguments": ["/nologo", f"/out:{program}", *map(str, objects), *args.ldflag],
        "response_file": str(program) + ".rsp",
        "outputs": [str(program)],
    })

    # 2. Which are outdated: an output is missing, the command changed, or something it read is newer than the
    #    last time it ran. The program that runs counts as something it read.
    state_file = out / "state.json"
    state = json.loads(state_file.read_text(encoding="utf-8")) if state_file.exists() else {}

    def is_outdated(command) -> bool:
        last = state.get(command["outputs"][0])
        if not last or last["command"] != command or not all(Path(o).exists() for o in command["outputs"]):
            return True
        # (The link's objects need no look: when one is compiled, the link runs too.)
        read = headers_read(Path(command["outputs"][1])) if command["kind"] == "compile" else []
        return any(modified(f) > last["started"] for f in [command["program"], *read])

    outdated = [c for c in commands[:-1] if is_outdated(c)]
    if outdated or is_outdated(commands[-1]):
        outdated.append(commands[-1])
    if not outdated:
        print("nothing to do")
        return 0

    # 3. The plan. The link waits for the compiles that run; objects that are up to date are not in the plan.
    actions = [dict(c, id=i) for i, c in enumerate(outdated)]
    actions[-1]["after"] = [a["id"] for a in actions[:-1]]
    plan = out / "plan.json"
    plan.write_text(json.dumps({"version": 1, "directory": str(root), "actions": actions}, indent=1), encoding="utf-8")

    # 4. Run it. The history file has the next build start its longest work first.
    report = out / "report.json"
    report.unlink(missing_ok=True)
    started = time.time()
    code = subprocess.call([str(args.scheduler), "run", "--history", str(out / "history.txt"), "--report", str(report), str(plan)])

    # 5. Remember what succeeded, also when something else failed: the next build does only the rest.
    if report.exists():
        for result in json.loads(report.read_text(encoding="utf-8"))["action_list"]:
            command = outdated[result["id"]]
            if result["state"] == "ok":
                state[command["outputs"][0]] = {"command": command, "started": started}
            else:
                state.pop(command["outputs"][0], None)
        state_file.write_text(json.dumps(state, indent=1), encoding="utf-8")
    return code


if __name__ == "__main__":
    sys.exit(main())
