#!/usr/bin/env python3
r"""Compare our lexer with clang's, token for token, on real source files.

For every file, clang's raw lexer is run (`clang -cc1 -dump-raw-tokens`) and its tokens are
compared with the ones `ucc-lex` writes: kind, position, length, whether the token starts a
line, and whether it holds a backslash-newline. Any difference is a bug on our side or a
difference we have decided to live with; docs/frontend.md lists the latter.

    python tools/lex/compare_with_clang.py --ucc-lex build/tests/lex/Release/ucc-lex.exe ^
        --quick-cache bench-results/quick-cache/ucc

    python tools/lex/compare_with_clang.py --ucc-lex ... file1.cpp file2.h
    python tools/lex/compare_with_clang.py --ucc-lex ... --tree engine/Engine/Source/Runtime

--quick-cache takes the files from the quick benchmark's captured compiles: the sources, and
every header their .d files name. That is every file those compiles read.

clang's dump keeps white space and comments as tokens, which ours does not; they are dropped
before comparing, and a start-of-line flag on one of them moves to the token after it. In that
mode clang does not compute the leading-space flag, so that flag is not compared here (unit
tests and, later, the preprocessor comparison cover it).
"""
import argparse
import concurrent.futures
import json
import os
import re
import subprocess
import sys
import tempfile

CLANG_ARGS = ["-cc1", "-x", "c++", "-std=c++20", "-fms-extensions", "-fms-compatibility",
              "-fms-compatibility-version=19.50", "-triple", "x86_64-pc-windows-msvc", "-dump-raw-tokens"]
WHITESPACE = b" \t\r\n\f\v"
START_OF_LINE, LEADING_SPACE, NEEDS_CLEANING = 1, 2, 4


def parse_dep_file(path):
    """Paths named by a make-style dependency file, without the target."""
    text = open(path, encoding="utf-8", errors="replace").read()
    text = text.replace("\\\r\n", " ").replace("\\\n", " ")
    colon = text.find(": ")
    items, current, i = [], "", colon + 2 if colon >= 0 else 0
    while i < len(text):
        ch = text[i]
        if ch == "\\" and i + 1 < len(text) and text[i + 1] in " #":
            current += text[i + 1]
            i += 2
            continue
        if ch.isspace():
            if current:
                items.append(current)
            current = ""
        else:
            current += ch
        i += 1
    if current:
        items.append(current)
    return items


def files_from_quick_cache(cache):
    capture = json.load(open(os.path.join(cache, "capture.json"), encoding="utf-8"))
    files = {}
    for action in capture["sample"]:
        for output in action["outputs"]:
            if output.endswith(".d") and os.path.exists(output):
                for dep in parse_dep_file(output):
                    full = os.path.normpath(os.path.join(action["cwd"], dep))
                    files[os.path.normcase(full)] = full
    if not files:
        sys.exit(f"no .d files under {cache}; run 'bench.bat quick' for that toolchain first")
    return [f for f in files.values() if os.path.isfile(f) and not f.lower().endswith((".pch", ".rsp"))]


def line_starts(data):
    starts = [0]
    i, n = 0, len(data)
    while True:
        a = data.find(b"\n", i)
        b = data.find(b"\r", i)
        if a < 0 and b < 0:
            return starts
        if b >= 0 and (a < 0 or b < a):
            i = b + 2 if data[b + 1:b + 2] == b"\n" else b + 1
        else:
            i = a + 1
        starts.append(i)


