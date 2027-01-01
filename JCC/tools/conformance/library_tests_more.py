"""More libraries' own tests for library_tests.py, which this runs with them added. Same arguments.

A library of many programs is split into shards ("asio-1of3"), so that each fits a CI job's time.
"""

import hashlib
import os
import re
import subprocess
import sys
import urllib.request
import zipfile

import library_tests as base

# {name: (url, commit)}
REPOSITORIES = {
    "asio": ("https://github.com/chriskohlhoff/asio.git", "12e0ce9e0500bf0f247dbd1ae894272656456079"),  # asio-1-30-2
    "cereal": ("https://github.com/USCiLab/cereal.git", "ebef1e929807629befafbb2918ea1a08c7194554"),  # v1.3.2
    "immer": ("https://github.com/arximboldi/immer.git", "5875f7739a6c642ad58cbedadb509c86d421217e"),  # v0.8.1
    "range-v3": ("https://github.com/ericniebler/range-v3.git", "a81477931a8aa2ad025c6bda0609f38e09e4d7ec"),  # 0.12.0
    "sol2": ("https://github.com/ThePhD/sol2.git", "9190880c593dfb018ccf5cc9729ab87739709862"),  # v3.5.0
    "spdlog": ("https://github.com/gabime/spdlog.git", "8e5613379f5140fefb0b60412fbf1f5406e7c7f8"),  # v1.15.0
    "taskflow": ("https://github.com/taskflow/taskflow.git", "d8c49c64b4ee5015a3f1c0a42748fa7a2bf5529e"),  # v3.8.0
    # Not run themselves: what others are built with.
    "catch2": ("https://github.com/catchorg/Catch2.git", "fa43b77429ba76c462b1898d6cd2f2d7a9416b14"),  # v3.7.1
    "lua": ("https://github.com/lua/lua.git", "1ab3208a1fceb12fca8f24ba57d6e13c5bff15e3"),  # v5.4.7
}

BOOST = "1.86.0"  # only its headers, which immer's tests include
BOOST_SHA256 = "cd20a5694e753683e1dc2ee10e2d1bb11704e65893ebcc6ced234ba68e5d8646"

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
        written(root, os.path.join("catch2", name), "#include <catch_amalgamated.hpp>\n")
    extras = os.path.join(os.path.dirname(root), "catch2", "extras")
    return os.path.join(extras, "catch_amalgamated.cpp"), [shim, extras]


def written(root, name, text):
    """The path of a file of ours beside `root`, with `text` in it."""
    path = os.path.join(os.path.dirname(root), "catch-shim", name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write(text)
    return path


def boost(cache):
    """The folder that holds Boost's headers, downloaded once."""
    name = "boost_" + BOOST.replace(".", "_")
    folder = os.path.join(cache, name)
    if not os.path.isdir(folder):
        archive = folder + ".zip"
        urllib.request.urlretrieve(f"https://archives.boost.io/release/{BOOST}/source/{name}.zip", archive)
        with open(archive, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        if digest != BOOST_SHA256:
            raise RuntimeError(f"boost {BOOST}: the archive is {digest}, not {BOOST_SHA256}")
        with zipfile.ZipFile(archive) as z:
            z.extractall(cache, [m for m in z.namelist() if m.startswith(name + "/boost/")])
        os.remove(archive)
    return folder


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
        # (The event log sink needs a library that no source names.)
        libraries = written(root, "libraries.cpp", '#pragma comment(lib, "advapi32.lib")\n')
        return [("tests", sources + [main, libraries], [join("include"), join("tests")] + includes, ["/std:c++17"], ["--order", "decl", "--rng-seed", "1"])]
    if library == "immer":
        main, includes = catch2(root)
        sources = []
        for folder, _, files in os.walk(join("test")):
            if "oss-fuzz" not in folder:
                sources += [os.path.join(folder, f) for f in files if f.endswith(".cpp")]
        headers = boost(os.path.dirname(root))
        result = []
        for s in sorted(sources):
            with open(s, encoding="utf-8", errors="replace") as f:
                own_main = ["/DCATCH_AMALGAMATED_CUSTOM_MAIN"] if re.search(r"^int\s+main\b", f.read(), re.M) else []
            result.append((stem(os.path.relpath(s, join("test"))), [s, main], [root] + includes + [headers],
                           ["/std:c++17", "/FInumeric"] + own_main,  # (some call std::accumulate and include no <numeric>)
                            ["--order", "decl", "--rng-seed", "1"]))
        return result
    if library == "sol2":
        main, includes = catch2(root)
        lua = os.path.join(os.path.dirname(root), "lua")
        # (Lua's own repository leaves out the header for C++.)
        written(root, "lua.hpp", 'extern "C" {\n#include <lua.h>\n#include <lualib.h>\n#include <lauxlib.h>\n}\n')
        sources = [os.path.join(lua, f) for f in sorted(os.listdir(lua)) if f.endswith(".c") and f not in ("lua.c", "onelua.c", "ltests.c")]
        tests = os.path.join("tests", "run_time", "source")
        flags = ["/std:c++17", "/DSOL_ALL_SAFETIES_ON=1", "/DSOL_PRINT_ERRORS=1", "/DSOL_TESTS_SIZEOF_VOID_P=8"]
        return [("run_time", sources + sources_in(root, tests) + [main], [join("include"), join(tests), lua] + includes, flags,
                 ["--order", "decl", "--rng-seed", "1"])]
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
    subprocess.run(["git", "-C", root, "fetch", "-q", "--depth", "1", "origin", revision], check=True)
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
    # (When spdlog logged, and what a command its tests start says, which comes at no fixed place.)
    output = re.sub(r"\d{4}-\d\d-\d\d \d\d:\d\d:\d\d(\.\d+)?", "<time>", output)
    output = output.replace("The system cannot find the file specified.\r\n", "").replace("The system cannot find the file specified.\n", "")
    # (cereal's tests serialize random data, so how many assertions they make differs from one run to the next.)
    return re.sub(r"(\[doctest\] assertions:).*", r"\1 (a number)", their_comparable(output))


if __name__ == "__main__":
    base.LIBRARIES.update({key: None for key in MINE})
    base.programs, base.fetch, base.comparable = programs, fetch, comparable
    sys.exit(base.main())
