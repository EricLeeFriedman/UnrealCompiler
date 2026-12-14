#!/usr/bin/env python3
"""Tests fetch_gitdeps.py on a made-up manifest whose packs are local files (file:// URLs)."""

import gzip
import hashlib
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent


def sha1(data: bytes) -> str:
    return hashlib.sha1(data).hexdigest()


class FetchGitDeps(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix="ucc gitdeps ")
        self.root = Path(self.tmp.name)
        self.engine = self.root / "engine"
        (self.engine / "Engine" / "Build").mkdir(parents=True)
        files = {"Engine/Source/Programs/Shared/UnrealEngine.csproj.props": b"<Project />",
                 "Engine/Source/Programs/Shared/Directory.Build.props": b"<Project>shared</Project>",
                 "Engine/Binaries/Win64/Big.dll": b"not wanted"}
        pack = b"".join(files.values())
        pack_hash = sha1(pack)
        (self.root / "cdn" / "Remote").mkdir(parents=True)
        (self.root / "cdn" / "Remote" / pack_hash).write_bytes(gzip.compress(pack))
        offset, blobs, entries = 0, [], []
        for name, data in files.items():
            entries.append(f'<File Name="{name}" Hash="{sha1(data)}" />')
            blobs.append(f'<Blob Hash="{sha1(data)}" Size="{len(data)}" PackHash="{pack_hash}" PackOffset="{offset}" />')
            offset += len(data)
        base = (self.root / "cdn").as_uri()
        (self.engine / "Engine" / "Build" / "Commit.gitdeps.xml").write_text(
            f'<?xml version="1.0"?>\n<DependencyManifest BaseUrl="{base}"><Files>{"".join(entries)}</Files>'
            f'<Blobs>{"".join(blobs)}</Blobs><Packs><Pack Hash="{pack_hash}" Size="{len(pack)}" '
            f'CompressedSize="1" RemotePath="Remote" /></Packs></DependencyManifest>', encoding="utf-8")

    def tearDown(self):
        self.tmp.cleanup()

    def run_fetch(self, *prefixes):
        return subprocess.run([sys.executable, str(HERE / "fetch_gitdeps.py"), "--engine", str(self.engine), *prefixes],
                              capture_output=True, text=True, timeout=60)

    def test_fetches_only_the_prefixes(self):
        r = self.run_fetch("Engine/Source/Programs/Shared/")
        self.assertEqual(r.returncode, 0, r.stderr)
        shared = self.engine / "Engine" / "Source" / "Programs" / "Shared"
        self.assertEqual((shared / "UnrealEngine.csproj.props").read_bytes(), b"<Project />")
        self.assertEqual((shared / "Directory.Build.props").read_bytes(), b"<Project>shared</Project>")
        self.assertFalse((self.engine / "Engine" / "Binaries").exists())

    def test_no_match_is_an_error(self):
        r = self.run_fetch("Engine/Nothing/")
        self.assertNotEqual(r.returncode, 0)
        self.assertIn("no file", r.stderr)


if __name__ == "__main__":
    unittest.main()
