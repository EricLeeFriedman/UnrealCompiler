#!/usr/bin/env python3
"""End-to-end test of the driver shim, as it passes a compile on to the real compiler.

Runs a fake compiler two ways and requires identical results:
  direct    the fake compiler itself
  shim      through the shim

"Identical" means the same exit code, stdout bytes, stderr bytes and output file. The fake
compiler's output file records its arguments, working directory and environment, so quoting,
working directory and environment are all covered.

Works on Windows and Linux. Run through build.py test, or directly:
  python end_to_end_test.py --shim ucc-shim --compiler ucc_fake_compiler
"""

import argparse
import concurrent.futures
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""
SHIM_FAILURE = 125


class Harness:
    def __init__(self, args: argparse.Namespace, root: Path):
        self.root = root
        self.compiler = Path(args.compiler).resolve()
        self.failures = 0
        self.checks = 0
        # The shim is installed the way the real toolchain folder has it: named clang-cl, with
        # ucc.cfg beside it.
        self.shim = self.install_shim(Path(args.shim).resolve(), "toolchain")

    def install_shim(self, built_shim: Path, name: str, *, compiler: Path = None, settings: list = ()) -> Path:
        folder = self.root / name / "bin"
        folder.mkdir(parents=True)
        shim = folder / f"clang-cl{EXE}"
        shutil.copy2(built_shim, shim)
        lines = ["# written by end_to_end_test.py", f"real_compiler = {compiler or self.compiler}"]
        lines.extend(settings)
        (folder / "ucc.cfg").write_text("\n".join(lines) + "\n", encoding="utf-8")
        return shim

    def env(self, **extra: str) -> dict:
        env = {k: v for k, v in os.environ.items() if not k.startswith("UCC_")}
        env.update(extra)
        return env

    def check(self, ok: bool, what: str) -> None:
        self.checks += 1
        if not ok:
            self.failures += 1
            print(f"  FAILED: {what}", flush=True)

    def run(self, mode: str, argv: list, *, cwd: Path, test_env: str = None, merge: bool = False,
            shim: Path = None) -> tuple:
        """Returns (exit code, stdout, stderr)."""
        extra = {}
        if test_env is not None:
            extra["UCC_TEST_ENV"] = test_env
        if mode == "direct":
            exe = self.compiler
        else:
            exe = shim or self.shim
        result = subprocess.run([str(exe), *argv], cwd=str(cwd), env=self.env(**extra), stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT if merge else subprocess.PIPE, timeout=120)
        return result.returncode, result.stdout, result.stderr

    def compare_modes(self, name: str, argv: list, *, test_env: str = None, merge: bool = False,
                      expect_exit: int = 0) -> None:
        print(f"- {name}", flush=True)
        # Both modes run in the same folder, so the working directory the compiler records is the same.
        cwd = self.root / "work" / name
        cwd.mkdir(parents=True)
        record = cwd / "out.obj"
        results = {}
        for mode in ("direct", "shim"):
            code, out, err = self.run(mode, argv, cwd=cwd, test_env=test_env, merge=merge)
            data = record.read_bytes() if record.exists() else None
            if record.exists():
                record.unlink()
            results[mode] = (code, out, err, data)
        direct = results["direct"]
        self.check(direct[0] == expect_exit, f"{name}: direct run exited {direct[0]}, expected {expect_exit}")
        got = results["shim"]
        self.check(got[0] == direct[0], f"{name}: exit code {got[0]} != direct {direct[0]}")
        self.check(got[1] == direct[1], f"{name}: stdout differs from direct\n{got[1][:400]!r}")
        self.check(got[2] == direct[2], f"{name}: stderr differs from direct\n{(got[2] or b'')[:400]!r}")
        self.check(got[3] == direct[3], f"{name}: output file differs from direct")


