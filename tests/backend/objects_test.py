#!/usr/bin/env python3
"""The object writer against LLVM: modules of tests/ir/cases become objects with a `ret` for every
function (`ucc-backend object-stubs`), and what is not code in them must be what LLVM writes
(tools/backend/compare_objects.py says what is compared). A few modules written here cover what our
frontend's modules do not have.

    objects_test.py <ucc-backend> <work dir> [--all]

A sample of the cases, or every one with --all. LLVM is a clang of version 20 or later: $UCC_CLANG20,
~/llvm20/bin/clang, or clang on PATH; without one the test is skipped.
"""
import os
import pathlib
import re
import shutil
import subprocess
import sys

REPO = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "tools" / "backend"))
import compare_objects  # noqa: E402

SAMPLE = 200

# Modules that differ, and why that is let be.
WEAK = "LLVM puts each weak definition in a section of its own, which the linker leaves out where another object defines it; ours stay with the rest"
KNOWN = {
    "constructor_and_weak_functions_and_inline_functions_in_c": WEAK,
    "gnu_attributes_that_change_a_size_or_a_linkage_are_followed": WEAK,
}

HEADER = '''target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"
source_filename = "folder/a source file with a long name.cpp"
'''

MODULES = {
    # `#pragma clang section`: a section for each kind of variable, also for one that names another.
    "pragma_sections": '''
@zero = global i32 0, align 4 #0
@data = global i32 1, align 4 #0
@constant = constant i32 2, align 4 #0
@address = constant ptr @data, align 8 #0
@named = global i32 0, section "named", align 4 #0
@only_data = global i32 0, align 4 #1
@any = linkonce_odr global i32 3, comdat, align 4 #1
$any = comdat any
@to_all = global [2 x ptr] [ptr @zero, ptr @constant], align 16
attributes #0 = { "bss-section"="chosen.b" "data-section"="chosen.d" "relro-section"="chosen.q" "rodata-section"="chosen.r" }
attributes #1 = { "data-section"="chosen.d" }
''',
    # Every linkage; what stands in for a weak symbol; aliases of each kind.
    "linkage": '''
@internal_zero = internal global i32 0
@internal_empty = internal global {} zeroinitializer
@external = global i32 7
@external_empty = global {} zeroinitializer
@weak_data = weak global i32 4
@weak_zero = weak global i32 0
@once = linkonce global i32 0
@absent = extern_weak global i32
@to_absent = global ptr @absent
@to_weak = global ptr @weak_data
@private_a = private constant [3 x i8] c"abc"
@private_b = private constant [3 x i8] c"abd"
@to_private = global [2 x ptr] [ptr @private_a, ptr getelementptr (i8, ptr @private_b, i64 1)]
@common_a = common global i32 0, align 16
@common_b = common global [3 x i64] zeroinitializer
@inline_only = available_externally global i32 1
@to_inline_only = global ptr @inline_only
@imported = external dllimport global i32
@to_imported = global ptr @imported
@never_used = external global i32
@"\\01no_prefix" = global i32 1
@0 = internal global i32 6
@to_unnamed = global ptr @0
@alias_data = alias i32, ptr @external
@alias_weak = weak alias i32, ptr @external
@alias_internal = internal alias i32, ptr @external
@alias_weak_function = weak alias void (), ptr @f
@alias_of_weak = alias void (), ptr @weak_function
@alias_weak_of_internal = weak alias i32, ptr @internal_zero
@to_private_function = global ptr @private_function
define void @f() {
  ret void
}
define internal void @g() {
  ret void
}
define private void @private_function() {
  ret void
}
define weak void @weak_function() {
  ret void
}
define void @aligned() align 64 {
  ret void
}
declare extern_weak void @absent_function()
declare void @never_called()
''',
    # COMDATs of every kind, what goes with them, a table whose name points into it.
    "comdats": '''
$any = comdat any
$largest = comdat largest
$single = comdat nodeduplicate
$exact = comdat exactmatch
$same = comdat samesize
$table = comdat any
$code = comdat any
@any = linkonce_odr global ptr @f, comdat
@largest = linkonce_odr global i32 1, comdat
@single = global i32 4, comdat
@exact = linkonce_odr constant i32 4, comdat
@same = linkonce_odr global i32 0, comdat
@with_any_1 = internal global i32 3, comdat($any)
@with_any_2 = internal global i32 4, comdat($any)
@with_any_3 = internal constant i32 4, comdat($any)
@named = linkonce_odr constant i32 5, section ".mine", comdat($code)
@table = alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @storage, i32 0, i32 0, i32 1)
@storage = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @f, ptr @code, ptr @undefined] }, comdat($table)
@with_table = linkonce_odr thread_local global i32 0, comdat($table)
define void @f() {
  ret void
}
define linkonce_odr void @code() comdat {
  ret void
}
define internal void @with_any_function() comdat($any) {
  ret void
}
declare void @undefined()
''',
    # Sections by name, thread-local variables, alignment.
    "sections": '''
@a = global i32 0, section ".a_long_section_name"
@b = constant i32 5, section ".a_long_section_name"
@c = constant i32 5, section ".ro"
@d = global i64 5, section ".packed", align 1
@e = global i32 5, section ".packed", align 1
@t1 = thread_local global i32 5
@t2 = internal thread_local global i32 0
@small = global { i8, i8 } { i8 1, i8 2 }
@undefined_bytes = global { i8, i32 } undef
@big = global [40 x i8] c"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
@big_aligned = global [40 x i8] c"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", align 1
@page = global i32 1, align 4096
@zeros = internal constant [10 x i32] zeroinitializer
@written_zeros = global [2 x i32] [i32 0, i32 0]
@packed = global <{ i8, i64 }> <{ i8 1, i64 2 }>
define void @f() section ".text$x" {
  ret void
}
''',
    # Addresses with arithmetic.
    "addresses": '''
@__ImageBase = external constant i8
@data = global i32 7
@text = private constant [3 x i8] c"abc"
@before = constant i32 0
@table = constant [4 x i32] [
  i32 trunc (i64 sub (i64 ptrtoint (ptr @text to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32),
  i32 trunc (i64 sub (i64 ptrtoint (ptr getelementptr (i8, ptr @data, i64 12) to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32),
  i32 trunc (i64 sub (i64 ptrtoint (ptr @data to i64), i64 ptrtoint (ptr @table to i64)) to i32),
  i32 trunc (i64 sub (i64 ptrtoint (ptr @before to i64), i64 ptrtoint (ptr @table to i64)) to i32)]
@distance = constant i64 sub (i64 ptrtoint (ptr @before to i64), i64 ptrtoint (ptr @table to i64))
@half_address = global i32 trunc (i64 ptrtoint (ptr @text to i64) to i32)
@block = global ptr blockaddress(@f, %next)
define void @f() {
  br label %next
next:
  ret void
}
''',
    # Initializers with priorities, what the linker is told.
    "directives": '''
$key = comdat any
@llvm.global_ctors = appending global [6 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @f, ptr null }, { i32, ptr, ptr } { i32 200, ptr @f, ptr null }, { i32, ptr, ptr } { i32 400, ptr @f, ptr null }, { i32, ptr, ptr } { i32 5, ptr @f, ptr @key }, { i32, ptr, ptr } { i32 65535, ptr @g, ptr null }, { i32, ptr, ptr } { i32 65535, ptr @g, ptr @plain }]
@llvm.global_dtors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 300, ptr @f, ptr null }, { i32, ptr, ptr } { i32 65535, ptr @f, ptr null }]
@llvm.used = appending global [3 x ptr] [ptr @plain, ptr @"?quoted@@3HA", ptr @hidden_away], section "llvm.metadata"
@llvm.compiler.used = appending global [1 x ptr] [ptr @hidden_away], section "llvm.metadata"
@key = linkonce_odr global i32 1, comdat
@plain = global i32 1
@"?quoted@@3HA" = dllexport global i32 1
@exported = dllexport global i32 0
@hidden_away = internal global i32 1
@exported_alias = dllexport alias i32, ptr @exported
define dllexport void @"exported?"() {
  ret void
}
define dllexport void @f() {
  ret void
}
define internal void @g() {
  ret void
}
!llvm.linker.options = !{!0, !1}
!0 = !{!"/DEFAULTLIB:foo.lib"}
!1 = !{!"/x", !"/y:\\22a b\\22"}
''',
}


