"""Compile sample actions of the ucc capture twice, with the real clang-cl and through the shim,
and compare every output byte for byte."""
import hashlib, json, os, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

cap = json.load(open(sys.argv[1], encoding="utf-8"))
real = sys.argv[2]
count = int(sys.argv[3]) if len(sys.argv) > 3 else len(cap["sample"])
acts = cap["sample"][:count]
env = {**os.environ, "UCC_REQUIRE_SERVER": "1"}


def run(a, exe):
    r = subprocess.run(f'"{exe}" {a["args"]}', cwd=a["cwd"], env=env, capture_output=True)
    if r.returncode:
        raise SystemExit(f"{a['source']} failed with {exe}: {r.stdout[-2000:]} {r.stderr[-2000:]}")
    return {o: hashlib.sha256(open(o, "rb").read()).hexdigest() for o in a["outputs"] if os.path.exists(o)}


def both(a):
    h1 = run(a, real)
    h2 = run(a, a["exe"])
    return a["source"], h1, h2


same = diff = 0
with ThreadPoolExecutor(6) as pool:
    for src, h1, h2 in pool.map(both, acts):
        for o in h1:
            if h1[o] == h2.get(o):
                same += 1
            else:
                diff += 1
                print("DIFFERENT", o)
print(f"{len(acts)} actions, {same} outputs identical, {diff} different")
