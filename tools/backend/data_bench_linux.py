#!/usr/bin/env python3
"""The `data` and `vector` benchmarks (tests/bench/data_bench.cpp, vector_bench.cpp) on Linux: how fast is the code each backend makes?

    python3 tools/backend/data_bench_linux.py --clang ~/llvm20/bin/clang llvm-O2 llvm-O0 ours ours-on-O2

The program is compiled once to a Windows module by clang, every backend named (as in backends.py)
makes an object of that module, and the object runner runs each. The first backend is the reference:
the others are printed as multiples of its times, and a "!" marks a wrong checksum (which also makes
the exit status 1). Times are of the whole processor's counter, on whatever machine this is: good for
finding what is slow and for comparing before with after, not for the record, which is made on Windows
(docs/backend/speed-benchmarks.md).

Where a loop happens to be in a cache line can change its time by a fifth. So the code is moved by 16 bytes from
round to round, and a time is the mean of the places tried, of each of them the best: use 4 rounds, or a multiple,
to decide about small differences.

--ucc-frontend <exe>: every backend but the first gets the module our own frontend writes, as in a build, where otherwise it is
clang's too. (Built with -DDATA_OUR_FRONTEND and the headers for vectors that come with clang.)
--program vector takes the benchmark of an engine's vector math in place of `data`.
--keep <folder> leaves the modules and objects there; --only <text>, --scale and --reps are the program's.
"""
import argparse
import math
import os
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "tests", "conformance"))
import backends
import conformance  # noqa: E402  (our frontend's jobs)

SYSROOT = os.path.join(backends.REPO, "tests", "conformance", "sysroot", "include")
# (Plain loops of which a ".simd" kernel is the counterpart: reported, not counted.)
PLAIN = {"transform", "integrate", "cull", "blend", "bits"}


PLACES = 16  # how far apart, in 16 bytes, the places of the code are that are tried


def mean(values):
    return sum(values) / len(values)


