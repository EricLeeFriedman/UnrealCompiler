"""Builds our compiler four ways, has each compile our own sources, and adds up the frontend's phases."""
import glob, json, os, subprocess, sys
root = os.getcwd()
llvm = root + "\\llvm\\bin\\"
def sh(cmd, **env):
    print("+", *cmd, env, flush=True)
    p = subprocess.run(cmd, env={**os.environ, **env}, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
    print(p.stdout[-1500:], flush=True)
    if p.returncode: sys.exit(p.returncode)
def build(out, *args): sh([sys.executable, "build.py", "build", "--out", out, *args])
def ours(exe, out, **env):
    sh([sys.executable, "build.py", "build", "--compiler", "ucc", "--ucc", exe + "\\bin\\ucc-shim.exe", "--real-clang-cl", llvm + "clang-cl.exe",
        "--out", out, "--jobs", "2"], **env)
cc = llvm + "clang-cl.exe"
build("t\\cl", "--compiler", "cl")
build("t\\clang", "--compiler", cc)
build("t\\lto", "--compiler", cc, "--lto")
build("t\\gen", "--compiler", cc, "--lto", "--pgo", "generate")
os.makedirs("t\\raw", exist_ok=True)
ours("t\\gen", "t\\train", LLVM_PROFILE_FILE=root + "\\t\\raw\\%p.profraw")
raw = glob.glob("t\\raw\\*.profraw")
open("t\\raw.txt", "w").write("\n".join(raw))
sh([llvm + "llvm-profdata.exe", "merge", "-o", "t\\p.profdata", "--input-files=t\\raw.txt"])
build("t\\pgo", "--compiler", cc, "--lto", "--pgo", "use", "--pgo-profile", root + "\\t\\p.profdata")
names = ["cl", "clang", "lto", "pgo"]
best = {}
for rep in range(3):
    for n in names if rep % 2 == 0 else names[::-1]:
        out = "t\\out_%s_%d" % (n, rep)
        ours("t\\" + n, out, UCC_PROFILE="1")
        for f in glob.glob(out + "\\**\\*.prof", recursive=True):
            for line in open(f, errors="replace"):
                try: r = json.loads(line)
                except ValueError: continue
                if "sema_ir_us" not in r: continue
                v = r["preprocess_us"] + r["parse_us"] + r["sema_ir_us"]
                k = (n, os.path.basename(f))
                best[k] = min(best.get(k, 1 << 60), v)
for n in names:
    v = [t for (m, _), t in best.items() if m == n]
    print("RESULT %s files %d frontend %.2f s" % (n, len(v), sum(v) / 1e6), flush=True)
