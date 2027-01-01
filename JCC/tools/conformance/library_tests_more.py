"""More libraries' own tests for library_tests.py, which this runs with them added. Same arguments.

A library of many programs is split into shards ("asio-1of3"), so that each fits a CI job's time.
"""

import os
import re
import subprocess
import sys

import library_tests as base

# {name: (url, tag or commit)}
REPOSITORIES = {
    "asio": ("https://github.com/chriskohlhoff/asio.git", "12e0ce9e0500bf0f247dbd1ae894272656456079"),  # asio-1-30-2
    "cereal": ("https://github.com/USCiLab/cereal.git", "ebef1e929807629befafbb2918ea1a08c7194554"),  # v1.3.2
    "immer": ("https://github.com/arximboldi/immer.git", "v0.8.1"),
    "range-v3": ("https://github.com/ericniebler/range-v3.git", "a81477931a8aa2ad025c6bda0609f38e09e4d7ec"),  # 0.12.0
    "sol2": ("https://github.com/ThePhD/sol2.git", "v3.5.0"),
    "spdlog": ("https://github.com/gabime/spdlog.git", "v1.15.0"),
    "taskflow": ("https://github.com/taskflow/taskflow.git", "d8c49c64b4ee5015a3f1c0a42748fa7a2bf5529e"),  # v3.8.0
    # Not run themselves: what others are built with.
    "catch2": ("https://github.com/catchorg/Catch2.git", "v3.7.1"),
    "lua": ("https://github.com/lua/lua.git", "v5.4.7"),
}

# What a library's tests are built with, fetched beside it.
NEEDS = {"immer": ["catch2"], "sol2": ["catch2", "lua"], "spdlog": ["catch2"]}

SHARDS = {"asio": 3, "cereal": 1, "immer": 3, "range-v3": 4, "sol2": 1, "spdlog": 1, "taskflow": 2}

# The headers of Catch2 that tests name, each of which the amalgamated one stands for.
CATCH_HEADERS = ["catch.hpp", "catch_all.hpp", "catch_approx.hpp", "catch_session.hpp", "catch_template_test_macros.hpp",
                 "catch_test_macros.hpp", "generators/catch_generators.hpp", "generators/catch_generators_range.hpp",
                 "matchers/catch_matchers.hpp", "matchers/catch_matchers_exception.hpp", "matchers/catch_matchers_string.hpp"]

MINE = {library if count == 1 else f"{library}-{i + 1}of{count}": (library, i, count)
        for library, count in SHARDS.items() for i in range(count)}


def sources_in(root, folder, except_for=()):
    return [os.path.join(root, folder, f) for f in sorted(os.listdir(os.path.join(root, folder)))
            if f.endswith(".cpp") and f not in except_for]


def catch2(root):
    """(source, include folders) of Catch2, fetched beside `root`, with a folder of the headers' usual names."""
    shim = os.path.join(os.path.dirname(root), "catch-shim")
    for name in CATCH_HEADERS:
        path = os.path.join(shim, "catch2", name)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as f:
            f.write("#include <catch_amalgamated.hpp>\n")
    extras = os.path.join(os.path.dirname(root), "catch2", "extras")
    return os.path.join(extras, "catch_amalgamated.cpp"), [shim, extras]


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
        return [(stem(os.path.relpath(s, join(tests))), [s], includes, flags, []) for s in sources]
    if library == "cereal":
        sources = sources_in(root, "unittests", ("portability_test.cpp",))
        flags = ["/std:c++17"]
        return [(stem(os.path.basename(s)), [s], [join("include"), join("unittests")], flags, ["--no-version"])
                for s in sources]
    if library == "range-v3":
        sources = []
        for folder, _, files in os.walk(join("test")):
            sources += [os.path.join(folder, f) for f in files if f.endswith(".cpp")]
        includes = [join("include"), join("test")]
        flags = ["/std:c++20", "/permissive-"]
        return [(stem(os.path.relpath(s, join("test"))), [s], includes, flags, []) for s in sorted(sources)]
    if library == "spdlog":
        main, includes = catch2(root)
        # (Every test in one program, as their CMakeLists.txt links them; the one for systemd is for Linux.)
        sources = sources_in(root, "tests", ("test_systemd.cpp",))
        return [("tests", sources + [main], [join("include"), join("tests")] + includes, ["/std:c++17"], ["--order", "decl", "--rng-seed", "1"])]
    if library == "immer":
        main, includes = catch2(root)
        sources = []
        for folder, _, files in os.walk(join("test")):
            if "oss-fuzz" not in folder:
                sources += [os.path.join(folder, f) for f in files if f.endswith(".cpp")]
        return [(stem(os.path.relpath(s, join("test"))), [s, main], [root] + includes, ["/std:c++17"], ["--order", "decl", "--rng-seed", "1"])
                for s in sorted(sources)]
    if library == "sol2":
        main, includes = catch2(root)
        lua = os.path.join(os.path.dirname(root), "lua")
        sources = [os.path.join(lua, f) for f in sorted(os.listdir(lua)) if f.endswith(".c") and f not in ("lua.c", "onelua.c", "ltests.c")]
        for folder, _, files in os.walk(join("tests", "runtime_tests")):
            sources += [os.path.join(folder, f) for f in sorted(files) if f.endswith(".cpp")]
        own = [join("include"), join("tests", "runtime_tests", "include"), join("tests", "common", "include"), lua]
        return [("runtime_tests", sources + [main], own + includes, ["/std:c++17"], ["--order", "decl", "--rng-seed", "1"])]
    if library == "taskflow":
        sources = sources_in(root, "unittests")
        includes = [root, join("3rd-party"), join("3rd-party", "doctest")]
        flags = ["/std:c++20"]
        return [(stem(os.path.basename(s)), [s], includes, flags, ["--no-version"]) for s in sources]
    raise ValueError(library)


their_programs, their_fetch, their_comparable = base.programs, base.fetch, base.comparable


def programs(key, root):
    if key not in MINE:
        return their_programs(key, root)
    library, shard, count = MINE[key]
    return every_program(library, root)[shard::count]


def checkout(library, cache):
    url, revision = REPOSITORIES[library]
    root = os.path.join(cache, library)
    if not os.path.isdir(os.path.join(root, ".git")):
        os.makedirs(root, exist_ok=True)
        for command in (["init", "-q"], ["remote", "add", "origin", url]):
            subprocess.run(["git", "-C", root, *command], check=True)
    wanted = ["tag", revision] if revision.startswith("v") else [revision]
    subprocess.run(["git", "-C", root, "fetch", "-q", "--depth", "1", "origin", *wanted], check=True)
    subprocess.run(["git", "-C", root, "checkout", "-q", "--force", revision], check=True)
    print(f"{library} {revision}: " + subprocess.run(["git", "-C", root, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip())
    return root


def fetch(key, cache):
    if key not in MINE:
        return their_fetch(key, cache)
    library = MINE[key][0]
    for needed in NEEDS.get(library, []):
        checkout(needed, cache)
    return checkout(library, cache)


def comparable(output):
    # (cereal's tests serialize random data, so how many assertions they make differs from one run to the next.)
    return re.sub(r"(\[doctest\] assertions:).*", r"\1 (a number)", their_comparable(output))


if __name__ == "__main__":
    base.LIBRARIES.update({key: None for key in MINE})
    base.programs, base.fetch, base.comparable = programs, fetch, comparable
    sys.exit(base.main())