def counter_ghz():
    with open("/proc/cpuinfo", encoding="utf-8") as f:
        text = f.read()
    named = re.search(r"model name.*@ ([0-9.]+)GHz", text)
    return float(named.group(1)) if named else float(re.search(r"cpu MHz\s*:\s*([0-9.]+)", text).group(1)) / 1000


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("backends", nargs="+")
    p.add_argument("--program", choices=("data", "vector"), default="data")
    p.add_argument("--clang", default="clang")
    p.add_argument("--objrun")
    p.add_argument("--ucc-frontend")
    p.add_argument("--scale", type=int, default=20)
    p.add_argument("--reps", type=int, default=3)
    p.add_argument("--rounds", type=int, default=4, help="how often each program runs, in turn with the others, each time 16 bytes further on")
    p.add_argument("--only", default="")
    p.add_argument("--jobs", type=int, default=1, help="programs run at once (more: sooner, and noisier)")
    p.add_argument("--keep")
    args = p.parse_args()
    with tempfile.TemporaryDirectory(prefix="uc-data-") as temporary:
        folder = args.keep or temporary
        os.makedirs(folder, exist_ok=True)
        module = os.path.join(folder, args.program + "_bench.ll")
        subprocess.check_call([args.clang, "--target=" + backends.TRIPLE, "-nostdlibinc", "-isystem", SYSROOT, "-D__MM_MALLOC_H", "-DDATA_PLAIN_CLOCK",
                               "-DDATA_TSC_CLOCK=%.3f" % counter_ghz(), "-msse4.2", "-mpopcnt", "-ffp-contract=off", "-fno-strict-aliasing", "-fno-exceptions", "-fno-rtti", "-w",
                               "-x", "c++", "-O2", "-Xclang", "-disable-llvm-passes", "-S", "-emit-llvm",
                               os.path.join(backends.REPO, "tests", "bench", args.program + "_bench.cpp"), "-o", module])

        ours = os.path.join(folder, args.program + "_bench.ucc.ll")
        if args.ucc_frontend:
            job = os.path.join(folder, "job")
            os.makedirs(job, exist_ok=True)
            headers = subprocess.run([args.clang, "-print-resource-dir"], capture_output=True, encoding="utf-8", check=True).stdout.strip()
            defines = ["DATA_PLAIN_CLOCK 1", "DATA_OUR_FRONTEND 1", "DATA_TSC_CLOCK %.3f" % counter_ghz(), "__MM_MALLOC_H 1"]
            defines += ["__%s__ 1" % name for name in ("SSE3", "SSSE3", "SSE4_1", "SSE4_2", "POPCNT")]
            conformance.write_job(job, os.path.join(backends.REPO, "tests", "bench", args.program + "_bench.cpp"), "c++",
                                  "".join("#define %s\n" % d for d in defines), includes=[os.path.join(headers, "include")])
            status, out = conformance.run_frontend(os.path.abspath(args.ucc_frontend), job, ir=True)
            counts = re.search(r"functions (\d+) generated (\d+)", out)
            if status != 0 or counts is None or counts.group(1) != counts.group(2):
                sys.exit("our frontend did not compile the program: " + out[-600:])
            os.replace(os.path.join(job, "ucc.ll"), ours)

        def build(item):
            index, backend = item
            obj = os.path.join(folder, "%d.obj" % index)
            ok, log = backends.compile_module(backend, ours if args.ucc_frontend and index else module, obj, args.clang)
            if not ok:
                sys.exit("%s did not compile the module: %s" % (backend, log[-600:]))
            return obj

        def padding(bytes_before):
            obj = os.path.join(folder, "pad%d.obj" % bytes_before)
            source = '.text\n.p2align 6\n.globl uc_bench_padding\nuc_bench_padding:\n.fill %d, 1, 0xCC\n' % (64 + bytes_before)
            subprocess.run([args.clang, "--target=" + backends.TRIPLE, "-x", "assembler", "-c", "-", "-o", obj], input=source, encoding="utf-8", check=True)
            return obj

        def run(item):
            obj, before = item
            command = ["--scale", str(args.scale), "--reps", str(args.reps)] + (["--only", args.only] if args.only else [])
            status, out, err = backends.run_objects([before, obj], timeout=900, args=command, objrun=args.objrun)
            if status != 0:
                sys.exit("%s: exit status %s: %s" % (obj, status, err[-600:]))
            rows = (line.split() for line in out.splitlines() if line.endswith(" ms"))
            return {name: (checksum, float(ms)) for name, checksum, ms, _ in rows}

        with ThreadPoolExecutor(4) as pool:
            objects = list(pool.map(build, enumerate(args.backends)))
        with ThreadPoolExecutor(args.jobs) as pool:
            # (In turn, so that a slow moment of the machine does not fall on one backend alone.)
            pads = [padding(16 * k) for k in range(PLACES)]
            runs = list(pool.map(run, [(obj, pads[r % PLACES]) for r in range(max(args.rounds, 1)) for obj in objects]))
        results = []
        for k in range(len(objects)):
            of_one = runs[k::len(objects)]
            results.append({name: (checksum if all(r[name][0] == checksum for r in of_one) else "differs", mean([min(r[name][1] for r in of_one[p::PLACES]) for p in range(min(PLACES, len(of_one)))]))
                            for name, (checksum, _) in of_one[0].items()})
    reference, wrong = results[0], False
    print("%-16s" % "" + "".join("%14s" % name[-13:] for name in args.backends))
    for kernel, (checksum, ms) in reference.items():
        line = "%-16s%11.1f ms" % ("(%s)" % kernel if kernel in PLAIN else kernel, ms)
        for r in results[1:]:
            same = r[kernel][0] == checksum
            wrong |= not same
            line += "%12.2fx%s" % (r[kernel][1] / ms, " " if same else "!")
        print(line)
    counted = [k for k in reference if k not in PLAIN]
    if counted and len(results) > 1:
        means = [math.exp(sum(math.log(r[k][1] / reference[k][1]) for k in counted) / len(counted)) for r in results[1:]]
        print("%-16s%14s" % ("counted, mean", "") + "".join("%12.2fx " % m for m in means))
    return 1 if wrong else 0


if __name__ == "__main__":
    sys.exit(main())