# What has no bytes gets a section of its own too, with /Gw.
NO_BYTES = '''
@external = global [0 x i8] zeroinitializer, align 1
@structure = global {} zeroinitializer
@constant = constant [0 x i8] zeroinitializer
@internal = internal global [0 x i32] zeroinitializer
@address = global ptr @internal
@thread = thread_local global [0 x i8] zeroinitializer
'''


def many_sections():
    """More sections than the older object format can number."""
    count = 65300
    return "".join(["$v%d = comdat any\n" % i for i in range(count)] +
                   ["@v%d = linkonce_odr global ptr @v%d, comdat\n" % (i, i * 7 % count) for i in range(count)])


def many_relocations():
    """Sections around the 65,535 relocations a section's header can count."""
    return "@x = external global i32\n" + "".join(
        '@t%d = global [%d x ptr] [%s], section "s%d"\n' % (n, n, ", ".join(["ptr @x"] * n), n) for n in (65534, 65535, 65536))


def find_clang():
    for path in (os.environ.get("UCC_CLANG20"), os.path.expanduser("~/llvm20/bin/clang"), shutil.which("clang")):
        if not path or not (os.path.exists(path) or shutil.which(path)):
            continue
        version = subprocess.run([path, "--version"], capture_output=True, text=True, errors="replace").stdout
        found = re.search(r"clang version (\d+)", version)
        if found and int(found.group(1)) >= 20:
            return path
    return None