def clang_tokens(clang, path, data):
    """[(kind, offset, length, flags)] from clang, white space and comments dropped."""
    result = subprocess.run([clang, *CLANG_ARGS, path], stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
    dump = result.stderr
    if os.name == "nt":
        dump = dump.replace(b"\r\n", b"\n")  # undo the text-mode translation of stderr
    pattern = re.compile(rb"(\w+) '(.*?)'\t( \[StartOfLine\])?( \[LeadingSpace\])?( \[ExpandDisabled\])?"
                         rb"(?: \[UnClean='(.*?)'\])?\tLoc=<" + re.escape(os.fsencode(path)) + rb":(\d+):(\d+)>\n",
                         re.DOTALL)
    starts = line_starts(data)
    tokens, pos, carried = [], 0, 0
    while pos < len(dump):
        m = pattern.match(dump, pos)
        if not m:
            raise ValueError(f"cannot parse clang's dump at byte {pos}: {dump[pos:pos + 120]!r}")
        pos = m.end()
        kind, spelling, sol, _, _, unclean, line, col = m.groups()
        if kind == b"eof":
            continue
        if kind == b"comment" or (kind == b"unknown" and not spelling.strip(WHITESPACE)):
            # In this mode a comment or white space that begins a line takes the start-of-line
            # flag. Without them it belongs to the token that follows.
            carried |= START_OF_LINE if sol else 0
            continue
        offset = starts[int(line) - 1] + int(col) - 1
        raw = unclean if unclean is not None else spelling
        flags = (START_OF_LINE if sol else 0) | (NEEDS_CLEANING if unclean is not None else 0) | carried
        carried = 0
        tokens.append((kind.decode(), offset, len(raw), flags))
    return tokens


def our_tokens(dump_path):
    """{path: [(kind, offset, length, flags)]} from ucc-lex's output, eof dropped."""
    result, current = {}, None
    with open(dump_path, "rb") as f:
        for line in f:
            if line.startswith(b"F "):
                _, _, path = line.rstrip(b"\r\n").split(b" ", 2)
                current = result.setdefault(os.fsdecode(path), [])
                continue
            kind, offset, length, flags = line.split()
            if kind != b"eof":
                current.append((kind.decode(), int(offset), int(length), int(flags) & (START_OF_LINE | NEEDS_CLEANING)))
    return result


def first_difference(path, data, ours, theirs):
    for i, (a, b) in enumerate(zip(ours, theirs)):
        if a != b:
            break
    else:
        i = min(len(ours), len(theirs))
    def show(tokens):
        if i >= len(tokens):
            return "(no more tokens)"
        kind, offset, length, flags = tokens[i]
        line = data.count(b"\n", 0, offset) + 1
        return f"{kind} at byte {offset} (line {line}), length {length}, flags {flags}: {data[offset:offset + min(length, 60)]!r}"
    return f"{path}\n    token {i}: ours   {show(ours)}\n    token {i}: clang  {show(theirs)}"


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("files", nargs="*")
    parser.add_argument("--ucc-lex", "--lex-dump", required=True, help="the ucc-lex test tool")
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang.exe")
    parser.add_argument("--quick-cache", help="take the files from this quick-benchmark cache folder")
    parser.add_argument("--tree", action="append", default=[],
                        help="take every .h, .hpp, .inl, .c and .cpp file under this folder (repeatable)")
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    parser.add_argument("--show", type=int, default=20, help="how many differing files to print")
    parser.add_argument("--bench", type=int, default=0, help="also time our lexer over the files, this many passes")
    args = parser.parse_args()

    args.ucc_lex = os.path.abspath(args.ucc_lex)
    files = [os.path.abspath(f) for f in args.files]
    if args.quick_cache:
        files += files_from_quick_cache(args.quick_cache)
    for tree in args.tree:
        for folder, _, names in os.walk(os.path.abspath(tree)):
            files += [os.path.join(folder, n) for n in names if n.lower().endswith((".h", ".hpp", ".inl", ".c", ".cpp"))]
    if not files:
        parser.error("no files: name some, or pass --quick-cache or --tree")
    files = sorted(set(files))

    with tempfile.TemporaryDirectory(prefix="ucc-lex-") as tmp:
        list_path = os.path.join(tmp, "files.txt")
        with open(list_path, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(files) + "\n")
        dump_path = os.path.join(tmp, "ours.txt")
        subprocess.run([args.ucc_lex, list_path, dump_path], check=True)
        ours = our_tokens(dump_path)
        if args.bench:
            print(subprocess.run([args.ucc_lex, list_path, "--bench", str(args.bench)], check=True,
                                 capture_output=True, text=True).stdout.strip())

    def compare(path):
        data = open(path, "rb").read()
        try:
            theirs = clang_tokens(args.clang, path, data)
        except ValueError as error:
            return path, 0, f"{path}\n    {error}"
        mine = ours.get(path, [])
        return path, len(theirs), None if mine == theirs else first_difference(path, data, mine, theirs)

    different, token_count = [], 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for path, count, difference in pool.map(compare, files):
            token_count += count
            if difference:
                different.append(difference)

    for difference in different[:args.show]:
        print(difference)
    if len(different) > args.show:
        print(f"... and {len(different) - args.show} more files")
    print(f"{len(files)} files, {token_count} tokens compared, {len(different)} files differ")
    return 1 if different else 0


if __name__ == "__main__":
    sys.exit(main())
