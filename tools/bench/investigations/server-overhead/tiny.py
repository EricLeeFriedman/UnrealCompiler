"""Startup cost: N compiles of an empty file, direct vs through the server."""
import os, statistics, sys
REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "..", ".."))
sys.path.insert(0, REPO + r"\tools\bench")
import quick

d = os.path.join(REPO, "bench-results", "tiny-compile")
os.makedirs(d, exist_ok=True)
open(os.path.join(d, "e.cpp"), "w").write("int f() { return 1; }\n")
REAL = r"C:\Program Files\LLVM\bin\clang-cl.exe"
SHIM = REPO + r"\ucc-toolchain\bin\clang-cl.exe"
SRV = REPO + r"\ucc-toolchain\bin\ucc-server.exe"
n, jobs, reps = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
acts = [{"exe": None, "args": f'/nologo /c e.cpp /Foo{i}.obj', "cwd": d, "outputs": [os.path.join(d, f"o{i}.obj")]} for i in range(n)]
quick.set_affinity(0x555)
env = {**os.environ, "UCC_REQUIRE_SERVER": "1"}
server = quick.start_server([SRV], [SRV, "--ping"], [SRV, "--stop"], env)
res = {"direct": [], "server": []}


def stats():
    import subprocess
    out = subprocess.run([SRV, "--stats"], capture_output=True, text=True).stdout
    return int(dict(l.split("=", 1) for l in out.split())["child_cpu_ms_total"])

try:
    for r in range(reps + 1):
        for mode, exe in (("direct", REAL), ("server", SHIM)):
            st0 = stats()
            t0 = sum(os.times()[:2])
            b = quick.run_batch([dict(a, exe=exe) for a in acts], env, jobs, server if mode == "server" else None)
            assert not b["failed"], [x["output"] for x in b["results"] if x["exit_code"]][:1]
            py = sum(os.times()[:2]) - t0; print(f"   python itself: {py:.3f} s CPU, rest of machine: {b['machine_cpu_s'] - b['cpu_s'] - py:.3f} s")
            if mode == "server":
                print(f"   clang-cl processes themselves: {(stats() - st0) / 1000:.3f} s CPU")
            shim = sum(x["cpu_s"] for x in b["results"]) if mode == "server" else 0
            print(f"rep {r} {mode} wall {b['wall_s']:.3f} cpu {b['cpu_s']:.3f} (shims {shim:.3f}, server job {b.get('server_cpu_s')})", flush=True)
            if r:
                res[mode].append((b["wall_s"], b["cpu_s"]))
finally:
    quick.stop_server(server, [SRV, "--stop"])
for m, v in res.items():
    w, c = statistics.fmean(x[0] for x in v), statistics.fmean(x[1] for x in v)
    print(f"{m}: wall {w:.3f} s, cpu {c:.3f} s, per compile {1000 * c / n:.1f} ms CPU, {1000 * w * jobs / n:.1f} ms slot time")