# String literals and the names clang 20 gives them.
STRINGS = [
    ("i8", "hello", "??_C@_05CJBACGMB@hello?$AA@"),
    ("i8", "Two\n", "??_C@_04LLMCJNFL@Two?6?$AA@"),
    ("i8", "", "??_C@_00CNPNBAHC@?$AA@"),
    ("i8", "a much longer narrow string: more than 32 characters/\\'-$_\t",
     "??_C@_0DM@FMBPCAEI@a?5much?5longer?5narrow?5string?3?5mor@"),
    ("i8", "\xe1\xc1\xfa\x80\x01\xff", "??_C@_06GAMLCJLB@?a?A?z?$IA?$AB?$PP?$AA@"),
    ("i8", "{}()[]%d\0in", "??_C@_0M@FLHJOACL@?$HL?$HN?$CI?$CJ?$FL?$FN?$CFd?$AAin?$AA@"),
    ("i8", "123456789", "??_C@_09PPDLGBLG@123456789?$AA@"),
    ("i16", "wide", "??_C@_19FINJPIIF@?$AAw?$AAi?$AAd?$AAe?$AA?$AA@"),
    ("i16", "", "??_C@_11LOCGONAA@?$AA?$AA@"),
    ("i16", "\u03b1\xe9 z", "??_C@_19NLHNDAMP@?$AD?$LB?$AA?i?$AA?5?$AAz?$AA?$AA@"),
    ("i16", "a much longer wide string, more than thirty-two characters",
     "??_C@_1HG@LJCLNACB@?$AAa?$AA?5?$AAm?$AAu?$AAc?$AAh?$AA?5?$AAl?$AAo?$AAn?$AAg?$AAe?$AAr?$AA?5?$AAw?$AAi?$AAd?$AAe?$AA?5?$AAs?$AAt?$AAr?$AAi?$AAn?$AAg?$AA?0?$AA?5?$AAm?$AAo?$AAr?$AAe?$AA?5@"),
    ("i32", "thirtytwo",
     "??_C@_0CI@IKLKJIJM@t?$AA?$AA?$AAh?$AA?$AA?$AAi?$AA?$AA?$AAr?$AA?$AA?$AAt?$AA?$AA?$AAy?$AA?$AA?$AAt?$AA?$AA?$AAw?$AA?$AA?$AA@"),
]


