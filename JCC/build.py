#!/usr/bin/env python3
"""Builds JCC and runs its tests. The whole build, every time: no configure step, no
build files, nothing to go stale.

    python build.py [--compiler C] [--config debug|release|relwithdebinfo] [--out DIR] [options]
    python build.py test [--out DIR] [NAME_REGEX ...]        run the tests of a build
    python build.py all ...                                  build, then run the tests
    python build.py selfhost [--compiler BOOTSTRAP]          our compiler builds itself, twice (Windows)

The compiler (--compiler, or the environment variable CXX):
    cl        MSVC                  clang-cl   clang-cl and lld-link
    clang++   clang                 g++        gcc
    jcc       our own compiler: the jcc.exe of an earlier build (--jcc), with clang-cl beside it
              for the LLVM step and lld-link to link (docs/self-host.md)
    a path    to any of these; the kind comes from its name
Default: cl on Windows when it is on PATH, else clang-cl; c++ elsewhere.

Options:
    --config C        debug, release (default) or relwithdebinfo
    --out DIR         where objects and programs go (default build/<config>)
    --jobs N          parallel compiles and tests (default: every core)
    --sanitize S      clang/gcc: address (with UBSan) or thread
    --lto             link-time optimization of the release config (/GL + /LTCG, -flto=thin, -flto)
    --pgo generate|use [--pgo-profile FILE]
                      profile-guided optimization (tools/bench/pgo.py runs the whole sequence)
    --programs A,B    build only these programs
    --no-werror       warnings are not errors
    --clang-version V the clang-cl version the programs' version resource names (default 20.1.8)
    --jcc PATH        with --compiler jcc: the jcc.exe (jcc-shim.exe) that compiles
    --real-clang-cl P with --compiler jcc: the clang-cl it hands the LLVM step and anything it
                      cannot compile to (default: clang-cl on PATH)
    --strict          with --compiler jcc: fail unless our frontend compiled every file
    --backend B       with --compiler jcc, and for stages 2 and 3 of selfhost: who makes the objects
                      from our frontend's modules: llvm (default), ours (our own backend, and LLVM for
                      a module it does not compile; the files are listed) or ours-only (that fails)

The programs land in <out>/bin. <out>/compile_commands.json lists every compile, for editors.
"""

import argparse
import concurrent.futures
import json
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

REPO = Path(__file__).resolve().parent
WINDOWS = os.name == "nt"
EXE = ".exe" if WINDOWS else ""

# ---- what is built ------------------------------------------------------------------------------
#
# Components: a name, its sources (under the repo), the components it depends on, and include
# directories of its own besides src/. Every source is compiled once; a program links the objects
# of the components it names and of everything they depend on.

COMPONENTS = {
    "base": (["src/base/" + f for f in ("arena.cpp", "core.cpp", "hash_index.cpp", "heap_guard.cpp", "os.cpp",
                                        "string_table.cpp", "thread_arenas.cpp")], []),
    # The operator new / malloc hooks (base/heap_guard.h): linked into every program that seals the heap.
    "heap_guard": (["src/base/heap_hooks.cpp"], ["base"]),
    "lex": (["src/lex/char_names.cpp", "src/lex/lexer.cpp"], ["base"]),
    "pp": (["src/pp/" + f for f in ("file_tree.cpp", "os_files.cpp", "pp.cpp", "pp_expr.cpp", "pp_features.cpp",
                                    "pp_prepare.cpp")], ["lex"]),
    "parse": (["src/parse/" + f for f in ("parse_core.cpp", "parse_decl.cpp", "parse_print.cpp", "parse_expr.cpp",
                                          "parse_stmt.cpp", "pch.cpp")], ["pp"]),
    "sema": (["src/sema/" + f for f in ("sema_c_init.cpp", "sema_const.cpp", "sema_print.cpp", "sema_layout.cpp",
                                        "sema_mangle.cpp", "sema_members.cpp", "sema_messages.cpp", "sema_statements.cpp",
                                        "sema_resolve.cpp", "sema_template.cpp", "sema_expr.cpp", "x86_builtins.cpp", "sema_builtins.cpp",
                                        "sema_overload.cpp", "sema_traits.cpp", "sema_types.cpp")], ["parse"]),
    "ir": (["src/ir/ir_emit.cpp"], ["sema"]),
    "server_core": (["src/server/" + f for f in ("args.cpp", "cc_args.cpp", "config.cpp", "errf.cpp", "merge_messages.cpp", "os_posix.cpp",
                                                 "os_win32.cpp")], ["base"]),
    "cc": (["src/server/cc_compile.cpp", "src/server/cc_share.cpp"], ["server_core", "sema", "ir", "backend"]),
    # Our own backend (docs/backend.md): the IR, its reader, printer and verifier.
    "backend": (["src/backend/" + f for f in ("ir.cpp", "ir_print.cpp", "ir_read.cpp", "ir_verify.cpp", "interp.cpp", "coff.cpp", "codeview.cpp", "codeview_types.cpp", "blake3.cpp", "metadata.cpp", "coro.cpp",
                                              "compile.cpp", "x64.cpp", "codegen.cpp", "cg_analyze.cpp", "cg_registers.cpp", "cg_asm.cpp", "cg_call.cpp", "cg_debug.cpp", "cg_eh.cpp", "cg_intrinsic.cpp",
                                              "asm_text.cpp", "cg_lane.cpp", "cg_memory.cpp", "cg_scalar.cpp", "cg_vector.cpp", "cg_vector_cast.cpp", "cg_layout.cpp", "cg_early.cpp", "cg_slots.cpp", "cg_loop_const.cpp", "cg_shuffle.cpp", "cg_wide.cpp", "cg_x86.cpp",
                                              "opt.cpp", "opt_address.cpp", "opt_clean.cpp", "opt_compare.cpp", "opt_flow.cpp", "opt_fold.cpp", "opt_hoist.cpp", "opt_inline.cpp", "opt_join.cpp", "opt_lanes.cpp", "opt_loops.cpp", "opt_order.cpp", "opt_pack.cpp", "opt_rebuild.cpp", "opt_sink.cpp", "opt_tail.cpp", "opt_thread.cpp", "opt_unroll.cpp", "opt_vector.cpp", "opt_widen.cpp")], ["base"]),
    "exec_core": (["src/exec/" + f for f in ("cmdline.cpp", "graph.cpp", "history.cpp", "json.cpp", "ninja_deps.cpp", "ninja_file.cpp", "ninja_log.cpp",
                                             "ninja_plan.cpp", "ninja_run.cpp", "our_compilers.cpp", "pch_images.cpp", "plan.cpp",
                                             "report.cpp", "run.cpp", "sys_posix.cpp", "sys_win32.cpp", "uba.cpp")],
                  ["server_core", "base"]),
}

