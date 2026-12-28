#!/usr/bin/env python3
"""Static check: compiler sources must not name the heap or a heap-backed std type.

    python tools/lint/check_no_heap.py src            # check a tree (exit 1 on findings)
    python tools/lint/check_no_heap.py --self-test    # test the checker itself

The compiler's rule is "no general-purpose heap after startup; arenas only". The runtime guard
(src/base/heap_guard.h) proves it for the code paths the tests exercise; this check covers
every line, including paths no test reaches. It is a text scan, so it is strict by design:
comments and string literals are ignored, everything else that matches is a finding.

To allow one line (for example a third-party call between heap_allow_begin/end), end it with
    // heap-ok: <reason>
Whole files are exempt only via ALLOWED_FILES below.
"""

import os
import re
import sys

SOURCE_EXTENSIONS = (".h", ".hpp", ".c", ".cc", ".cpp", ".inl")

# Files whose job is to touch the heap. Paths are relative to the scanned root, '/' separated.
ALLOWED_FILES = {
    "base/heap_hooks.cpp",  # the operator new / malloc hooks themselves
    "base/heap_guard.cpp",  # probes that allocate once to see whether the hooks are linked
}

# Standard headers whose types allocate. Headers not listed (<atomic>, <mutex>, <algorithm>,
# <cstring>, <type_traits>, <new>, ...) are fine.
BANNED_HEADERS = {
    "any": "std::any allocates",
    "deque": "allocates",
    "filesystem": "std::filesystem::path allocates",
    "format": "std::format allocates",
    "forward_list": "allocates",
    "fstream": "allocates",
    "functional": "std::function allocates",
    "future": "allocates",
    "iostream": "allocates",
    "istream": "allocates",
    "list": "allocates",
    "locale": "allocates",
    "map": "allocates",
    "memory": "smart pointers and allocators",
    "ostream": "allocates",
    "queue": "allocates",
    "regex": "allocates",
    "set": "allocates",
    "sstream": "allocates",
    "stack": "allocates",
    "stdexcept": "exceptions are off",
    "string": "std::string allocates; use uc::Str and arenas",
    "thread": "std::thread allocates; use the OS thread API at startup",
    "unordered_map": "allocates; use uc::HashMap",
    "unordered_set": "allocates; use uc::HashMap or uc::HashIndex",
    "valarray": "allocates",
    "vector": "allocates; use uc::Array",
}

# (regex, message). Applied to code with comments and literals removed.
BANNED_PATTERNS = [
    (re.compile(r"\b(?:std\s*::\s*)?(malloc|calloc|realloc|aligned_alloc|posix_memalign|strdup|_strdup|"
                r"_aligned_malloc|_malloca|alloca|_alloca)\s*\("),
     "calls {0}(); allocate from an arena"),
    (re.compile(r"\b(?:std\s*::\s*)?free\s*\("), "calls free(); arenas are reset, never freed"),
    (re.compile(r"\b(HeapAlloc|HeapReAlloc|LocalAlloc|GlobalAlloc|CoTaskMemAlloc)\s*\("),
     "calls {0}(); allocate from an arena"),
    (re.compile(r"\bstd\s*::\s*(make_unique|make_shared|allocate_shared|unique_ptr|shared_ptr|weak_ptr|"
                r"allocator|function|string|wstring|vector|map|set|unordered_map|unordered_set|deque|list|"
                r"any|thread|jthread|async|stringstream|ostringstream|to_string)\b"),
     "uses std::{0}, which allocates"),
    (re.compile(r"\b(stable_sort|stable_partition|inplace_merge)\s*\("),
     "calls std::{0}(), which allocates a buffer; use std::sort with the position as the last key"),
    (re.compile(r"\bdelete\b(?!\s*;)(?!\s*\))"), "uses delete; arenas are reset, never freed"),
    (re.compile(r"\b(throw|try|catch|dynamic_cast|typeid)\b"), "uses {0}; exceptions and RTTI are off"),
]

# `new` needs care: placement new ("new (ptr) T") does not touch the heap, so it is not this
# check's business (check_plain_data.py rejects it); heap new is.
NEW_EXPRESSION = re.compile(r"\bnew\b")
PLACEMENT_NEW = re.compile(r"\bnew\s*\(")
INCLUDE = re.compile(r'^\s*#\s*include\s*[<"]([^>"]+)[>"]')
CHAR_PREFIX = re.compile(r"(?:^|[^\w])(?:u8|[LuU])$")
SUPPRESSION = re.compile(r"//\s*heap-ok:\s*\S")