def string_names(backend, work):
    """Whether each literal is a COMDAT of its own that the linker keeps one of, under clang's name; and what is not one is not."""
    lines = []
    for i, (unit, text, _) in enumerate(STRINGS):
        values = ", ".join("%s %d" % (unit, ord(c)) for c in text + "\0")
        lines.append("@.str.%d = private unnamed_addr constant [%d x %s] [%s], align %d" % (i, len(text) + 1, unit, values, int(unit[1:]) // 8))
    # Not shared: one whose address counts, one more aligned than a literal is, one that is written to.
    others = {"address": 'private constant [2 x i8] c"a\\00", align 1', "aligned": 'private unnamed_addr constant [2 x i8] c"b\\00", align 16',
              "written": 'private unnamed_addr global [2 x i8] c"c\\00", align 1'}
    lines += ["@%s = %s" % item for item in others.items()]
    # A second literal of the same characters is the first one.
    lines.append('@again = private unnamed_addr constant [6 x i8] c"hello\\00", align 1')
    every = [".str.%d" % i for i in range(len(STRINGS))] + list(others) + ["again"]
    lines.append("@all = global [%d x ptr] [%s], align 16" % (len(every), ", ".join("ptr @" + name for name in every)))
    module, made = work / "strings.ll", work / "strings.obj"
    module.write_text(HEADER + "\n".join(lines) + "\n", encoding="utf-8", newline="\n")
    subprocess.run([backend, "object-stubs", "--data-sections", str(module), "-o", str(made)], check=True)
    ANY, ONE = 2, 1  # IMAGE_COMDAT_SELECT_ANY, IMAGE_COMDAT_SELECT_NODUPLICATES
    sections = [s for s in compare_objects.Object(made.read_bytes()).sections[1:] if s.selection]
    got = {s.leader: s.selection for s in sections}
    want = {**{name: ANY for _, _, name in STRINGS}, **{name: ONE for name in others}, "all": ONE}
    for name in sorted(set(got) | set(want)):
        if got.get(name) != want.get(name):
            print("strings: the COMDAT of %s has selection %s, not %s" % (name, got.get(name), want.get(name)))
    named = [symbol for s in sections if s.leader == "all" for _, symbol, _ in sorted(s.relocs)]
    if len(named) != len(every) or named[-1] != named[0] or len(set(named)) != len(every) - 1:
        print("strings: the addresses of the literals are of the symbols %s" % named)
        return False
    return got == want


def main():
    backend, work = sys.argv[1], pathlib.Path(sys.argv[2])
    clang = find_clang()
    if not clang:
        print("SKIPPED: no clang of version 20 or later (set UCC_CLANG20)")
        return 0
    work.mkdir(parents=True, exist_ok=True)
    cases = sorted((REPO / "tests/ir/cases").glob("*.ll"))
    if not cases:
        print("no modules in tests/ir/cases")
        return 1
    if "--all" not in sys.argv:
        cases = cases[::max(1, len(cases) // SAMPLE)]
    modules = [str(path) for path in cases if path.stem not in KNOWN]
    made = dict(MODULES, many_sections=many_sections(), many_relocations=many_relocations())
    for name, text in made.items():
        path = work / (name + ".ll")
        path.write_text(HEADER + text, encoding="utf-8", newline="\n")
        modules.append(str(path))
    results = compare_objects.compare_modules(modules, backend, clang, str(work))
    # The same with a section for every function and variable, /Gy and /Gw. (Not for a module with string literals, which get a
    # name there that LLVM is told by clang's front end: string_names looks at those. Nor with coroutines, whose parts the stubs lack.)
    plain = [str(path) for path in cases if path.stem not in KNOWN and
             not re.search(r"private unnamed_addr constant|@llvm\.coro\.", path.read_text(encoding="utf-8"))]
    no_bytes = work / "no_bytes.ll"
    no_bytes.write_text(HEADER + NO_BYTES, encoding="utf-8", newline="\n")
    plain.append(str(no_bytes))
    results += compare_objects.compare_modules(plain, backend, clang, str(work / "sections"), command="object-stubs --function-sections --data-sections",
                                               clang_flags=("-ffunction-sections", "-fdata-sections"))
    if not string_names(backend, work):
        return 1
    # (A module this LLVM does not compile says nothing about ours.)
    refused = [r for r in results if r[1] == "not compiled by LLVM"]
    if refused:
        print("%d modules LLVM does not compile, such as %s: %s" % (len(refused), refused[0][0], refused[0][2][0]))
    good = compare_objects.report([r for r in results if r[1] != "not compiled by LLVM"])
    return 0 if good and len(refused) * 10 < len(results) else 1


if __name__ == "__main__":
    sys.exit(main())