# (The libraries a Windows program links by default in Visual Studio.)
WINDOWS_LIBS = ["kernel32.lib", "user32.lib", "gdi32.lib", "winspool.lib", "shell32.lib", "ole32.lib", "oleaut32.lib",
                "uuid.lib", "comdlg32.lib", "advapi32.lib"]
BIG_STACK = 224 << 20  # reserved, not used: templates that need one another a thousand deep, clang's limit, recurse


class Program:
    def __init__(self, name, sources, deps, includes=(), version=None, stack=0, fixed_base=False,
                 tool=False, gcc_flags=(), defines=()):
        self.name = name
        self.sources = sources        # the program's own sources
        self.deps = deps              # components
        self.includes = list(includes)
        self.version = version        # (file name, description): a Windows version resource
        self.stack = stack
        self.fixed_base = fixed_base  # loaded at its preferred address (tests/sema/pch.h)
        self.tool = tool              # a test tool that uses the standard library: no warning flags
        self.gcc_flags = list(gcc_flags)
        self.defines = list(defines)


NO_CLOBBERED = ["-Wno-clobbered"]  # CHECK_FATAL uses setjmp on purpose; gcc's clobber analysis is too coarse
TEST_MAIN = ["tests/base/test_main.cpp"]

PROGRAMS = [
    # The compiler: the driver UBT runs (installed as jcc.exe) and the build scheduler.
    # (Loaded at its preferred address, as jcc-frontend is: a precompiled header's image, src/parse/pch.h,
    # holds pointers into the program.)
    Program("jcc-shim", ["src/server/shim_main.cpp"], ["cc", "heap_guard"], version=("jcc", "jcc.exe"), stack=BIG_STACK,
            fixed_base=True),
    Program("jcc-build", ["src/exec/main.cpp"], ["exec_core", "heap_guard"], version=("jcc-build", "jcc-build.exe")),
    Program("jcc-ninja", ["src/exec/ninja_main.cpp"], ["exec_core", "heap_guard"], version=("jcc-ninja", "jcc-ninja.exe")),
    # The backend as a program, for tests and measurements.
    Program("jcc-backend", ["src/backend/backend_main.cpp"], ["backend"]),
    # Test programs.
    Program("uc_base_tests", TEST_MAIN + ["tests/base/" + f for f in (
        "test_arena.cpp", "test_array.cpp", "test_hash.cpp", "test_hash_map.cpp", "test_heap_guard.cpp", "test_os.cpp",
        "test_steady_state.cpp", "test_string_table.cpp", "test_thread_arenas.cpp")], ["heap_guard"],
        gcc_flags=NO_CLOBBERED),
    Program("uc_abort_test", ["tests/base/abort_main.cpp"], ["heap_guard"]),
    Program("uc_lex_tests", TEST_MAIN + ["tests/lex/test_lexer.cpp"], ["lex", "heap_guard"], includes=["tests/base"],
            gcc_flags=NO_CLOBBERED),
    Program("jcc-lex", ["tests/lex/jcc_lex.cpp"], ["lex"]),
    Program("uc_pp_tests", TEST_MAIN + ["tests/pp/test_pp.cpp"], ["pp", "heap_guard"], includes=["tests/base"],
            gcc_flags=NO_CLOBBERED),
    Program("jcc-preprocess", ["tests/pp/jcc_preprocess.cpp"], ["pp"]),
    Program("uc_parse_tests", TEST_MAIN + ["tests/parse/test_parse.cpp"], ["parse", "heap_guard"],
            includes=["tests/base"], gcc_flags=NO_CLOBBERED),
    Program("jcc-parse", ["tests/parse/jcc_parse.cpp"], ["parse"], includes=["tests/pp"]),
    Program("jcc-frontend", ["tests/sema/jcc_frontend.cpp"], ["sema", "ir"], includes=["tests/pp"], stack=BIG_STACK,
            fixed_base=True),
    # (The IR cases are generated as jcc-frontend generates them, so with its stack.)
    Program("uc_sema_tests", TEST_MAIN + ["tests/sema/test_sema.cpp"], ["sema", "ir", "heap_guard"],
            includes=["tests/base", "<gen>"], stack=BIG_STACK, gcc_flags=NO_CLOBBERED,
            defines=['UC_IR_CASES_DIR="%s"' % (REPO / "tests/ir/cases").as_posix()]),
    Program("encoder_forms", ["tests/backend/encoder_forms.cpp"], ["backend"]),
    Program("uc_backend_tests", TEST_MAIN + ["tests/backend/test_ir.cpp"], ["backend", "heap_guard"],
            includes=["tests/base"], gcc_flags=NO_CLOBBERED),
    Program("uc_exec_test", ["tests/exec/exec_test.cpp"], ["exec_core", "heap_guard"]),
    Program("jcc_args_test", ["tests/server/args_test.cpp"], ["server_core", "heap_guard"]),
    Program("jcc_merge_messages_test", ["tests/server/merge_messages_test.cpp"], ["server_core", "heap_guard"]),
    # Stands in for clang-cl in the end-to-end tests: records how it was run and writes an "object".
    Program("jcc_fake_compiler", ["tests/server/fake_compiler.cpp"], [], tool=True),
    # The `data` speed benchmark (docs/backend/speed-benchmarks.md). Built here to test its answers, not to time it.
    Program("data_bench", ["tests/bench/data_bench.cpp"], [], tool=True),
    Program("vector_bench", ["tests/bench/vector_bench.cpp"], [], tool=True),
    # Loads Windows x64 objects on Linux x86-64 and runs them, for the backend's tests (elsewhere it only says so).
    # (At a fixed low address, so that the heap the loaded program allocates from is below 4 GB: objrun.cpp.)
    Program("jcc-objrun", ["tests/objrun/objrun.cpp", "tests/objrun/objrun_runtime.cpp",
                           "tests/objrun/objrun_unwind.cpp", "tests/objrun/objrun_cxx.cpp"], ["backend"], fixed_base=True),
]