def strip_comments_and_literals(text):
    """Replaces comments, string literals and char literals with spaces, keeping line breaks
    and keeping #include targets (which look like string literals) intact."""
    out = []
    i = 0
    n = len(text)
    line_start = True
    in_include = False
    while i < n:
        c = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if c == "\n":
            out.append(c)
            i += 1
            line_start = True
            in_include = False
            continue
        if line_start and not c.isspace():
            line_start = False
            in_include = INCLUDE.match(text, i) is not None
        if c == "/" and nxt == "/":
            while i < n and text[i] != "\n":
                i += 1
            continue
        if c == "/" and nxt == "*":
            end = text.find("*/", i + 2)
            end = n if end < 0 else end + 2
            out.append("".join("\n" if ch == "\n" else " " for ch in text[i:end]))
            i = end
            continue
        if c == "R" and nxt == '"' and (i == 0 or not (text[i - 1].isalnum() or text[i - 1] == "_")):
            open_paren = text.find("(", i + 2)
            if open_paren >= 0:
                delimiter = text[i + 2:open_paren]
                end = text.find(")" + delimiter + '"', open_paren)
                end = n if end < 0 else end + len(delimiter) + 2
                out.append("".join("\n" if ch == "\n" else " " for ch in text[i:end]))
                i = end
                continue
        if c == '"' and not in_include:
            j = i + 1
            while j < n and text[j] != '"' and text[j] != "\n":
                j += 2 if text[j] == "\\" else 1
            out.append('""')
            i = j + 1 if j < n and text[j] == '"' else j  # an unclosed literal keeps its line break
            continue
        # A quote after a letter or digit is a digit separator (1'000), unless the letters are a
        # character literal's encoding prefix (L'x', u'x', U'x', u8'x').
        if c == "'" and not (i > 0 and text[i - 1].isalnum() and not CHAR_PREFIX.search(text, max(0, i - 4), i)):
            j = i + 1
            while j < n and text[j] != "'" and text[j] != "\n":
                j += 2 if text[j] == "\\" else 1
            out.append("' '")
            i = j + 1 if j < n and text[j] == "'" else j
            continue
        out.append(c)
        i += 1
    return "".join(out)


def check_text(text, relative_path):
    """Returns a list of (line_number, message)."""
    findings = []
    raw_lines = text.split("\n")
    code_lines = strip_comments_and_literals(text).split("\n")
    for number, (raw, code) in enumerate(zip(raw_lines, code_lines), start=1):
        if SUPPRESSION.search(raw):
            continue
        include = INCLUDE.match(code)
        if include:
            header = include.group(1)
            if header in BANNED_HEADERS:
                findings.append((number, "includes <%s>: %s" % (header, BANNED_HEADERS[header])))
            continue
        for pattern, message in BANNED_PATTERNS:
            for match in pattern.finditer(code):
                name = match.group(1) if match.groups() else ""
                if name == "delete" or "uses delete" in message:
                    # "= delete" (deleted functions) and "operator delete" declarations are fine.
                    before = code[:match.start()].rstrip()
                    if before.endswith("=") or before.endswith("operator"):
                        continue
                findings.append((number, message.format(name)))
        for match in NEW_EXPRESSION.finditer(code):
            before = code[:match.start()].rstrip()
            if before.endswith("operator"):
                findings.append((number, "names operator new; only base/heap_hooks.cpp may"))
            elif not PLACEMENT_NEW.match(code, match.start()):
                findings.append((number, "uses heap new; allocate from an arena"))
    return findings


def check_tree(root):
    findings = []
    checked = 0
    for directory, subdirs, files in os.walk(root):
        subdirs.sort()
        for name in sorted(files):
            if not name.endswith(SOURCE_EXTENSIONS):
                continue
            path = os.path.join(directory, name)
            relative = os.path.relpath(path, root).replace(os.sep, "/")
            if relative in ALLOWED_FILES:
                continue
            checked += 1
            with open(path, encoding="utf-8", errors="replace") as handle:
                for line, message in check_text(handle.read(), relative):
                    findings.append("%s:%d: %s" % (path, line, message))
    return checked, findings


