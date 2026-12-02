"""Compare COFF objects in two dirs, ignoring debug sections (.debug$S/$T/$H).
Compares: section list (name, flags, size), raw data, relocations (by symbol NAME), and the
set of external symbols. Objects are matched by file name. usage: compare_code.py dirA dirB
"""
import struct, sys, os, glob, hashlib

def parse(path):
    b = open(path, "rb").read()
    if b[:4] == b"\x00\x00\xff\xff":  # bigobj
        (_, _, ver, mach, ts) = struct.unpack_from("<HHHHI", b, 0)
        nsec, symptr, nsym = struct.unpack_from("<III", b, 44)
        hdr = 56; symsz = 20; big = True
    else:
        mach, nsec, ts, symptr, nsym, optsz, ch = struct.unpack_from("<HHIIIHH", b, 0)
        hdr = 20; symsz = 18; big = False
    strtab = symptr + nsym * symsz
    def name_of(raw):
        if raw[:4] == b"\0\0\0\0":
            off = struct.unpack("<I", raw[4:])[0]
            e = b.index(b"\0", strtab + off)
            return b[strtab + off:e].decode("latin1")
        return raw.rstrip(b"\0").decode("latin1")
    syms = []
    i = 0
    while i < nsym:
        o = symptr + i * symsz
        raw = b[o:o + 8]
        if big:
            val, sec, typ, cls, naux = struct.unpack_from("<IiHBB", b, o + 8)
        else:
            val, sec, typ, cls, naux = struct.unpack_from("<IhHBB", b, o + 8)
        syms.append((name_of(raw), val, sec, cls))
        for _ in range(naux):
            syms.append(None)
        i += 1 + naux
    secs = []
    for s in range(nsec):
        o = hdr + s * 40
        nm = b[o:o + 8]
        vs, va, rsz, rptr, relptr, _, nrel, _, flags = struct.unpack_from("<IIIIIIHHI", b, o + 8)
        n = nm.rstrip(b"\0").decode("latin1")
        if n.startswith("/"):
            off = int(n[1:]); e = b.index(b"\0", strtab + off); n = b[strtab + off:e].decode("latin1")
        data = b[rptr:rptr + rsz] if rptr else b""
        if flags & 0x01000000 and nrel == 0xFFFF:
            nrel = struct.unpack_from("<I", b, relptr)[0]; relptr += 10; nrel -= 1
        rels = []
        for r in range(nrel):
            va_, si, ty = struct.unpack_from("<IIH", b, relptr + r * 10)
            rels.append((va_, syms[si][0], ty))
        secs.append((n, flags, rsz, hashlib.sha1(data).hexdigest(), tuple(rels)))
    # comdat/section symbol names give identity to sections: collect per-section defining symbols
    defs = {}
    for s in syms:
        if s and s[2] > 0 and s[3] in (2, 3):
            defs.setdefault(s[2], []).append((s[0], s[1], s[3]))
    ext = sorted((s[0], s[2] > 0) for s in syms if s and s[3] == 2)
    out = []
    for idx, sc in enumerate(secs, 1):
        if sc[0].startswith(".debug"):
            continue
        out.append(sc + (tuple(sorted(defs.get(idx, []))),))
    return out, ext

A, B = sys.argv[1], sys.argv[2]
same = diff = 0
for fa in sorted(glob.glob(os.path.join(A, "*.obj"))):
    fb = os.path.join(B, os.path.basename(fa))
    sa, ea = parse(fa); sb, eb = parse(fb)
    if sa == sb and ea == eb:
        same += 1
    else:
        diff += 1
        ka = sorted(sa, key=str); kb = sorted(sb, key=str)
        why = "order-only" if ka == kb and ea == eb else "CONTENT"
        if ea != eb:
            why += " extsyms(+%d,-%d)" % (len(set(eb) - set(ea)), len(set(ea) - set(eb)))
            ex = list(set(eb) ^ set(ea))[:4]
            why += " " + str(ex)
        if ka != kb:
            na = set(ka); nb = set(kb)
            why += " secs(onlyA %d, onlyB %d of %d)" % (len(na - nb), len(nb - na), len(na))
            ex = [(x[0], x[5][:2]) for x in list(na - nb)[:3]]
            why += " " + str(ex)
        print(os.path.basename(fa), why)
print("identical (non-debug):", same, "different:", diff)
