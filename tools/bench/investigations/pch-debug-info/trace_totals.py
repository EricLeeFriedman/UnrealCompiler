"""Sum the "Total ..." events of every time trace in a folder written by trace_all.py.
usage: trace_totals.py <dir>
"""
import json, glob, os, sys, collections
tot = collections.Counter()
n = 0
for f in glob.glob(os.path.join(sys.argv[1], "*.json")):
    if f.endswith("times.json"): continue
    n += 1
    for e in json.load(open(f))["traceEvents"]:
        if e.get("name", "").startswith("Total "):
            tot[e["name"]] += e["dur"] / 1e6
print(n, "traces")
for k, v in tot.most_common(45):
    print("%9.1f  %s" % (v, k))
