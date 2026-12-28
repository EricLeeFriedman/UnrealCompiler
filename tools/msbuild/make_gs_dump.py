#!/usr/bin/env python3
"""Writes a PCSX2 graphics dump (.gs) of random drawing, with no game's data in it, for pcsx2-gsrunner.

    python make_gs_dump.py <out.gs> [--seed N] [--frames N] [--draws N]

Two builds of PCSX2 must draw the same frames from it:
    pcsx2-gsrunner -renderer sw -surfaceless -loop 1 -dumpdir <folder> <out.gs>
"""
import argparse
import random
import struct

W, H = 640, 448
AD = 0xE


def giftag(nloop, flg=0, nreg=1, regs=AD, eop=1):
    return struct.pack("<QQ", nloop | eop << 15 | flg << 58 | (nreg & 15) << 60, regs)


def writes(pairs):
    return giftag(len(pairs)) + b"".join(struct.pack("<QQ", v, r) for r, v in pairs)


def transfer(data):
    return struct.pack("<BBI", 0, 3, len(data)) + data  # (GIF path 3)


def upload(rng, bp, bw, psm, w, h, bits, smooth):
    size = w * h * bits // 8
    if smooth:
        data = bytearray()
        r, g, b = (rng.randrange(1, 6) for _ in range(3))
        for y in range(h):
            for x in range(w):
                data += bytes((x * r & 255, y * g & 255, (x ^ y) * b & 255, (x + y) & 0xFF))
        data = bytes(data)[:size]
    else:
        data = rng.randbytes(size)
    data += bytes(-len(data) % 16)
    out = writes([(0x50, (bp << 32) | (bw << 48) | (psm << 56)), (0x51, 0), (0x52, w | h << 32), (0x53, 0)])
    # (An image tag holds up to 32,767 quadwords.)
    return transfer(out + giftag(len(data) // 16, flg=2, nreg=0, regs=0) + data)


def registers(frame_bp):
    regs = bytearray(8192)

    def put(at, v):
        struct.pack_into("<Q", regs, at, v)
    put(0x00, 1 | 1 << 2 | 1 << 5 | 1 << 7 | 0xFF << 8)       # PMODE: circuit 1, alpha 255
    put(0x20, 1 | 0 << 1)                                       # SMODE2: interlaced, field
    put(0x10, 0x740834504)  # SMODE1: NTSC
    put(0x60, 0xC7800601A01801)                                 # SYNCV: NTSC
    fb = (frame_bp // 32) | (W // 64) << 9
    disp = 636 | 50 << 12 | 3 << 23 | (W * 4 - 1) << 32 | (H - 1) << 44
    for at in (0x70, 0x90):
        put(at, fb)
        put(at + 0x10, disp)
    return bytes(regs)


FRAME_BP, Z_BP, TEX_BP = 0, 0x1180, 0x2300


def scene(rng, draws):
    out = [transfer(writes([
        (0x4C, FRAME_BP | (W // 64) << 16), (0x4E, (Z_BP // 32) | rng.choice((0, 1, 2)) << 24),
        (0x18, 0), (0x40, 0 | (W - 1) << 16 | (H - 1) << 48), (0x1A, 1), (0x46, 1), (0x45, 0), (0x47, 1 << 16 | 1 << 17),
        (0x3B, 0x80 << 32), (0x44, rng.getrandbits(63) & 0x7777777777777777), (0x49, 0), (0x4A, 0), (0x08, 0), (0x14, 0),
        (0x00, 6), (0x01, rng.getrandbits(24) | 0x80 << 24), (0x05, 0), (0x05, W * 16 | (H * 16) << 16)]))]
    textures = [(0, 32, 7, 7), (0x13, 8, 8, 8), (0x14, 4, 8, 7), (2, 16, 7, 7)]
    for k, (psm, bits, tw, th) in enumerate(textures):
        out.append(upload(rng, TEX_BP + 0x100 * k, max(1, (1 << tw) // 64), psm, 1 << tw, 1 << th, bits, k == 0 or rng.random() < .3))
    clut = TEX_BP + 0x500
    out.append(upload(rng, clut, 1, 0, 16, 16, 32, True))
    for _ in range(draws):
        p = []
        prim = rng.choice((0, 1, 2, 3, 3, 4, 5, 6, 6))
        textured, uv = rng.random() < .7, rng.random() < .5
        gouraud, fog, blend, aa = (rng.random() < x for x in (.5, .3, .5, .2))
        psm, _, tw, th = rng.choice(textures)
        k = [t[0] for t in textures].index(psm)
        tex0 = (TEX_BP + 0x100 * k) | max(1, (1 << tw) // 64) << 14 | psm << 20 | tw << 26 | th << 30 | rng.randrange(2) << 34
        tex0 |= rng.randrange(4) << 35 | clut << 37 | 1 << 61
        p += [(0x3F, 0), (0x06, tex0), (0x14, rng.randrange(2) << 5 | rng.randrange(2) << 6), (0x08, rng.randrange(3) | rng.randrange(3) << 2),
              (0x42, rng.randrange(3) | rng.randrange(3) << 2 | rng.randrange(3) << 4 | rng.randrange(3) << 6 | rng.randrange(256) << 32),
              (0x47, rng.randrange(2) | rng.randrange(8) << 1 | rng.randrange(256) << 4 | rng.randrange(4) << 12 | 1 << 16 | rng.randrange(1, 4) << 17),
              (0x45, rng.randrange(2)), (0x46, rng.randrange(2)), (0x3D, rng.getrandbits(24)),
              (0x4C, FRAME_BP | (W // 64) << 16 | (rng.getrandbits(32) if rng.random() < .1 else 0) << 32),
              (0x00, prim | gouraud << 3 | textured << 4 | fog << 5 | blend << 6 | aa << 7 | uv << 8)]
        count = {0: 4, 1: 4, 2: 6, 3: 6, 4: 7, 5: 7, 6: 4}[prim]
        cx, cy, spread = rng.randrange(W), rng.randrange(H), rng.choice((8, 60, 300))
        for _ in range(count):
            x = min(max(cx + rng.uniform(-spread, spread), 0), W + 60)
            y = min(max(cy + rng.uniform(-spread, spread), 0), H + 60)
            q = rng.uniform(.5, 2.)
            if gouraud or _ == 0:
                p.append((0x01, rng.getrandbits(32) | struct.unpack("<I", struct.pack("<f", q))[0] << 32))
            p.append((0x03, rng.randrange(1 << (tw + 4)) | rng.randrange(1 << (th + 4)) << 16))
            p.append((0x02, struct.unpack("<Q", struct.pack("<ff", rng.uniform(-1, 2) * q, rng.uniform(-1, 2) * q))[0]))
            p.append((0x0A, rng.randrange(256) << 56))
            p.append((0x05, int(x * 16) | int(y * 16) << 16 | rng.getrandbits(24) << 32))
        out.append(transfer(writes(p)))
    return b"".join(out)


def main():
    a = argparse.ArgumentParser()
    a.add_argument("out")
    a.add_argument("--seed", type=int, default=1)
    a.add_argument("--frames", type=int, default=30)
    a.add_argument("--draws", type=int, default=300)
    a = a.parse_args()
    rng = random.Random(a.seed)
    # A state of version 8 that is all zeros, longer than any version needs.
    state = struct.pack("<I", 8) + bytes(4 * 1024 * 1024 + 4096)
    serial = b"RANDOM"
    header = struct.pack("<9I", 8, len(state), 36, len(serial), 0, 0, 0, 36 + len(serial), 0) + serial
    regs = registers(FRAME_BP)
    with open(a.out, "wb") as f:
        f.write(struct.pack("<II", 0xFFFFFFFF, len(header)) + header + state + regs)
        for i in range(a.frames):
            f.write(scene(rng, a.draws))
            f.write(b"\x03" + regs + b"\x01" + bytes([i & 1]))


main()
