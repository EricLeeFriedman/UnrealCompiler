"""Copy the quick sample's objects out of a quick cache as NNN-<file>.obj, before a run
overwrites them. usage: save_objects.py <outdir> [cache dir]
"""
import json, os, shutil, sys
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", ".."))
cache = sys.argv[2] if len(sys.argv) > 2 else os.path.join(REPO, "bench-results", "quick-cache", "ucc")
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
cap = json.load(open(os.path.join(cache, "capture.json")))
n = 0
for i, a in enumerate(cap["sample"]):
    obj = [o for o in a["outputs"] if o.endswith(".obj")][0]
    if os.path.exists(obj):
        shutil.copy2(obj, os.path.join(out, "%03d-%s.obj" % (i, a["desc"]))); n += 1
print("copied", n)
