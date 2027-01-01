"""Builds some libraries' own tests with jcc.exe and with clang-cl, runs both, and compares what they print.

    python tools/conformance/library_tests.py --jcc build\\bin\\jcc-shim.exe --clang-cl <clang-cl.exe> [--only doctest] [--level /O2]

Windows only, in a shell with the MSVC environment. The libraries are fetched from GitHub at the commits below, which is third-party
code that is compiled and run: use a machine that holds nothing worth stealing (the CI job has a read-only token and no secrets).
Exit 1 when a program of ours does not build, or runs differently from clang-cl's.
"""

import argparse
import os
import re
import subprocess
import sys

LIBRARIES = {
    "catch2": ("https://github.com/catchorg/Catch2.git", "2b60af89e23d28eefc081bc930831ee9d45ea58b"),
    "doctest": ("https://github.com/doctest/doctest.git", "d44d4f6e66232d716af82f00a063759e9d0e50d6"),
    "entt": ("https://github.com/skypjack/entt.git", "ace774301958a876175cf65e6987f8c9a922788a"),
    "fmt": ("https://github.com/fmtlib/fmt.git", "efef5fd6748410bb0accd5b9816e6a689d95af0b"),
    "glm": ("https://github.com/g-truc/glm.git", "0af55ccecd98d4e5a8d1fad7de25ba429d60e863"),
    "json": ("https://github.com/nlohmann/json.git", "55f93686c01528224f448c19128836e7df245f72"),
    "magic_enum": ("https://github.com/Neargye/magic_enum.git", "2f0985aa0d8815847b5c934540df22f76ac179b7"),
}

# What a library's tests are built with, fetched beside it.
NEEDS = {"entt": ("googletest", "https://github.com/google/googletest.git", "52eb8108c5bdec04579160ae17225d66034bd723")}