# ---- the compiler -------------------------------------------------------------------------------


class Toolchain:
    """How to run one compiler: kind is msvc (cl.exe and anything that takes its flags) or gnu."""

    def __init__(self, args):
        name = args.compiler or os.environ.get("CXX") or ""
        if not name:
            name = ("cl" if shutil.which("cl") else "clang-cl") if WINDOWS else "c++"
        base = Path(name).name.lower()
        base = base[:-4] if base.endswith(".exe") else base
        self.id = ("jcc" if base in ("jcc", "jcc-shim") else "clang-cl" if "clang-cl" in base else
                   "cl" if base == "cl" else "gcc" if ("g++" in base or base in ("c++", "gcc")) and not _is_clang(name)
                   else "clang")
        self.msvc = self.id in ("cl", "clang-cl", "jcc")
        if self.id == "jcc":
            if not args.jcc:
                sys.exit("build.py: --compiler jcc needs --jcc <path to the jcc.exe (jcc-shim.exe) of an earlier build>")
            self.cxx = str(Path(args.jcc).resolve())
        else:
            self.cxx = shutil.which(name) or name
        self.label = self.id
        self.linker = None
        if self.id == "cl":
            self.linker = shutil.which("link") or "link"
            self.lib = shutil.which("lib") or "lib"
        elif self.id == "clang-cl":
            self.linker = _beside(self.cxx, "lld-link") or "lld-link"
            self.lib = _beside(self.linker, "llvm-lib") or "llvm-lib"
        elif self.msvc:
            self.linker = _beside(args.real_clang_cl or shutil.which("clang-cl") or "", "lld-link") or "lld-link"
            self.lib = _beside(self.linker, "llvm-lib") or "llvm-lib"
        self.rc = None
        if WINDOWS:
            self.rc = (shutil.which("rc") if self.id == "cl" else None) or _beside(self.linker or "", "llvm-rc") or shutil.which("rc")
        self.nm = None
        if self.msvc:
            self.nm = _beside(self.linker or "", "llvm-nm") or shutil.which("llvm-nm")
        else:
            self.nm = shutil.which("nm") or shutil.which("llvm-nm")


def _is_clang(name):
    try:
        out = subprocess.run([name, "--version"], capture_output=True, text=True).stdout
    except OSError:
        return False
    return "clang" in out.lower()


def _beside(tool, name):
    """`name` in the same folder as `tool`, or on PATH."""
    if tool:
        found = Path(tool).with_name(name + EXE)
        if found.is_file():
            return str(found)
    return shutil.which(name)


