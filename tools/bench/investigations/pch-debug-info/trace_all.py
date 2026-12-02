r"""Compile the quick sample directly with the real clang-cl, six at a time on the performance
cores, with -ftime-trace and any extra flags. Objects, .d files and traces go to <outdir>, so
the quick cache's own outputs are left alone. Prints wall seconds and the sum of the compiles.

usage: trace_all.py <outdir> [extra clang-cl args...]
env:   CACHE  quick cache to take the commands from (default bench-results/quick-cache/ucc)
       CLANG  compiler to run (default C:\Program Files\LLVM\bin\clang-cl.exe)
"""
import json, os, subprocess, sys, time, ctypes
from concurrent.futures import ThreadPoolExecutor

REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", ".."))
CACHE = os.environ.get("CACHE", os.path.join(REPO, "bench-results", "quick-cache", "ucc"))
CLANG = os.environ.get("CLANG", r"C:\Program Files\LLVM\bin\clang-cl.exe")
out = sys.argv[1]
extra = sys.argv[2:]
os.makedirs(out, exist_ok=True)
cap = json.load(open(os.path.join(CACHE, "capture.json")))
k32 = ctypes.windll.kernel32
k32.SetProcessAffinityMask(k32.GetCurrentProcess(), 0xFFF)

def run(i_a):
    i, a = i_a
    base = os.path.join(out, "%03d-%s" % (i, a["desc"]))
    cmd = '"%s" %s /Fo"%s.obj" /clang:-MF"%s.d" /clang:-ftime-trace="%s.json" /clang:-ftime-trace-granularity=500 %s' % (
        CLANG, a["args"], base, base, base, " ".join(extra))
    t = time.perf_counter()
    p = subprocess.run(cmd, cwd=a["cwd"], capture_output=True, text=True)
    dt = time.perf_counter() - t
    if p.returncode:
        open(base + ".log", "w").write(p.stdout + p.stderr)
    return a["desc"], p.returncode, dt

t0 = time.perf_counter()
with ThreadPoolExecutor(6) as ex:
    res = list(ex.map(run, enumerate(cap["sample"])))
print("wall", round(time.perf_counter() - t0, 1), "sum", round(sum(r[2] for r in res), 1),
      "failed", [r[0] for r in res if r[1]])
json.dump(res, open(os.path.join(out, "times.json"), "w"))