FLAGS = ["/nologo", "/EHsc", "/MD", "/bigobj", "/utf-8", "/w", "/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]


def programs(library, root):
    """[(name, sources, include folders, flags, arguments)] of `library`, checked out in `root`."""
    join = lambda *parts: os.path.join(root, *parts)
    if library == "catch2":
        # (The header CMake would configure, with nothing chosen.)
        with open(join("src", "catch2", "catch_user_config.hpp.in"), encoding="utf-8") as f:
            text = f.read().replace("@CATCH_CONFIG_DEFAULT_REPORTER@", "console").replace("@CATCH_CONFIG_CONSOLE_WIDTH@", "80")
        os.makedirs(join("generated", "catch2"), exist_ok=True)
        with open(join("generated", "catch2", "catch_user_config.hpp"), "w", encoding="utf-8") as f:
            f.write(re.sub(r"#cmakedefine (\w+).*", r"/* #undef \1 */", text))
        sources = [os.path.join(folder, f) for top in (join("src", "catch2"), join("tests", "SelfTest")) for folder, _, files in os.walk(top)
                   for f in files if f.endswith(".cpp") and f != "Misc.tests.cpp"]  # (clang-cl 20.1.8 rejects its last test)
        includes = [join("src"), join("generated"), join("tests", "SelfTest")]
        return [("SelfTest", sorted(sources), includes, ["/std:c++17"], ["-r", "compact", "--order", "decl", "--rng-seed", "1"])]
    if library == "doctest":
        folder = join("examples", "all_features")
        # (assert_returns_disabled_evaluate.cpp is a program of its own: it implements doctest too.)
        sources = [os.path.join(folder, f) for f in sorted(os.listdir(folder)) if f.endswith(".cpp") and f != "assert_returns_disabled_evaluate.cpp"]
        flags = ["/std:c++20", "/DDOCTEST_CONFIG_COLORS_NONE", "/DDOCTEST_CONFIG_NO_POSIX_SIGNALS", "/DDOCTEST_CONFIG_NO_WINDOWS_SEH"]
        # (What threads print has no order.)
        return [("all_features", sources, [root, join("doctest", "parts")], flags, ["--no-version", "--no-skipped-summary", "-sfe=*concurrency.cpp"])]
    if library == "entt":
        gtest = os.path.join(os.path.dirname(root), "googletest")
        main = [os.path.join(gtest, *part) for part in (("googletest", "src", "gtest-all.cc"), ("googlemock", "src", "gmock-all.cc"), ("googletest", "src", "gtest_main.cc"))]
        includes = [join("src"), join("test")] + [os.path.join(gtest, *part) for part in (("googletest", "include"), ("googletest",), ("googlemock", "include"), ("googlemock",))]
        # (Not registry, group and meta_type: functions of theirs are not generated yet.)
        names = ["entity/view", "entity/storage", "entity/snapshot", "entity/organizer", "entity/sparse_set", "meta/meta_any", "meta/meta_container",
                 "core/any", "core/hashed_string", "core/type_info", "core/tuple", "signal/dispatcher", "signal/sigh", "signal/delegate", "signal/emitter",
                 "container/dense_map", "container/dense_set", "process/process", "resource/resource_cache", "locator/locator", "graph/flow"]
        return [(name.replace("/", "-"), [join("test", "entt", *(name + ".cpp").split("/")), *main], includes, ["/std:c++20"], []) for name in names]
    if library == "fmt":
        main = [join("test", f) for f in ("test-main.cc", "gtest-extra.cc", "util.cc")]
        main += [join("test", "gtest", "gmock-gtest-all.cc"), join("src", "os.cc")]
        includes = [join("include"), join("test"), join("test", "gtest")]
        flags = ["/std:c++20", "/DGTEST_HAS_PTHREAD=0", "/D_SILENCE_TR1_NAMESPACE_DEPRECATION_WARNING=1"]
        names = ["args", "core", "assert", "chrono", "color", "enum", "struct", "gtest-extra", "format", "ostream", "compile", "printf",
                 "ranges", "no-builtin-types", "scan", "std", "unicode", "xchar", "enforce-checks", "format-impl"]
        more = {"ranges": ["ranges-odr-test.cc"], "format-impl": ["header-only-test.cc"]}
        result = []
        for name in names:
            sources = [join("test", f) for f in [name + "-test.cc", *more.get(name, [])]] + main
            own = flags + ["/DFMT_HEADER_ONLY"] if name in ("format-impl", "no-builtin-types", "scan", "unicode") else flags
            if name not in ("format-impl", "no-builtin-types", "scan", "unicode"):
                sources.append(join("src", "format.cc"))
            if name == "enforce-checks":  # (it has its own main)
                sources = [f for f in sources if not f.endswith("test-main.cc")]
                own = own + ["/DFMT_ENFORCE_COMPILE_STRING"]
            result.append((name, sources, includes, own, []))
        return result
    if library == "glm":
        result = []
        for folder in ("core", "gtc", "ext"):
            with open(join("test", folder, "CMakeLists.txt"), encoding="utf-8") as f:
                names = re.findall(r"^glmCreateTestGTC\((\w+)\)", f.read(), re.MULTILINE)
            result += [(name, [join("test", folder, name + ".cpp")], [root], ["/std:c++17", "/D_CRT_SECURE_NO_WARNINGS"], []) for name in names]
        return result
    if library == "json":
        includes = [join("single_include"), join("tests", "thirdparty", "doctest"), join("tests", "src")]
        flags = ["/std:c++20", "/DDOCTEST_CONFIG_SUPER_FAST_ASSERTS", "/DJSON_TEST_KEEP_MACROS"]
        # (The tests that need no downloaded test data, less the slowest.)
        names = ["algorithms", "allocator", "alt-string", "byte_container_with_subtype", "capacity", "class_const_iterator", "class_iterator", "class_lexer",
                 "concepts", "constructor1", "constructor2", "convenience", "conversions", "custom-base-class", "element_access1", "element_access2",
                 "hash", "items", "iterators1", "merge_patch", "meta", "modifiers", "noexcept", "ordered_json", "ordered_map", "pointer_access",
                 "reference_access", "serialization", "to_chars", "type_traits", "udt", "udt_macro", "user_defined_input", "wstring"]
        main = join("tests", "src", "unit.cpp")
        return [(name, [join("tests", "src", "unit-" + name + ".cpp"), main], includes, flags, ["--no-version", "--no-colors"]) for name in names]
    if library == "magic_enum":
        includes = [join("include"), join("test"), join("test", "3rdparty")]
        flags = ["/std:c++20", "/DDOCTEST_CONFIG_USE_STD_HEADERS"]
        extra = {"test": ["test_global_names.cpp"], "test_operators": ["test_operators_other.cpp"]}
        names = ["test", "test_flags", "test_switch", "test_utility", "test_operators", "test_format", "test_aliases",
                 "test_containers", "test_wchar_t", "test_range", "test_reflection", "test_no_named_zero_in_flags",
                 "test_no_check_out_of_range", "test_no_check_multibit_flags"]
        # (What their CMakeLists.txt defines for these.)
        define = {"test_no_named_zero_in_flags": "NO_NAMED_ZERO_IN_FLAGS", "test_no_check_out_of_range": "NO_CHECK_OUT_OF_RANGE",
                  "test_no_check_multibit_flags": "NO_CHECK_MULTIBIT_FLAGS"}
        return [(name, [join("test", f) for f in [name + ".cpp", *extra.get(name, []), "test_main.cpp"]], includes,
                 flags + (["/DMAGIC_ENUM_" + define[name]] if name in define else []), ["--no-version", "--no-colors"]) for name in names]
    raise ValueError(library)


def fetch(library, cache, needed=None):
    url, commit = needed or LIBRARIES[library]
    root = os.path.join(cache, library)
    if not os.path.isdir(os.path.join(root, ".git")):
        os.makedirs(root, exist_ok=True)
        for command in (["init", "-q"], ["remote", "add", "origin", url]):
            subprocess.run(["git", "-C", root, *command], check=True)
    subprocess.run(["git", "-C", root, "fetch", "-q", "--depth", "1", "origin", commit], check=True)
    subprocess.run(["git", "-C", root, "checkout", "-q", "--force", commit], check=True)
    return root


def run(command, folder, timeout, env=None):
    """(exit status, output); status None when it ran out of time."""
    try:
        done = subprocess.run(command, cwd=folder, env={**os.environ, **(env or {})}, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
    except subprocess.TimeoutExpired:
        return None, "timed out"
    return done.returncode, done.stdout.decode("utf-8", errors="replace")


def build(compiler, folder, sources, includes, flags, clang_cl, env, objects, left_out):
    """"" or what went wrong. `objects`: {(source, flags): object file}, for the sources programs share. What our compiler says it
    could not generate goes into `left_out`."""
    linked = []
    for source in sources:
        key = (source, tuple(flags))
        if key not in objects:
            obj = os.path.join(folder, f"{len(objects)}.obj")
            command = [compiler, *FLAGS, *flags, *("/I" + i for i in includes), "/c", source, "/Fo" + obj]
            status, output = run(command, folder, 900, env)
            if status != 0:
                return f"{os.path.basename(source)}: {output[-3000:]}"
            left_out += [f"{os.path.basename(source)}: {line}" for line in output.splitlines() if "; not generated" in line]
            objects[key] = obj
        linked.append(objects[key])
    status, output = run([clang_cl, "/nologo", "/MD", *linked, "/Feprogram.exe"], folder, 600)
    return "" if status == 0 else "link: " + output[-3000:]


def comparable(output):
    """What a program printed, less what differs between two runs of one program."""
    output = re.sub(r"\(\d+ ms( total)?\)", "", output)
    output = re.sub(r"0x[0-9a-fA-F]{6,}|\b[0-9A-F]{16}\b", "<address>", output)
    output = re.sub(r"\b\d+ (microseconds|clocks)\b", r"<n> \1", output)  # (glm prints how long it took)
    return output.replace("\r\n", "\n")


def first_difference(expected, got):
    a, b = expected.split("\n"), got.split("\n")
    at = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
    return "\n".join([f"at line {at + 1}", "clang-cl:", *a[at:at + 5], "ours:", *b[at:at + 5]])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jcc", required=True)
    parser.add_argument("--clang-cl", required=True)
    parser.add_argument("--only", choices=sorted(LIBRARIES))
    parser.add_argument("--level", action="append", choices=["/Od", "/O2"])
    parser.add_argument("--cache", default="library-cache")
    args = parser.parse_args()
    jcc, clang_cl, cache = (os.path.abspath(p) for p in (args.jcc, args.clang_cl, args.cache))
    with open(os.path.join(os.path.dirname(jcc), "jcc.cfg"), "w") as f:
        f.write(f"real_compiler = {clang_cl}\nfrontend = 1\n")
    lines = ["| Library | Program | Level | Result |", "| --- | --- | --- | --- |"]
    details = []
    for library in [args.only] if args.only else sorted(LIBRARIES):
        root = fetch(library, cache)
        if library in NEEDS:
            fetch(NEEDS[library][0], cache, NEEDS[library][1:])
        for level in args.level or ["/Od", "/O2"]:
            out = os.path.join(cache, "out", library + level[1:])
            objects = {"ref": {}, "jcc": {}}
            for name, sources, includes, flags, arguments in programs(library, root):
                results = {}
                left_out = []
                log = os.path.join(out, name, "jcc", "frontend.log")
                env = {"JCC_REAL_COMPILER": clang_cl, "JCC_CLANG": os.path.join(os.path.dirname(clang_cl), "clang.exe"),
                       "JCC_FRONTEND_LOG": log, "JCC_CACHE_DIR": os.path.join(out, "cache"), "JCC_BACKEND": "llvm", "JCC_VERBOSE": "1"}
                for who, compiler in (("ref", clang_cl), ("jcc", jcc)):
                    folder = os.path.join(out, name, who)
                    os.makedirs(folder, exist_ok=True)
                    failed = build(compiler, folder, sources, includes, flags + [level], clang_cl, env if who == "jcc" else None, objects[who], left_out if who == "jcc" else [])
                    if failed:
                        results[who] = (failed, None)
                    else:
                        status, output = run([os.path.join(folder, "program.exe"), *arguments], root, 600)
                        results[who] = ("", (status, comparable(output)))
                said = open(log, encoding="utf-8", errors="replace").read().splitlines() if os.path.exists(log) else []
                fallbacks = [line for line in said if not line.startswith("ours")]
                if results["ref"][0]:
                    result = "not counted: clang-cl cannot build it"
                    details.append(f"{library} {name} {level}, clang-cl:\n{results['ref'][0]}")
                elif results["jcc"][0]:
                    result = "**ours does not build**"
                    details.append(f"{library} {name} {level}:\n{results['jcc'][0]}")
                elif results["jcc"][1] != results["ref"][1]:
                    expected, got = results["ref"][1], results["jcc"][1]
                    result = f"**runs differently** (exit {got[0]}, clang-cl's {expected[0]})"
                    details.append(f"{library} {name} {level}:\n{first_difference(expected[1], got[1])}")
                else:
                    result = f"same (exit {results['ref'][1][0]})"
                if fallbacks:
                    result += f", {len(fallbacks)} compiled by clang-cl"
                    details.append(f"{library} {name} {level}, compiled by clang-cl:\n" + "\n".join(fallbacks[:20]))
                if left_out:
                    details.append(f"{library} {name} {level}, not generated:\n" + "\n".join(left_out[:20]))
                lines.append(f"| {library} | {name} | {level} | {result} |")
                print(lines[-1], flush=True)
    for detail in details:
        print("\n" + detail)
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as f:
            f.write("\n".join(lines) + "\n")
    return 1 if any("**" in line for line in lines) else 0


if __name__ == "__main__":
    sys.exit(main())
