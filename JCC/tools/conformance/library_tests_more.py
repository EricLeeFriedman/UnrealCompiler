"""More libraries' own tests for library_tests.py, which this runs with them added. Same arguments.

A library of many programs is split into shards ("asio-1of3"), so that each fits a CI job's time.
"""

import os
import subprocess
import sys

import library_tests as base

# {name: (url, tag)}
REPOSITORIES = {
    "asio": ("https://github.com/chriskohlhoff/asio.git", "asio-1-30-2"),
    "cereal": ("https://github.com/USCiLab/cereal.git", "v1.3.2"),
    "range-v3": ("https://github.com/ericniebler/range-v3.git", "0.12.0"),
    "taskflow": ("https://github.com/taskflow/taskflow.git", "v3.8.0"),
}

SHARDS = {"asio": 3, "cereal": 1, "range-v3": 4, "taskflow": 2}

MINE = {library if count == 1 else f"{library}-{i + 1}of{count}": (library, i, count)
        for library, count in SHARDS.items() for i in range(count)}


def sources_in(root, folder, except_for=()):
    return [os.path.join(folder, f) for f in sorted(os.listdir(os.path.join(root, folder)))
            if f.endswith(".cpp") and f not in except_for]


def every_program(library, root):
    join = lambda *parts: os.path.join(root, *parts)
    stem = lambda source: os.path.splitext(source)[0].replace("\\", "-").replace("/", "-")
    if library == "asio":
        tests = os.path.join("asio", "src", "tests", "unit")
        sources = sources_in(root, tests)
        for sub in ("generic", "ip", "ts"):
            sources += sources_in(root, os.path.join(tests, sub))
        includes = [join("asio", "include"), join("asio", "src", "tests")]
        flags = ["/std:c++20", "/D_WIN32_WINNT=0x0A00", "/DASIO_STANDALONE"]
        return [(stem(os.path.relpath(s, tests)), [s], includes, flags, []) for s in sources]
    if library == "cereal":
        sources = sources_in(root, "unittests", ("portability_test.cpp",))
        flags = ["/std:c++17"]
        return [(stem(os.path.basename(s)), [s], [join("include"), join("unittests")], flags, ["--no-version"])
                for s in sources]
    if library == "range-v3":
        sources = []
        for folder, _, files in os.walk(join("test")):
            sources += [os.path.relpath(os.path.join(folder, f), root) for f in files if f.endswith(".cpp")]
        includes = [join("include"), join("test")]
        flags = ["/std:c++20", "/permissive-"]
        return [(stem(os.path.relpath(s, "test")), [s], includes, flags, []) for s in sorted(sources)]
    if library == "taskflow":
        sources = sources_in(root, "unittests")
        includes = [root, join("3rd-party"), join("3rd-party", "doctest")]
        flags = ["/std:c++20"]
        return [(stem(os.path.basename(s)), [s], includes, flags, ["--no-version"]) for s in sources]
    raise ValueError(library)


their_programs, their_fetch = base.programs, base.fetch


def programs(key, root):
    if key not in MINE:
        return their_programs(key, root)
    library, shard, count = MINE[key]
    return every_program(library, root)[shard::count]


def fetch(key, cache):
    if key not in MINE:
        return their_fetch(key, cache)
    library = MINE[key][0]
    url, tag = REPOSITORIES[library]
    root = os.path.join(cache, library)
    if not os.path.isdir(os.path.join(root, ".git")):
        os.makedirs(root, exist_ok=True)
        for command in (["init", "-q"], ["remote", "add", "origin", url]):
            subprocess.run(["git", "-C", root, *command], check=True)
        subprocess.run(["git", "-C", root, "fetch", "-q", "--depth", "1", "origin", "tag", tag], check=True)
        subprocess.run(["git", "-C", root, "checkout", "-q", "--force", tag], check=True)
    print(f"{library} {tag}: " + subprocess.run(["git", "-C", root, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip())
    return root


if __name__ == "__main__":
    base.LIBRARIES.update({key: None for key in MINE})
    base.programs, base.fetch = programs, fetch
    sys.exit(base.main())