SELF_TEST_BAD = [
    ("#include <vector>", "includes <vector>"),
    ('#include <string>', "includes <string>"),
    ("  #  include <unordered_map>", "includes <unordered_map>"),
    ("void* p = malloc(16);", "calls malloc()"),
    ("void* p = std::malloc(16);", "calls malloc()"),
    ("p = (char*)realloc(p, n);", "calls realloc()"),
    ("free(p);", "calls free()"),
    ("std::free (p);", "calls free()"),
    ("auto* t = new Token;", "uses heap new"),
    ("auto* t = new Token[n];", "uses heap new"),
    ("return new(std::nothrow) Token;", None),  # placement syntax: indistinguishable, allowed
    ("delete t;", "uses delete"),
    ("delete[] t;", "uses delete"),
    ("std::vector<int> v;", "uses std::vector"),
    ("std :: string s;", "uses std::string"),
    ("auto p = std::make_unique<Foo>();", "uses std::make_unique"),
    ("std::function<void()> f;", "uses std::function"),
    ("void* operator new(size_t n);", "names operator new"),
    ("throw 1;", "uses throw"),
    ("HeapAlloc(GetProcessHeap(), 0, 16);", "calls HeapAlloc()"),
    ("char* s = _strdup(x);", "calls _strdup()"),
    ("int* a = (int*)alloca(n);", "calls alloca()"),
    ("std::stable_sort(a, b, less);", "calls std::stable_sort()"),
]

SELF_TEST_GOOD = [
    "#include <atomic>",
    "#include <cstring>",
    '#include "base/arena.h"',
    "// we never call malloc(16) or new Foo here",
    "/* std::vector<int> is banned */",
    'fatal("do not call malloc() or free() or new");',
    "Arena(const Arena&) = delete;",
    "Arena& operator=(const Arena&) = delete;",
    "T* t = new (memory) T;",
    "T* t = ::new (static_cast<void*>(memory)) T{};",
    "void arena_free_list(); int freedom(int); x.free_count = 0;",
    "bool renewed = is_new_line(c); int newline = 0; int brand_new = 1;",
    "char c = 'n'; char q = '\\''; const char* s = \"throw \\\" new\";",
    "void* p = third_party_alloc();  // heap-ok: vendor API, inside heap_allow_begin/end",
    "u64 big = 1'000'000; int deleted = 0;",
    "std::atomic<u64> counter; std::memcpy(a, b, n); std::is_trivially_copyable_v<T>",
    "auto s = R\"(new delete malloc( )\";",
    "delete_node(tree); undelete(x);",
    "if (c == L'\\\\' || c == L'/') n = u8'\\''; // L'\\\\' once ate the rest of the line, and its line break",
]


def self_test():
    failures = []
    for source, expected in SELF_TEST_BAD:
        found = check_text(source, "self_test.cpp")
        if expected is None:
            if found:
                failures.append("should be allowed but was flagged: %r -> %r" % (source, found))
        elif not any(expected in message for _, message in found):
            failures.append("should be flagged with %r: %r -> %r" % (expected, source, found))
    for source in SELF_TEST_GOOD:
        found = check_text(source, "self_test.cpp")
        if found:
            failures.append("should be clean but was flagged: %r -> %r" % (source, found))
    # A multi-line block comment must not shift line numbers.
    found = check_text("/* a\n b\n*/\nint x;\nvoid* p = malloc(1);\n", "self_test.cpp")
    if [line for line, _ in found] != [5]:
        failures.append("line numbers after a block comment are wrong: %r" % (found,))
    for failure in failures:
        print("SELF-TEST FAIL:", failure)
    print("self-test: %d cases, %d failed" % (len(SELF_TEST_BAD) + len(SELF_TEST_GOOD) + 1, len(failures)))
    return 1 if failures else 0


def main(argv):
    if len(argv) == 2 and argv[1] == "--self-test":
        return self_test()
    if len(argv) != 2:
        print(__doc__)
        return 2
    root = argv[1]
    if not os.path.isdir(root):
        print("not a directory:", root)
        return 2
    checked, findings = check_tree(root)
    for finding in findings:
        print(finding)
    print("check_no_heap: %d files checked, %d findings" % (checked, len(findings)))
    if checked == 0:
        print("check_no_heap: nothing was checked; wrong path?")
        return 2
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