def compile_flags(tc, args, program):
    """The flags every compile of `program`'s sources gets (besides the source and the object)."""
    debug = args.config == "debug"
    release = args.config == "release"
    reldeb = args.config == "relwithdebinfo"
    includes = [REPO / "src"] + [args.gen if i == "<gen>" else REPO / i for i in program.includes]
    if tc.msvc:
        f = ["/nologo", "/c", "/std:c++20", "/permissive-", "/utf-8", "/GR-", "/EHs-c-", "/Zc:__cplusplus",
             "/DWIN32", "/D_WINDOWS", "/D_HAS_EXCEPTIONS=0", "/D_CRT_SECURE_NO_WARNINGS"]
        if not program.tool:
            f += ["/DNOMINMAX", "/DWIN32_LEAN_AND_MEAN"]
            f += ["/W4", "/wd4577"]  # 4577: 'noexcept' used with no exception handling mode. Expected.
            if tc.id != "cl":
                f += ["-Wno-missing-field-initializers"]
            if not args.no_werror:
                f += ["/WX"]
        if tc.id != "cl":
            # A newer MSVC STL than the clang it is used with (as UE's own clang-cl builds allow).
            f += ["/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]
        f += ["/MTd", "/Od", "/Z7", "/RTC1"] if debug else ["/MT", "/O2", "/Ob2", "/Gw", "/DNDEBUG"] if release else \
             ["/MT", "/O2", "/Ob1", "/Z7", "/DNDEBUG"]
        if release and tc.id == "clang-cl":
            f += ["/clang:-O3"]
        if args.lto and release:
            f += ["/GL"] if tc.id == "cl" else ["-flto=thin"]
        if args.pgo and release and tc.id == "clang-cl":
            f += ["-fprofile-instr-generate"] if args.pgo == "generate" else \
                 ["-fprofile-instr-use=" + args.pgo_profile, "-Wno-profile-instr-unprofiled",
                  "-Wno-profile-instr-out-of-date", "-Wno-profile-instr-missing", "-Wno-backend-plugin"]
        f += ["/I" + str(i) for i in includes] + ["/D" + d for d in program.defines]
        return f
    f = ["-c", "-std=c++20", "-fno-exceptions", "-fno-rtti"]
    if not program.tool:
        f += ["-Wall", "-Wextra", "-Wshadow", "-Wno-missing-field-initializers"]
        if tc.id == "gcc":
            f += program.gcc_flags
        if not args.no_werror:
            f += ["-Werror"]
    f += ["-O0", "-g"] if debug else ["-O3", "-DNDEBUG"] if release else ["-O2", "-g", "-DNDEBUG"]
    if args.sanitize == "address":
        f += ["-fsanitize=address,undefined", "-fno-sanitize-recover=all", "-fno-omit-frame-pointer"]
    elif args.sanitize == "thread":
        f += ["-fsanitize=thread", "-fno-omit-frame-pointer"]
    if args.lto and release:
        f += ["-flto=thin"] if tc.id == "clang" else ["-flto=auto"]
    if args.pgo and release:
        if tc.id == "clang":
            f += ["-fprofile-instr-generate"] if args.pgo == "generate" else \
                 ["-fprofile-instr-use=" + args.pgo_profile, "-Wno-profile-instr-unprofiled",
                  "-Wno-profile-instr-out-of-date", "-Wno-profile-instr-missing", "-Wno-backend-plugin"]
        else:
            f += ["-fprofile-generate", "-fprofile-update=atomic"] if args.pgo == "generate" else \
                 ["-fprofile-use", "-fprofile-partial-training", "-Wno-missing-profile", "-Wno-coverage-mismatch"]
    f += ["-I" + str(i) for i in includes] + ["-D" + d for d in program.defines]
    return f


def link_command(tc, args, program, objects, out):
    release = args.config == "release"
    debug_info = args.config != "release"
    if tc.msvc:
        cmd = [tc.linker, "/nologo", "/OUT:" + str(out), "/INCREMENTAL:NO", "/SUBSYSTEM:CONSOLE"]
        cmd += ["/DEBUG"] if debug_info else []
        if program.stack:
            cmd += ["/STACK:%d" % program.stack]
        if program.fixed_base:
            cmd += ["/DYNAMICBASE:NO"]
        if args.lto and release and tc.id == "cl":
            cmd += ["/LTCG"]
            if args.pgo:
                cmd += ["/GENPROFILE" if args.pgo == "generate" else "/USEPROFILE"]
        if args.pgo == "generate" and release and tc.id == "clang-cl":
            resource = subprocess.run([tc.cxx, "/clang:-print-resource-dir"], capture_output=True, text=True).stdout.strip()
            cmd += ["/LIBPATH:" + str(Path(resource) / "lib" / "windows"), "clang_rt.profile-x86_64.lib"]
        return cmd + [str(o) for o in objects] + WINDOWS_LIBS
    cmd = [tc.cxx, "-o", str(out)] + [str(o) for o in objects] + ["-pthread"]
    if program.fixed_base:
        cmd += ["-no-pie"]
    if args.sanitize == "address":
        cmd += ["-fsanitize=address,undefined"]
    elif args.sanitize == "thread":
        cmd += ["-fsanitize=thread"]
    if args.lto and release:
        cmd += ["-flto=thin"] if tc.id == "clang" else ["-flto=auto"]
    if args.pgo and release:
        cmd += ["-fprofile-instr-generate"] if (tc.id == "clang" and args.pgo == "generate") else \
               ["-fprofile-generate"] if args.pgo == "generate" else ["-fprofile-use"] if tc.id == "gcc" else []
    return cmd


# ---- building -----------------------------------------------------------------------------------


def closure(names):
    seen, order = set(), []

    def visit(n):
        if n in seen:
            return
        seen.add(n)
        for d in COMPONENTS[n][1]:
            visit(d)
        order.append(n)
    for n in names:
        visit(n)
    return order


def object_path(out, source):
    return out / "obj" / (source.replace("/", "_") + (".obj" if WINDOWS else ".o"))


def run(cmd, cwd=None, env=None):
    started = time.monotonic()
    p = subprocess.run(cmd, cwd=cwd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                       errors="replace")
    return p.returncode, p.stdout, time.monotonic() - started


def write_generated(gen):
    """ir_case_names.inc: the IR cases test_sema.cpp reads, a file each in tests/ir/cases."""
    gen.mkdir(parents=True, exist_ok=True)
    names = sorted(p.stem for p in (REPO / "tests/ir/cases").glob("*.case"))
    text = "".join('    "%s",\n' % n for n in names)
    path = gen / "ir_case_names.inc"
    if not path.is_file() or path.read_text() != text:
        path.write_text(text)


def version_resource(tc, args, program, out):
    """<out>/obj/<name>.res: the name and version Windows shows for the program (version.rc.in)."""
    name, description = program.version
    text = (REPO / "src/server/version.rc.in").read_text()
    for key, value in (("JCC_CLANG_VERSION_COMMAS", args.clang_version.replace(".", ",")),
                       ("JCC_CLANG_VERSION", args.clang_version), ("UC_RC_NAME", name), ("UC_RC_DESCRIPTION", description)):
        text = text.replace("@%s@" % key, value)
    rc = out / "obj" / (program.name + "_version.rc")
    rc.write_text(text)
    res = rc.with_suffix(".res")
    return [tc.rc, "/nologo", "/fo", str(res), str(rc)], res


def check_listed():
    """Every source under src/ is in a component or a program: a new file has to be listed here."""
    listed = {f for c in COMPONENTS.values() for f in c[0]} | {f for p in PROGRAMS for f in p.sources}
    missing = sorted(p.relative_to(REPO).as_posix() for p in (REPO / "src").rglob("*.cpp")
                     if p.relative_to(REPO).as_posix() not in listed)
    if missing:
        sys.exit("build.py: not in COMPONENTS or PROGRAMS (add each where it belongs): " + ", ".join(missing))


def build(args):
    check_listed()
    programs = [p for p in PROGRAMS if not args.programs or p.name in args.programs]
    unknown = set(args.programs) - {p.name for p in programs}
    if unknown:
        sys.exit("build.py: no such program: " + ", ".join(sorted(unknown)))
    tc = Toolchain(args)
    out = args.out
    (out / "obj").mkdir(parents=True, exist_ok=True)
    (out / "bin").mkdir(parents=True, exist_ok=True)
    args.gen = out / "gen"
    write_generated(args.gen)
    env = os.environ.copy()
    if tc.id == "jcc":
        env.update(jcc_environment(tc, args, out))

    # One compile per source: a program's own sources with its flags, the components' with the common ones.
    compiles = {}
    for program in programs:
        for source in program.sources:
            compiles.setdefault(source, compile_flags(tc, args, program))
        for comp in closure(program.deps):
            for source in COMPONENTS[comp][0]:
                compiles.setdefault(source, compile_flags(tc, args, Program("", [], [])))
    commands = {}
    for source, flags in compiles.items():
        obj = object_path(out, source)
        commands[source] = [tc.cxx] + flags + (["/Fo" + str(obj)] if tc.msvc else ["-o", str(obj)]) + [str(REPO / source)]
    (out / "compile_commands.json").write_text(json.dumps(
        [{"directory": str(REPO), "file": str(REPO / s), "arguments": c} for s, c in commands.items()], indent=1))

    started = time.monotonic()
    failed = []
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        jobs = {pool.submit(run, cmd, REPO, env): src for src, cmd in commands.items()}
        if WINDOWS:
            for program in programs:
                if program.version and tc.rc:
                    cmd, _ = version_resource(tc, args, program, out)
                    jobs[pool.submit(run, cmd, REPO, env)] = program.name + " version resource"
        for job in concurrent.futures.as_completed(jobs):
            code, text, _ = job.result()
            if code != 0 or (text.strip() and args.verbose):
                print("--- %s%s\n%s" % (jobs[job], "" if code == 0 else " FAILED (%d)" % code, text.rstrip()))
            if code != 0:
                failed.append(jobs[job])
    compiled = time.monotonic() - started
    if failed:
        sys.exit("build.py: %d compile(s) failed: %s" % (len(failed), ", ".join(sorted(failed))))

    started = time.monotonic()
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        jobs = {}
        for program in programs:
            objects = [object_path(out, s) for s in program.sources]
            for comp in closure(program.deps):
                objects += [object_path(out, s) for s in COMPONENTS[comp][0]]
            if WINDOWS and program.version and tc.rc:
                objects.append(out / "obj" / (program.name + "_version.res"))
            jobs[pool.submit(run, link_command(tc, args, program, objects, out / "bin" / (program.name + EXE)), REPO, env)] = program.name
        for job in concurrent.futures.as_completed(jobs):
            code, text, _ = job.result()
            if code != 0:
                print("--- link %s FAILED (%d)\n%s" % (jobs[job], code, text.rstrip()))
                failed.append(jobs[job])
    linked = time.monotonic() - started
    if failed:
        sys.exit("build.py: %d link(s) failed: %s" % (len(failed), ", ".join(sorted(failed))))
    print("build.py: %s %s: %d compiles in %.1f s, %d programs linked in %.1f s, in %s"
          % (tc.label, args.config, len(commands), compiled, len(programs), linked, out / "bin"))
    if tc.id == "jcc":
        check_frontend_log(args, out, len(commands))
    (out / "build.json").write_text(json.dumps({"compiler": tc.id, "config": args.config, "sanitize": args.sanitize,
                                                "argv": args.argv,
                                                "nm": tc.nm, "objects": {k: str(object_path(out, k)) for k in commands}}))


# ---- our own compiler ---------------------------------------------------------------------------


def jcc_environment(tc, args, out):
    """The shim's settings for a self-build (src/server/config.h): our frontend compiles every file,
    clang-cl (beside it, or --real-clang-cl) lists the predefined macros and is the fallback, and every
    compile gets a line in <out>/frontend.log."""
    real = args.real_clang_cl or shutil.which("clang-cl")
    if not real:
        sys.exit("build.py: --compiler jcc needs clang-cl (--real-clang-cl, or on PATH) for the LLVM step")
    cfg = Path(tc.cxx).with_name("jcc.cfg")
    cfg.write_text("real_compiler = %s\nfrontend = 1\n" % real)
    log = out / "frontend.log"
    if log.exists():
        log.unlink()
    env = {"JCC_REAL_COMPILER": real, "JCC_CLANG": str(Path(real).with_name("clang" + EXE)),
           "JCC_FRONTEND_LOG": str(log), "JCC_CACHE_DIR": str(out / "jcc-cache")}
    env["JCC_BACKEND"] = args.backend
    if args.keep_ir:
        env["JCC_KEEP_IR"] = "1"
    return env


def check_frontend_log(args, out, compiles):
    log = out / "frontend.log"
    lines = log.read_text(errors="replace").splitlines() if log.is_file() else []
    ours = [l for l in lines if l.startswith("ours")]
    other = [l for l in lines if not l.startswith("ours")]
    print("build.py: our frontend compiled %d of %d files" % (len(ours), compiles))
    for l in other:
        print("  not ours: " + l)
    if args.backend != "llvm":
        by_llvm = {}
        for fields in (l.split("\t") for l in ours):
            if len(fields) < 4 or not fields[3].startswith("backend: ours"):
                reason = fields[3].removeprefix("backend: LLVM: ") if len(fields) > 3 and fields[3] else "the log does not say"
                by_llvm.setdefault(reason, []).append(" ".join([fields[2]] + ["(%s)" % f for f in fields[4:] if f]))
        count = sum(len(files) for files in by_llvm.values())
        print("build.py: our backend made %d of the %d objects, LLVM %d" % (len(ours) - count, len(ours), count))
        for reason, files in sorted(by_llvm.items(), key=lambda x: (-len(x[1]), x[0])):
            print("  LLVM, %d files: %s" % (len(files), reason))
            for f in sorted(files):
                print("    " + f)
    if args.strict and (other or len(ours) != compiles):
        sys.exit("build.py: --strict: clang-cl compiled %d file(s)" % (compiles - len(ours)))


# ---- tests --------------------------------------------------------------------------------------


def tests(bin_dir, info, out):
    """name -> (command, options). Options: timeout, env, skip (a regex of the output that means
    skipped), skip_code."""
    py = sys.executable
    b = lambda n: str(bin_dir / (n + EXE))
    t = {}
    t["base.unit"] = ([b("uc_base_tests")], {})
    for name, arg, expect in (("sealed_heap", "heap", "heap allocation of 48 bytes while the heap is sealed"),
                              ("arena_exhausted", "arena", "arena exhausted.*death-test-arena, which holds 0 MB of 0 MB"),
                              # (A sanitizer needs memory of its own, which that test leaves none of.)
                              *(() if WINDOWS or info["sanitize"] else (("out_of_memory", "memory", "out of memory.*death-test-arena, which holds 3 MB"),)),
                              ("check_failed", "check", "check failed: zero == 1")):
        t["base.abort." + name] = ([py, str(REPO / "build.py"), "expect-abort", b("uc_abort_test"), arg, expect], {})
    # (In base and all of a compile: a call that a template of the C++ library makes names nothing in our sources.)
    heapless = [info["objects"][s] for c in ("base", "lex", "pp", "parse", "sema", "ir", "backend") for s in COMPONENTS[c][0]]
    t["base.no_heap_symbols"] = ([py, str(REPO / "tools/lint/check_no_heap_symbols.py"), *heapless,
                                  "--nm=" + (info.get("nm") or "")], {"skip_code": 77})
    t["lex.unit"] = ([b("uc_lex_tests")], {})
    t["pp.unit"] = ([b("uc_pp_tests")], {})
    t["parse.unit"] = ([b("uc_parse_tests")], {})
    t["sema.unit"] = ([b("uc_sema_tests")], {"timeout": 300})  # (with a sanitizer: 45 to 110 s on CI's machines)
    t["sema.pch"] = ([py, str(REPO / "tests/sema/pch_test/pch_test.py"), b("jcc-frontend"), str(out / "tests" / "pch")],
                     {"skip": "SKIPPED:"})
    t["ir.debug_info"] = ([py, str(REPO / "tests/ir/debug_info_test.py"), b("jcc-frontend"), str(out / "tests" / "ir_debug_info")], {"timeout": 300})  # (with a sanitizer: 50 to over 120 s on CI's machines)
    t["ir.two_files"] = ([py, str(REPO / "tests/ir/two_files_test.py"), b("jcc-frontend"), b("jcc-backend"), b("jcc-objrun"),
                          str(out / "tests" / "ir_two_files")], {"skip": "SKIPPED:"})
    t["ir.many_cases"] = ([py, str(REPO / "tests/ir/many_cases_test.py"), b("jcc-frontend"), str(out / "tests" / "ir_many_cases")], {})
    t["sema.diag"] = ([py, str(REPO / "tests/sema/diag_test.py"), b("jcc-frontend")], {"timeout": 300})  # (with a sanitizer)
    t["sema.valid_near_errors"] = ([py, str(REPO / "tests/sema/valid_near_errors_test.py"), b("jcc-frontend")], {"timeout": 300})
    t["exec.unit"] = ([b("uc_exec_test")], {})
    t["exec.end_to_end"] = ([py, str(REPO / "tests/exec/end_to_end_test.py"), "--jcc-build", b("jcc-build")], {})
    t["exec.plan"] = ([py, str(REPO / "tests/exec/plan_test.py"), "--jcc-build", b("jcc-build"), "--shim", b("jcc-shim"), "--compiler", b("jcc_fake_compiler")], {})
    t["exec.ninja"] = ([py, str(REPO / "tests/exec/ninja_test.py"), "--jcc-ninja", b("jcc-ninja")], {"timeout": 300})
    t["exec.workers"] = ([py, str(REPO / "tests/exec/worker_test.py"), "--jcc-build", b("jcc-build"), "--shim", b("jcc-shim"),
                          "--compiler", b("jcc_fake_compiler")], {"timeout": 300})  # (with a sanitizer)
    t["objrun"] = ([py, str(REPO / "tests/objrun/objrun_test.py"), b("jcc-objrun"), "--backend", b("jcc-backend")], {"skip": "SKIPPED:", "timeout": 300})
    t["bench.data"] = ([py, str(REPO / "tests/bench/data_bench_test.py"), b("data_bench"), "--objrun", b("jcc-objrun"), "--backend", b("jcc-backend")], {"timeout": 600})
    t["bench.vector"] = ([py, str(REPO / "tests/bench/data_bench_test.py"), b("vector_bench"), "--program", "vector", "--objrun", b("jcc-objrun"),
                          "--backend", b("jcc-backend")],
                         {"timeout": 600})
    t["jcc_args"] = ([b("jcc_args_test")], {})
    t["jcc_merge_messages"] = ([b("jcc_merge_messages_test")], {})
    t["jcc_end_to_end"] = ([py, str(REPO / "tests/server/end_to_end_test.py"), "--shim", b("jcc-shim"), "--compiler", b("jcc_fake_compiler")], {})
    t["jcc_backend_switch"] = ([py, str(REPO / "tests/server/backend_switch_test.py"), "--shim", b("jcc-shim"),
                                "--compiler", b("jcc_fake_compiler"), "--objrun", b("jcc-objrun"),
                                *(["--sanitized"] if info["sanitize"] else [])], {})
    t["jcc_messages"] = ([py, str(REPO / "tests/server/messages_test.py"), "--shim", b("jcc-shim"),
                          "--compiler", b("jcc_fake_compiler"), "--objrun", b("jcc-objrun")], {})
    t["jcc_passthrough_check"] = ([py, "-m", "unittest", "discover", "-s", str(REPO / "tools/ubt"), "-v"],
                                  {"env": {"JCC_TEST_SHIM": b("jcc-shim"),
                                           "JCC_TEST_COMPILER": b("jcc_fake_compiler"),
                                           "JCC_TEST_FRONTEND": b("jcc-frontend"), "JCC_TEST_BUILD": b("jcc-build")}})
    t["profile.tool"] = ([py, "-m", "unittest", "discover", "-s", str(REPO / "tools/profile"), "-v"],
                         {"env": {"JCC_TEST_SHIM": b("jcc-shim"), "JCC_TEST_BUILD": b("jcc-build")}})
    t["package.layout"] = ([py, "-m", "unittest", "discover", "-s", str(REPO / "tools/package"), "-v"], {})
    t["backend.unit"] = ([b("uc_backend_tests")], {})
    t["backend.roundtrip"] = ([py, str(REPO / "tests/backend/roundtrip_test.py"), b("jcc-backend"), str(out / "tests" / "backend_roundtrip")], {})
    t["backend.debug_info"] = ([py, str(REPO / "tests/backend/debug_info_test.py"), b("jcc-frontend"), b("jcc-backend"), str(out / "tests" / "backend_debug_info")], {"timeout": 600})  # (with a sanitizer: 160 to 300 s on CI's machines)
    t["backend.tools"] = ([py, "-m", "unittest", "discover", "-s", str(REPO / "tools/backend"), "-p", "test_*.py", "-v"], {"env": {"JCC_BACKEND_EXE": b("jcc-backend")}})
    t["engine.install"] = ([py, "-m", "unittest", "discover", "-s", str(REPO / "tools/engine"), "-p", "test_*.py", "-v"], {})
    t["backend.bisect"] = ([py, str(REPO / "tests/backend/bisect_test.py"), str(out / "tests" / "backend_bisect")],
                           {"skip": "SKIPPED:", "timeout": 300})
    t["backend.encoder"] = ([py, str(REPO / "tests/backend/encoder_test.py"), b("encoder_forms")], {"skip": "SKIPPED:"})
    t["backend.vectorcall"] = ([py, str(REPO / "tests/backend/vectorcall_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_vectorcall")],
                               {"skip": "SKIPPED:"})
    t["backend.divide"] = ([py, str(REPO / "tests/backend/divide_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_divide")], {"skip": "SKIPPED:"})
    t["backend.range"] = ([py, str(REPO / "tests/backend/range_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_range")], {"skip": "SKIPPED:"})
    t["backend.slots"] = ([py, str(REPO / "tests/backend/slot_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_slots")], {"skip": "SKIPPED:"})
    t["backend.variables"] = ([py, str(REPO / "tests/backend/variable_test.py"), b("jcc-frontend"), b("jcc-backend"), b("jcc-objrun"),
                               str(out / "tests" / "backend_variables"), "--placed", "40"], {"skip": "SKIPPED:"})
    t["backend.packs"] = ([py, str(REPO / "tests/backend/pack_fuzz.py"), b("jcc-frontend"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_packs")],
                          {"skip": "SKIPPED:"})
    t["backend.loops"] = ([py, str(REPO / "tests/backend/loop_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_loops")], {"skip": "SKIPPED:"})
    t["backend.vectors"] = ([py, str(REPO / "tests/backend/vector_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_vectors")],
                            {"skip": "SKIPPED:"})
    t["backend.codegen"] = ([py, str(REPO / "tests/backend/codegen_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_codegen")],
                            {"skip": "SKIPPED:"})
    t["backend.optimizer"] = ([py, str(REPO / "tests/backend/opt_test.py"), b("jcc-backend"), b("jcc-objrun"), str(out / "tests" / "backend_opt")],
                              {"skip": "SKIPPED:", "timeout": 300})  # (with a sanitizer)
    t["backend.objects"] = ([py, str(REPO / "tests/backend/objects_test.py"), b("jcc-backend"), str(out / "tests" / "backend_objects")],
                            {"skip": "SKIPPED:", "timeout": 300})
    t["lint.no_heap"] = ([py, str(REPO / "tools/lint/check_no_heap.py"), str(REPO / "src")], {})
    t["lint.no_heap.self_test"] = ([py, str(REPO / "tools/lint/check_no_heap.py"), "--self-test"], {})
    t["lint.plain_data"] = ([py, str(REPO / "tools/lint/check_plain_data.py"), str(REPO / "src"), str(REPO / "tests")], {})
    t["lint.plain_data.self_test"] = ([py, str(REPO / "tools/lint/check_plain_data.py"), "--self-test"], {})
    return t


def run_tests(args):
    out = args.out
    info_path = out / "build.json"
    if not info_path.is_file():
        sys.exit("build.py: %s has no build; run `python build.py --out %s` first" % (out, out))
    info = json.loads(info_path.read_text())
    table = tests(out / "bin", info, out)
    names = [n for n in table if not args.filters or any(re.search(f, n) for f in args.filters)]
    started = time.monotonic()
    results = {}

    def one(name):
        cmd, opts = table[name]
        env = os.environ.copy()
        env.update(opts.get("env", {}))
        t0 = time.monotonic()
        try:
            p = subprocess.run(cmd, cwd=str(out), env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, errors="replace", timeout=opts.get("timeout", 120))
            code, text = p.returncode, p.stdout
        except subprocess.TimeoutExpired as e:
            code, text = None, (e.output or b"").decode(errors="replace") if isinstance(e.output, bytes) else (e.output or "")
        took = time.monotonic() - t0
        if code is None:
            status = "TIMEOUT"
        elif code == opts.get("skip_code", -1) or (code == 0 and opts.get("skip") and re.search(opts["skip"], text)):
            status = "skipped"
        else:
            status = "passed" if code == 0 else "FAILED (%d)" % code
        return name, status, took, text

    with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
        for name, status, took, text in pool.map(one, names):
            results[name] = status
            print("%-28s %-12s %6.2f s" % (name, status, took))
            if status not in ("passed", "skipped") or args.verbose:
                print(text.rstrip())
    bad = [n for n, s in results.items() if s not in ("passed", "skipped")]
    print("build.py: %d tests, %d passed, %d skipped, %d failed in %.1f s"
          % (len(results), sum(s == "passed" for s in results.values()), sum(s == "skipped" for s in results.values()),
             len(bad), time.monotonic() - started))
    if bad:
        sys.exit("build.py: failed: " + ", ".join(bad))


def compare_files(a, b, pattern, what, keep):
    """The files two builds made (their objects' modules, or the objects) must be the same, file for
    file, but for the build folder's own name. Pairs that differ are copied to `keep`."""
    differ, missing = [], []
    files = sorted((a / "obj").glob(pattern))
    for fa in files:
        fb = b / "obj" / fa.name
        if not fb.is_file():
            missing.append(fa.name)
            continue
        ta = fa.read_bytes().replace(str(a).encode(), b"<build>")
        tb = fb.read_bytes().replace(str(b).encode(), b"<build>")
        if ta != tb:
            differ.append(fa.name)
            for side, f in ((a, fa), (b, fb)):
                (keep / side.name).mkdir(parents=True, exist_ok=True)
                shutil.copy2(f, keep / side.name / f.name)
    print("build.py: %d %s compared: %d differ, %d missing" % (len(files), what, len(differ), len(missing)))
    for name in differ:
        print("  differs: " + name)
    for name in missing:
        print("  missing from %s: %s" % (b, name))
    return not differ and not missing and files


def selfhost(args):
    """Our compiler builds itself. Stage 1 is built by the bootstrap compiler (--compiler: clang-cl
    by default, or a release of ours), stage 2 by stage 1's jcc.exe and stage 3 by stage 2's, each
    with every file through our frontend (--strict). Stage 2's tests must pass, and stage 2 and
    stage 3 must have made the same module of every file: a compiler that miscompiled itself
    would not, as a rule, make the same output as a correct one. With --backend ours, stages 2 and
    3 get their objects from our own backend, and the objects must be the same too."""
    root = args.out
    real = args.real_clang_cl or shutil.which("clang-cl")
    if not real:
        sys.exit("build.py selfhost: needs clang-cl (--real-clang-cl, or on PATH)")
    stages = [root / "stage1", root / "stage2", root / "stage3"]
    started = time.monotonic()

    def stage(n, **changes):
        a = argparse.Namespace(**vars(args))
        for k, v in changes.items():
            setattr(a, k, v)
        a.out = stages[n - 1]
        print("build.py selfhost: stage %d (%s)" % (n, a.jcc or a.compiler), flush=True)
        build(a)
        return a

    shutil.rmtree(root / "differ", ignore_errors=True)
    stage(1, compiler=args.compiler or real, jcc=None, strict=False, keep_ir=False, backend="llvm")
    shim = lambda n: str(stages[n - 1] / "bin" / ("jcc-shim" + EXE))
    s2 = stage(2, compiler="jcc", jcc=shim(1), real_clang_cl=real, strict=True, keep_ir=True)
    run_tests(s2)
    stage(3, compiler="jcc", jcc=shim(2), real_clang_cl=real, strict=True, keep_ir=True)
    same = compare_files(stages[1], stages[2], "*.jcc.ll", "modules", root / "differ")
    if args.backend != "llvm":
        same = compare_files(stages[1], stages[2], "*.obj", "objects", root / "differ") and same
    if not same:
        sys.exit("build.py selfhost: stage 2 and stage 3 differ: stage 1 or stage 2 was miscompiled")
    print("build.py selfhost: stages 2 and 3 agree, stage 2 passed its tests (%.0f s)" % (time.monotonic() - started))


def expect_abort(argv):
    """expect-abort PROGRAM ARG REGEX: passes only if PROGRAM ARG dies (non-zero or a signal) with
    stderr matching REGEX: the default handlers must stop the process with a clear message."""
    program, arg, expect = argv
    p = subprocess.run([program, arg], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, errors="replace")
    if p.returncode == 0:
        sys.exit("expected '%s %s' to die, but it exited with 0. stderr: %s" % (program, arg, p.stderr))
    if not re.search(expect, p.stderr):
        sys.exit("'%s %s' died (%d) without the expected message '%s'. stderr: %s" % (program, arg, p.returncode, expect, p.stderr))
    print("died as expected (%d): %s" % (p.returncode, p.stderr.strip()))


# ---- command line -------------------------------------------------------------------------------


def main():
    argv = sys.argv[1:]
    if argv[:1] == ["expect-abort"]:
        return expect_abort(argv[1:])
    action = "build"
    if argv[:1] and argv[0] in ("build", "test", "all", "selfhost"):
        action, argv = argv[0], argv[1:]
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--compiler")
    ap.add_argument("--config", default="release", type=str.lower, choices=["debug", "release", "relwithdebinfo"])
    ap.add_argument("--out", type=Path)
    ap.add_argument("--jobs", type=int, default=os.cpu_count() or 4)
    ap.add_argument("--sanitize", choices=["address", "thread"])
    ap.add_argument("--lto", action="store_true")
    ap.add_argument("--pgo", choices=["generate", "use"])
    ap.add_argument("--pgo-profile", default="")
    ap.add_argument("--programs", type=lambda s: s.split(","), default=[])
    ap.add_argument("--no-werror", action="store_true")
    ap.add_argument("--clang-version", default="20.1.8")
    ap.add_argument("--jcc")
    ap.add_argument("--real-clang-cl")
    ap.add_argument("--strict", action="store_true")
    ap.add_argument("--backend", choices=["llvm", "ours", "ours-only"], default="llvm")
    ap.add_argument("--keep-ir", action="store_true", help="with --compiler jcc: keep each module beside its object")
    ap.add_argument("--verbose", "-v", action="store_true")
    ap.add_argument("filters", nargs="*", help="test: only tests whose names match one of these")
    args = ap.parse_args(argv)
    args.argv = [a for a in argv if a not in args.filters]  # (build.json: how to build the same again)
    if args.pgo and not args.lto:
        sys.exit("build.py: --pgo needs --lto")
    if args.out is None and action == "selfhost":
        args.out = REPO / "build" / "selfhost"
    if args.out is None:
        # (One folder per config whatever the compiler: every build starts over, so nothing a build
        # with another compiler left there is used.)
        args.out = REPO / "build" / ("%s%s" % (args.config, "-" + args.sanitize if args.sanitize else ""))
    args.out = args.out.resolve()
    if action == "selfhost":
        return selfhost(args)
    if action in ("build", "all"):
        build(args)
    if action in ("test", "all"):
        run_tests(args)


if __name__ == "__main__":
    main()
