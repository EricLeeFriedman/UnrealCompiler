#!/usr/bin/env python3
"""Fetches a few of an engine checkout's binary dependencies, the files Setup.bat would download.

    python tools/engine/fetch_gitdeps.py --engine engine Engine/Source/Programs/Shared/ Directory.Build

Each argument is a path prefix, relative to the folder that holds Engine/. Only the files whose path
starts with one of them are fetched, from the packs that hold them. This is for CI, which compiles
Unreal Build Tool with our engine change (see .github/workflows/ubt-check.yml) and needs a few
dozen of the engine's dependency files, not the tens of gigabytes Setup.bat fetches.

The manifest is Engine/Build/Commit.gitdeps.xml, as Epic's GitDependencies reads it: every file
names a blob, every blob sits at an offset in a pack, and a pack is a gzip file at
<BaseUrl>/<RemotePath>/<pack hash>.
"""

import argparse
import gzip
import hashlib
import sys
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path


def plan(manifest: Path, prefixes: list[str]) -> tuple[str, dict, dict, list]:
    """(base url, packs by hash, blobs by hash, the files wanted)."""
    root = ET.parse(manifest).getroot()
    base = root.get("BaseUrl")
    files = [f for f in root.find("Files") if any(f.get("Name").startswith(p) for p in prefixes)]
    blobs = {b.get("Hash"): b for b in root.find("Blobs")}
    packs = {p.get("Hash"): p for p in root.find("Packs")}
    return base, packs, blobs, files


def fetch(engine: Path, prefixes: list[str]) -> int:
    manifest = engine / "Engine" / "Build" / "Commit.gitdeps.xml"
    if not manifest.is_file():
        sys.exit(f"fetch_gitdeps: no {manifest}")
    base, packs, blobs, files = plan(manifest, prefixes)
    if not files:
        sys.exit(f"fetch_gitdeps: no file in {manifest} starts with {', '.join(prefixes)}")
    by_pack: dict[str, list] = {}
    for f in files:
        blob = blobs[f.get("Hash")]
        by_pack.setdefault(blob.get("PackHash"), []).append((f, blob))
    for pack_hash, wanted in by_pack.items():
        pack = packs[pack_hash]
        url = f"{base}/{pack.get('RemotePath')}/{pack_hash}"
        with urllib.request.urlopen(url, timeout=300) as response:
            data = gzip.decompress(response.read())
        if hashlib.sha1(data).hexdigest() != pack_hash:
            sys.exit(f"fetch_gitdeps: {url} does not have the content its hash names")
        for f, blob in wanted:
            offset, size = int(blob.get("PackOffset")), int(blob.get("Size"))
            content = data[offset:offset + size]
            if hashlib.sha1(content).hexdigest() != f.get("Hash"):
                sys.exit(f"fetch_gitdeps: {f.get('Name')} in {url} does not match its hash")
            out = engine / f.get("Name")
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_bytes(content)
            if f.get("IsExecutable") == "true":
                out.chmod(0o755)
    print(f"fetch_gitdeps: {len(files)} files from {len(by_pack)} packs")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--engine", type=Path, required=True, help="the folder that holds Engine/")
    parser.add_argument("prefixes", nargs="+", help="path prefixes of the files to fetch")
    args = parser.parse_args()
    return fetch(args.engine, args.prefixes)


if __name__ == "__main__":
    sys.exit(main())
