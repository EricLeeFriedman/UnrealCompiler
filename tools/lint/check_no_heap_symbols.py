#!/usr/bin/env python3
"""Link-level check: no object file in a static library references the heap.

    python tools/lint/check_no_heap_symbols.py <library.a|.lib> [--nm=<path to nm or llvm-nm>]

Runs nm over the library and fails if any object has an undefined reference to malloc, free,
operator new/delete or a relative. This catches what a source scan cannot: heap use that comes
from a template, a macro or a compiler-generated call. Works on ELF archives and on COFF .lib
files (through llvm-nm, which ships with LLVM).

Exit codes: 0 clean, 1 findings, 77 skipped (no usable nm; ctest treats 77 as "skipped").
"""

import re
import shutil
import subprocess
import sys

# Objects that are allowed to reference the heap, by file name without extensions: the guard's
# own probe (heap_guard.cpp.o with clang/gcc, heap_guard.obj with MSVC).
ALLOWED_OBJECTS = ("heap_guard",)


def object_stem(name):
    """'dir\\heap_guard.obj' and 'libuc_base.a[heap_guard.cpp.o]' both give 'heap_guard'."""
    name = name.replace("\\", "/").rstrip("]")
    name = name.rsplit("/", 1)[-1].rsplit("[", 1)[-1]
    return name.split(".", 1)[0]

HEAP_SYMBOL = re.compile(
    r"^_*(malloc|calloc|realloc|free|aligned_alloc|posix_memalign|memalign|valloc|strdup|"
    r"_aligned_malloc|_aligned_free|_malloc_dbg|_calloc_dbg|_realloc_dbg|_free_dbg|"
    r"_aligned_malloc_dbg|_aligned_free_dbg|_strdup|HeapAlloc|HeapReAlloc|HeapFree)$"
    r"|^_Zn[wa]"        # Itanium: operator new / new[]
    r"|^_Zd[la]"        # Itanium: operator delete / delete[]
    r"|^\?\?[23_]@"     # MSVC: ??2@ new, ??3@ delete
    r"|^\?\?_[UV]@"     # MSVC: ??_U@ new[], ??_V@ delete[]
)


def find_nm(argument):
    candidates = []
    if argument and "NOTFOUND" not in argument:
        candidates.append(argument)
    candidates += ["llvm-nm", "nm"]
    for candidate in candidates:
        path = shutil.which(candidate)
        if path:
            return path
    return None


def main(argv):
    library = None
    nm_argument = None
    for arg in argv[1:]:
        if arg.startswith("--nm="):
            nm_argument = arg[len("--nm="):]
        else:
            library = arg
    if library is None:
        print(__doc__)
        return 2

    nm = find_nm(nm_argument)
    if nm is None:
        print("check_no_heap_symbols: no nm or llvm-nm found; skipped")
        return 77

    result = subprocess.run([nm, "-u", library], capture_output=True, text=True)
    if result.returncode != 0:
        print("check_no_heap_symbols: '%s -u %s' failed; skipped\n%s" % (nm, library, result.stderr))
        return 77

    current_object = "?"
    objects = 0
    symbols = 0
    findings = []
    for line in result.stdout.splitlines():
        line = line.strip()
        if not line:
            continue
        if line.endswith(":"):
            current_object = line[:-1]
            objects += 1
            continue
        symbols += 1
        name = line.split()[-1]
        # Some toolchains prefix imported symbols.
        for prefix in ("__imp_",):
            if name.startswith(prefix):
                name = name[len(prefix):]
        if HEAP_SYMBOL.search(name) and object_stem(current_object) not in ALLOWED_OBJECTS:
            findings.append("%s: references %s" % (current_object, name))

    for finding in findings:
        print(finding)
    print("check_no_heap_symbols: %d objects, %d undefined symbols, %d heap references"
          % (objects, symbols, len(findings)))
    if objects == 0 or symbols == 0:
        print("check_no_heap_symbols: nm printed nothing usable; skipped")
        return 77
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