def run_tests(h: Harness, built_shim: Path) -> None:
    out = ["--out", "out.obj"]

    h.compare_modes("basic", out + ["-c", "file.cpp", "/Fofile.obj"], test_env="plain")
    h.compare_modes("quoting", out + ["a b", 'say "hi"', "trailing\\", "back\\\\slash dir\\", "", "@file.rsp",
                                      "/DNAME=\"quoted value\"", "tab\there", "%NOT_EXPANDED%", "^caret&amp|pipe"],
                    test_env="quoting")
    h.compare_modes("unicode", out + ["héllo", "日本語/ファイル.cpp", "emoji-\U0001F600"], test_env="ünïcödé-环境")
    h.compare_modes("exit-code", out + ["--exit", "3"], expect_exit=3)
    h.compare_modes("no-output-file", ["--exit", "1"], expect_exit=1)
    h.compare_modes("env-unset", out)
    h.compare_modes("env-empty-ish", out, test_env=" spaces and = signs ")
    h.compare_modes("large-output", out + ["--spam", "20000"])
    h.compare_modes("merged-streams", out + ["--spam", "2000"], merge=True)
    h.compare_modes("many-args", out + [f"/I path/number/{i}" for i in range(1000)])

    print("- output to a file", flush=True)
    cwd = h.root / "work" / "to-file"
    cwd.mkdir(parents=True)
    captured = {}
    for mode in ("direct", "shim"):
        with open(cwd / f"{mode}.log", "wb") as log:
            exe = h.compiler if mode == "direct" else h.shim
            code = subprocess.run([str(exe), "--spam", "50"], cwd=str(cwd), env=h.env(), stdout=log,
                                  stderr=subprocess.STDOUT, timeout=60).returncode
        captured[mode] = (code, (cwd / f"{mode}.log").read_bytes())
    h.check(captured["direct"] == captured["shim"], "stdout and stderr redirected to one file match a direct run")

    print("- 64 compiles at once", flush=True)
    cwd = h.root / "work" / "parallel"
    cwd.mkdir(parents=True)

    def one(i: int) -> tuple:
        code, stdout, _ = h.run("shim", ["--out", f"out-{i}.obj", f"unit-{i}.cpp", "--exit", str(i % 5)], cwd=cwd,
                                test_env=f"job-{i}")
        return i, code, stdout

    with concurrent.futures.ThreadPoolExecutor(max_workers=64) as pool:
        for i, code, stdout in pool.map(one, range(64)):
            record = cwd / f"out-{i}.obj"
            text = record.read_text(encoding="utf-8") if record.exists() else ""
            h.check(code == i % 5, f"parallel job {i} exit code {code}")
            h.check(f"env=job-{i}\n" in text and f"=unit-{i}.cpp\n" in text, f"parallel job {i} got its own arguments and environment")
            h.check(b"fake-compiler:" in stdout, f"parallel job {i} got its own stdout")

    print("- pch_debug_info adds the flag to PCH compiles only", flush=True)
    pch_shim = h.install_shim(built_shim, "pch-debug-info", settings=["pch_debug_info = 1"])
    cwd = h.root / "work" / "pch-debug-info"
    cwd.mkdir(parents=True)
    (cwd / "pch.rsp").write_text('"pch.cpp"\n/Yc"pch.h"\n/Fp"pch.h.pch"\n', encoding="utf-8")
    (cwd / "unit.rsp").write_text('"unit.cpp"\n/Yu"pch.h"\n', encoding="utf-8")
    flag = "/clang:-fpch-debuginfo"
    cases = [("a PCH compile", ["/c", "/Ycpch.h", "pch.cpp"], True),
             ("a PCH compile in a response file", ["@pch.rsp", "/nologo"], True),
             ("a compile that uses a PCH", ["@unit.rsp", "/Yupch.h"], False)]
    for what, argv, expect in cases:
        record = cwd / "out.obj"
        code, _, _ = h.run("shim", out + argv, cwd=cwd, shim=pch_shim)
        lines = record.read_text(encoding="utf-8").splitlines() if record.exists() else []
        arg_lines = [line.split("=", 1)[1] for line in lines if line.startswith("arg[")]
        h.check(code == 0 and arg_lines[:len(out) + len(argv)] == out + argv,
                f"{what}: the original arguments arrive unchanged, in order: {arg_lines}")
        h.check((arg_lines[len(out) + len(argv):] == [flag]) if expect else (flag not in arg_lines),
                f"{what}: flag {'added once at the end' if expect else 'not added'}: {arg_lines}")
        if record.exists():
            record.unlink()
    code, _, _ = h.run("shim", out + ["/c", "/Ycpch.h", "pch.cpp"], cwd=cwd)
    h.check(flag not in (cwd / "out.obj").read_text(encoding="utf-8"), "without the setting a PCH compile is untouched")

    print("- resource_dir goes first, so that the command line's own wins", flush=True)
    resource_shim = h.install_shim(built_shim, "resource dir", settings=["resource_dir = ../lib dir/20"])
    code, _, _ = h.run("shim", out + ["/c", "a.cpp", "-resource-dir=x"], cwd=cwd, shim=resource_shim)
    arg_lines = [line.split("=", 1)[1] for line in (cwd / "out.obj").read_text(encoding="utf-8").splitlines() if line.startswith("arg[")]
    h.check(code == 0 and arg_lines[0].startswith("-resource-dir=") and arg_lines[0].replace("\\", "/").endswith("../lib dir/20")
            and arg_lines[1:] == out + ["/c", "a.cpp", "-resource-dir=x"], f"resource_dir: {arg_lines}")

    print("- a compiler that does not exist", flush=True)
    missing = h.install_shim(built_shim, "missing-compiler", compiler=h.root / f"no-such-compiler{EXE}")
    code, _, err = h.run("shim", ["x.cpp"], cwd=h.root, shim=missing)
    h.check(code == SHIM_FAILURE, f"missing compiler: exit {code}, expected {SHIM_FAILURE}")
    h.check(b"ucc:" in err, "missing compiler: the shim says why")

    print("- no ucc.cfg", flush=True)
    bare = h.root / "bare" / f"clang-cl{EXE}"
    bare.parent.mkdir()
    shutil.copy2(built_shim, bare)
    code, _, err = h.run("shim", ["x.cpp"], cwd=h.root, shim=bare)
    h.check(code == SHIM_FAILURE and b"ucc.cfg" in err, "a shim without ucc.cfg fails with a clear message")

    print("- UCC_REAL_COMPILER", flush=True)
    # The package's shim has no real_compiler: ucc-build names the build's own clang-cl instead.
    cwd = h.root / "work" / "real-compiler"
    cwd.mkdir(parents=True)
    result = subprocess.run([str(missing), "--out", "out.obj"], cwd=str(cwd),
                            env=h.env(UCC_REAL_COMPILER=str(h.compiler)), capture_output=True, timeout=60)
    h.check(result.returncode == 0 and (cwd / "out.obj").exists(), "UCC_REAL_COMPILER replaces ucc.cfg's real_compiler")
    unset = h.root / "unset" / "bin"
    unset.mkdir(parents=True)
    shutil.copy2(built_shim, unset / f"ucc-shim{EXE}")
    (unset / "ucc.cfg").write_text("frontend = 0\n", encoding="utf-8")
    result = subprocess.run([str(unset / f"ucc-shim{EXE}"), "--out", "out2.obj"], cwd=str(cwd),
                            env=h.env(UCC_REAL_COMPILER=str(h.compiler)), capture_output=True, timeout=60)
    h.check(result.returncode == 0 and (cwd / "out2.obj").exists(), "a ucc.cfg without real_compiler works with UCC_REAL_COMPILER")
    result = subprocess.run([str(unset / f"ucc-shim{EXE}"), "--out", "out3.obj"], cwd=str(cwd), env=h.env(),
                            capture_output=True, timeout=60)
    h.check(result.returncode == SHIM_FAILURE and b"UCC_REAL_COMPILER" in result.stderr,
            "without either the shim says what is missing")

    print("- under UBA", flush=True)
    # (UCC_UBA=1 stands in for the detours of Unreal Build Accelerator's processes.)
    cwd = h.root / "work" / "uba"
    cwd.mkdir(parents=True)
    result = subprocess.run([str(h.shim), "--out", "out.obj", "--exit", "2"], cwd=str(cwd),
                            env=h.env(UCC_UBA="1"), capture_output=True, timeout=60)
    h.check(result.returncode == 2 and (cwd / "out.obj").exists(), f"under UBA the shim runs the compiler: {result.stderr!r}")
    # Its frontend log line goes to a file of the compile's own, replaced when it compiles again.
    logs = h.root / "logs"
    uba_shim = h.install_shim(built_shim, "uba", settings=["frontend = 1", f"frontend_log = {logs / 'frontend.log'}"])
    compile_c = ["/c", "plain.c", "/Foplain.obj", "--out", "out.obj"]
    for _ in range(2):
        result = subprocess.run([str(uba_shim), *compile_c], cwd=str(cwd), env=h.env(UCC_UBA="1"), capture_output=True,
                                timeout=60)
        h.check(result.returncode == 0, f"a compile under UBA through the frontend route: {result.stderr!r}")
    lines = sorted(logs.glob("frontend-uba/*.log"))
    h.check(len(lines) == 1 and lines[0].read_text().startswith("clang-cl\t"),
            f"under UBA each compile has one log file in frontend-uba: {lines}")
    h.check(not (logs / "frontend.log").exists(), "under UBA the shared frontend log is not appended to")
    result = subprocess.run([str(uba_shim), *compile_c], cwd=str(cwd), env=h.env(UCC_UBA="0"), capture_output=True,
                            timeout=60)
    h.check(result.returncode == 0 and (logs / "frontend.log").read_text().startswith("clang-cl\t"),
            "UCC_UBA=0: the shared frontend log, as without UBA")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--shim", required=True)
    parser.add_argument("--compiler", required=True, help="the fake compiler built from fake_compiler.cpp")
    parser.add_argument("--keep", action="store_true", help="keep the temporary folder")
    args = parser.parse_args()

    root = Path(tempfile.mkdtemp(prefix="ucc-e2e-")).resolve()
    harness = Harness(args, root)
    try:
        run_tests(harness, Path(args.shim).resolve())
    finally:
        if args.keep:
            print(f"kept {root}")
        else:
            shutil.rmtree(root, ignore_errors=True)
    print(f"{harness.checks - harness.failures}/{harness.checks} checks passed")
    return 1 if harness.failures else 0


if __name__ == "__main__":
    sys.exit(main())
