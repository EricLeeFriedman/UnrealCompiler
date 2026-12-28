"""Link the sample objects of one module (+ its PCH object) into a DLL with a PDB, for two
variants, and compare the complete type definitions in the two PDBs.
The link is forced (/force, /noentry), since a sample of a module does not link cleanly; a PDB
is still written for most modules. Objects are named NNN-<file>.obj as save_objects.py and
trace_all.py write them; the PCH object comes from each variant's quick cache.
usage: compare_pdb_types.py <module> <objdirA> <cacheA> <objdirB> <cacheB> <workdir>
"""
import json, os, re, subprocess, sys
LLVM = r"C:\Program Files\LLVM\bin"
mod, dirA, cacheA, dirB, cacheB, work = sys.argv[1:7]
os.makedirs(work, exist_ok=True)

def link(tag, objdir, cache):
    cap = json.load(open(os.path.join(cache, "capture.json")))
    objs = []; pch = set()
    for i, a in enumerate(cap["sample"]):
        rsp = re.search(r'@"([^"]+)"', a["args"]).group(1)
        if os.path.basename(os.path.dirname(rsp)) != mod:
            continue
        objs.append(os.path.join(objdir, "%03d-%s.obj" % (i, a["desc"])))
        for line in open(rsp, encoding="utf-8"):
            m = re.match(r'/FI"(.*(?:PCH)[^"]*\.h)"', line.strip())
            if m and os.path.exists(m.group(1) + ".obj"):
                pch.add(m.group(1) + ".obj")
    pdb = os.path.join(work, tag + ".pdb")
    cmd = [os.path.join(LLVM, "lld-link.exe"), "/dll", "/noentry", "/force", "/debug:ghash", "/nologo",
           "/out:" + os.path.join(work, tag + ".dll"), "/pdb:" + pdb, "/ignore:4099", "/nodefaultlib"] + objs + sorted(pch)
    p = subprocess.run(cmd, capture_output=True, text=True)
    print(tag, len(objs), "objs +", [os.path.basename(x) for x in pch], "link exit", p.returncode,
          "pdb MB", round(os.path.getsize(pdb) / 1e6, 1) if os.path.exists(pdb) else None)
    if not os.path.exists(pdb):
        print(p.stderr[-2000:]); sys.exit(1)
    dump = os.path.join(work, tag + ".types.txt")
    with open(dump, "w", encoding="utf-8", errors="replace") as f:
        subprocess.run([os.path.join(LLVM, "llvm-pdbutil.exe"), "dump", "-types", pdb], stdout=f)
    return dump

def parse(dump):
    """-> {unique name: (kind, sizeof-or-None, nfields)} for complete (non forward-ref) UDTs/enums"""
    recs = {}; flists = {}; cur = None
    head = re.compile(r"^\s*(0x[0-9A-F]+) \| (LF_\w+) \[size = \d+\](?: `(.*)`)?")
    for line in open(dump, encoding="utf-8", errors="replace"):
        m = head.match(line)
        if m:
            cur = {"id": m.group(1), "kind": m.group(2), "name": m.group(3), "n": 0, "lines": []}
            if cur["kind"] == "LF_FIELDLIST":
                flists[cur["id"]] = cur
            elif cur["kind"] in ("LF_CLASS", "LF_STRUCTURE", "LF_UNION", "LF_ENUM", "LF_INTERFACE"):
                recs[cur["id"]] = cur
            else:
                cur = None
            continue
        if cur is None:
            continue
        if cur["kind"] == "LF_FIELDLIST":
            if line.lstrip().startswith("- LF_"):
                cur["n"] += 1
        else:
            cur["lines"].append(line.strip())
    out = {}; fwd = set()
    for r in recs.values():
        txt = " ".join(r["lines"])
        u = re.search(r"unique name: `([^`]*)`", txt)
        key = u.group(1) if u else r["name"]
        if "forward ref" in txt:
            fwd.add(key); continue
        fl = re.search(r"field list: (0x[0-9A-F]+)", txt)
        sz = re.search(r"sizeof (\d+)", txt)
        n = flists[fl.group(1)]["n"] if fl and fl.group(1) in flists else -1
        out[key] = (r["kind"], sz.group(1) if sz else None, n)
    return out, fwd

A, fa = parse(link("A", dirA, cacheA))
B, fb = parse(link("B", dirB, cacheB))
missing = [k for k in A if k not in B]
extra = [k for k in B if k not in A]
changed = [k for k in A if k in B and A[k] != B[k]]
print("complete types: A", len(A), "B", len(B))
print("in A but not complete in B:", len(missing), missing[:15])
print("in B but not in A:", len(extra), extra[:5])
print("different size/kind/field count:", len(changed), [(k, A[k], B[k]) for k in changed[:5]])
print("forward-only (never completed): A", len(fa - set(A)), "B", len(fb - set(B)))
