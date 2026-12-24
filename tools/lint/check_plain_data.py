#!/usr/bin/env python3
"""Static check: types are plain data, and nothing runs that the reader cannot see.

    python tools/lint/check_plain_data.py src tests   # check trees (exit 1 on findings)
    python tools/lint/check_plain_data.py --self-test # test the checker itself

The rule (docs/coding-standards.md): no constructors, destructors, default member initializers,
virtuals, placement new or std types that bring their own. A type is valid when zero-filled and
is set up and torn down by explicit functions. The flip side is that a local of such a type is
garbage unless it is initialised, so `Arena a;` must be `Arena a = {};`.

Findings:
  - a constructor, destructor or copy/assignment declaration inside a struct (deleted ones too:
    they make the type non-trivial)
  - a default member initializer (`u32 count = 0;` inside a struct)
  - `virtual`, placement new, std::atomic<T> and other std types with constructors
  - a local variable of a project type (CamelCase name) declared without an initializer

It is a text scan over code with comments and literals removed, so it is strict by design.
UC_ASSERT_PLAIN_DATA (base/core.h) is the compiler-checked half of the same rule.

To allow one line, end it with
    // plain-data-ok: <reason>
The reason must say why the constructor or the missing initializer is required. A local that is
fully written by the very next call may use it to skip a redundant zero fill.
"""

import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_no_heap import SOURCE_EXTENSIONS, strip_comments_and_literals  # noqa: E402

SUPPRESSION = re.compile(r"//\s*plain-data-ok:\s*\S")

# (regex, message). Applied line by line anywhere in a file.
LINE_PATTERNS = [
    (re.compile(r"\bvirtual\b"), "uses virtual; dispatch on data (an enum or a function pointer)"),
    (re.compile(r"(?<!operator)(?<!operator\s)\bnew\s*\("),
     "uses placement new; plain data needs no construction, so push zeroed memory instead"),
    (re.compile(r"::\s*~\s*\w+\s*\("), "defines a destructor; use an explicit shutdown function"),
    (re.compile(r"\bstd\s*::\s*(atomic|atomic_flag)\b"),
     "uses std::{0}, which has a constructor; use a plain field and base/atomic.h"),
    (re.compile(r"\bstd\s*::\s*(mutex|recursive_mutex|shared_mutex|timed_mutex|lock_guard|unique_lock|"
                r"scoped_lock|shared_lock|condition_variable|optional|variant|tuple|pair)\b"),
     "uses std::{0}, which has a constructor or destructor; use plain data and explicit calls"),
]

TEMPLATE_HEAD = re.compile(r"\btemplate\s*<")
TYPE_HEAD = re.compile(r"\b(?:struct|class|union)\s+([A-Za-z_]\w*)")
ANONYMOUS_TYPE_HEAD = re.compile(r"\b(?:struct|class|union)\s*$")
ACCESS_LABEL = re.compile(r"^\s*(?:public|private|protected)\s*:\s*")
BLOCK_KEYWORDS = {"else", "do", "try", "const", "noexcept", "override", "final", "mutable"}
MEMBER_SKIP = re.compile(r"^(?:static|using|typedef|friend|enum|struct|class|union|template|constexpr|"
                         r"static_assert|inline)\b")
LOCAL_DECL = re.compile(r"^(?:const\s+)?((?:\w+\s*::\s*)*[A-Z]\w*(?:\s*<[^;=()]*>)?)\s+([A-Za-z_]\w*)"
                        r"(?:\s*\[[^\]]*\])*$")


def strip_template_heads(statement):
    """Removes `template <...>` prefixes, whose `class T` would look like a type definition."""
    while True:
        match = TEMPLATE_HEAD.search(statement)
        if not match:
            return statement
        depth = 1
        i = match.end()
        while i < len(statement) and depth:
            depth += {"<": 1, ">": -1}.get(statement[i], 0)
            i += 1
        statement = statement[:match.start()] + " " + statement[i:]


def blank_preprocessor(code):
    """Replaces preprocessor lines (with continuations) by blank lines."""
    out = []
    continuing = False
    for line in code.split("\n"):
        directive = continuing or line.lstrip().startswith("#")
        continuing = directive and line.rstrip().endswith("\\")
        out.append("" if directive else line)
    return "\n".join(out)


def brace_kind(statement, scope_kind):
    """Classifies a '{' from the statement text before it: (kind, type_name)."""
    head = strip_template_heads(statement).strip()
    if "(" not in head:
        if re.search(r"\benum\b", head):
            return "enum", None
        if re.search(r"\bnamespace\b", head) or re.match(r'^extern\s*""$', head):
            return "namespace", None
        if "=" not in head:
            named = TYPE_HEAD.search(head)
            if named:
                return "type", named.group(1)
            if ANONYMOUS_TYPE_HEAD.search(head):
                return "type", None
    if head == "":
        return "code", None
    last_word = re.search(r"([A-Za-z_]\w*)$", head)
    if last_word:
        return ("code" if last_word.group(1) in BLOCK_KEYWORDS else "init"), None
    if head[-1] in ")]:}" or (scope_kind != "code" and head[-1] in "*&" and "->" in head):
        return "code", None
    if "->" in head[head.rfind(")") + 1:] and ")" in head:
        return "code", None  # lambda or function with a trailing return type
    return "init", None


def member_findings(statement, type_name, at_body):
    """Findings for one member declaration of struct `type_name`. `at_body` is true when the
    statement is the head of an inline function body."""
    text = statement.strip()
    while ACCESS_LABEL.match(text):
        text = ACCESS_LABEL.sub("", text, count=1)
    if text == "":
        return []
    if type_name:
        name = re.escape(type_name)
        if re.match(r"^(?:(?:explicit|constexpr|inline)\s+)*~\s*%s\s*\(" % name, text):
            return ["declares a destructor; use an explicit shutdown function"]
        if re.match(r"^(?:(?:explicit|constexpr|inline)\s+)*%s\s*\(" % name, text):
            return ["declares a constructor; make the type an aggregate with an explicit init function"]
    if re.search(r"\boperator\s*=\s*\(", text):
        return ["declares operator=; plain data is copied by the compiler's memberwise copy"]
    if at_body or MEMBER_SKIP.match(text):
        return []
    first_paren = text.find("(")
    first_init = min([i for i in (text.find("="), text.find("{")) if i >= 0], default=-1)
    if first_init >= 0 and (first_paren < 0 or first_init < first_paren) and "operator" not in text:
        return ["has a default member initializer; zero is the default, anything else is set by an init function"]
    return []


def local_findings(statement):
    text = statement.strip()
    match = LOCAL_DECL.match(text)
    if not match:
        return []
    type_name = match.group(1)
    if re.match(r"^std\s*::", type_name) or not re.search(r"[a-z]", type_name.split("::")[-1]):
        return []  # std types are not ours; ALL_CAPS names are OS types and macros
    return ["local '%s %s' is uninitialised; write '%s %s = {};'" %
            (type_name, match.group(2), type_name, match.group(2))]


def check_text(text, relative_path):
    """Returns a list of (line_number, message)."""
    del relative_path
    raw_lines = text.split("\n")
    code = blank_preprocessor(strip_comments_and_literals(text))
    findings = []

    for number, line in enumerate(code.split("\n"), start=1):
        for pattern, message in LINE_PATTERNS:
            match = pattern.search(line)
            if match:
                findings.append((number, message.format(match.group(1) if match.groups() else "")))

    # Scope walk. Each stack entry: [kind, type_name, saved_statement, saved_paren_depth].
    stack = [["namespace", None, "", 0]]
    statement = ""
    parens = 0
    line = 1
    for c in code:
        kind = stack[-1][0]
        if c == "\n":
            line += 1
            statement += " "
        elif c == "(":
            parens += 1
            statement += c
        elif c == ")":
            parens = max(0, parens - 1)
            statement += c
        elif c == "{":
            new_kind, name = brace_kind(statement, kind)
            if kind == "type" and new_kind == "code":
                findings.extend((line, m) for m in member_findings(statement, stack[-1][1], True))
            stack.append([new_kind, name, statement, parens])
            statement = ""
            parens = 0
        elif c == "}":
            if len(stack) > 1:
                popped = stack.pop()
                parens = popped[3]
                statement = popped[2] + "{}" if popped[0] == "init" or parens else ""
        elif c == ";" and parens == 0:
            if kind == "type":
                findings.extend((line, m) for m in member_findings(statement, stack[-1][1], False))
            elif kind == "code":
                findings.extend((line, m) for m in local_findings(statement))
            statement = ""
        else:
            statement += c

    return sorted((n, m) for n, m in set(findings)
                  if not (0 < n <= len(raw_lines) and SUPPRESSION.search(raw_lines[n - 1])))


# Folders that hold Unreal code, not ours: a benchmark of Unreal's containers, virtual calls and delegates
# is written with them. The marker file's text says why.
OTHER_STYLE_MARKER = "UNREAL_STYLE.txt"


def check_tree(root):
    findings = []
    checked = 0
    for directory, subdirs, files in os.walk(root):
        if OTHER_STYLE_MARKER in files:
            del subdirs[:]
            continue
        subdirs.sort()
        for name in sorted(files):
            if not name.endswith(SOURCE_EXTENSIONS):
                continue
            path = os.path.join(directory, name)
            checked += 1
            with open(path, encoding="utf-8", errors="replace") as handle:
                relative = os.path.relpath(path, root).replace(os.sep, "/")
                for line, message in check_text(handle.read(), relative):
                    findings.append("%s:%d: %s" % (path, line, message))
    return checked, findings


SELF_TEST_BAD = [
    ("struct A {\n    u32 count = 0;\n};", "default member initializer"),
    ("struct A {\n    u32 count{0};\n};", "default member initializer"),
    ("struct A {\n    int fds[2] = {-1, -1};\n};", "default member initializer"),
    ("struct A {\n    enum { Run, Stop } command = Run;\n};", "default member initializer"),
    ("struct A {\n    A();\n};", "declares a constructor"),
    ("struct A {\n    explicit A(u64 seed) : state(seed) {}\n    u64 state;\n};", "declares a constructor"),
    ("struct A {\n    constexpr A() = default;\n};", "declares a constructor"),
    ("struct A {\n    A(const A&) = delete;\n};", "declares a constructor"),
    ("struct A {\n    A& operator=(const A&) = delete;\n};", "declares operator="),
    ("struct A {\n    ~A();\n};", "declares a destructor"),
    ("struct A {\n    ~A() { end(x); }\n    int x;\n};", "declares a destructor"),
    ("template <class T>\nstruct Box {\n   private:\n    T* data = nullptr;\n};", "default member initializer"),
    ("A::~A() { stop(); }", "defines a destructor"),
    ("struct I {\n    virtual void run();\n};", "uses virtual"),
    ("Worker* w = new (&workers[i]) Worker();", "uses placement new"),
    ("std::atomic<u64> compiles;", "uses std::atomic"),
    ("std::mutex lock;", "uses std::mutex"),
    ("void f() {\n    std::lock_guard<std::mutex> guard(m);\n}", "uses std::lock_guard"),
    ("void f() {\n    Arena arena;\n    use(&arena);\n}", "local 'Arena arena' is uninitialised"),
    ("void f() {\n    if (x) {\n        uc::StringTable table;\n    }\n}", "local 'uc::StringTable table' is uninitialised"),
    ("void f() {\n    Array<u32> items;\n}", "local 'Array<u32> items' is uninitialised"),
    ("void f() {\n    HashMap<u32, Id<Tag>> map;\n}", "is uninitialised"),
    ("void f() {\n    Entry entries[4];\n}", "local 'Entry entries' is uninitialised"),
    ("struct A {\n    void go() {\n        Temp temp;\n    }\n};", "local 'Temp temp' is uninitialised"),
    ("void f() {\n    run([&](u32 i) {\n        Str s;\n    });\n}", "local 'Str s' is uninitialised"),
]

SELF_TEST_GOOD = [
    "struct A {\n    u32 count;\n    Arena* arena;\n    int fds[2];\n};",
    "struct A {\n    static constexpr u32 kNone = 0xFFFFFFFFu;\n    using Key = detail::HashKey<K>;\n};",
    "struct A {\n    void init(Arena* backing, u32 expected = 0);\n    T& operator[](u32 i) const { return data[i]; }\n};",
    "struct A {\n    constexpr explicit operator bool() const { return value != 0; }\n"
    "    friend constexpr bool operator==(A a, A b) { return a.value == b.value; }\n};",
    "struct A {\n    struct Pump {\n        void* read;\n    } pumps[2];\n    u32 count;\n};",
    "template <class K> struct HashKey;\ntemplate <> struct HashKey<u32> {\n"
    "    static constexpr u64 bits(u32 k) { return k; }\n};",
    "enum class Status : u16 {\n    Ok = 0,\n    Bad = 1,\n};",
    "namespace uc {\nstatic u64 g_calls;\nconstinit thread_local ThreadArenas t_arenas = {};\nstatic Start g_starts[8];\n}",
    "void f() {\n    Arena arena = {};\n    Temp temp = temp_begin(&arena);\n    Str s = Str{p, n};\n    Array<u32> a = {};\n}",
    "void f() {\n    u32 count;\n    char buffer[64];\n    Slot* slot;\n    const Entry& e = entries[i];\n}",
    "void f() {\n    SYSTEM_INFO info;\n    OVERLAPPED overlapped;\n    sockaddr_un addr;\n    timespec ts;\n}",
    "void f() {\n    static Counter calls;\n    return Result{a, b};\n}",
    "void f() {\n    std::thread threads[8];\n    std::jmp_buf jump;\n}",
    "void f() {\n    RequestHeader header;  // plain-data-ok: os_read fills all 64 bytes or we return\n}",
    "void f() {\n    pollfd fds[2] = {{a, POLLIN, 0}, {b, POLLIN, 0}};\n    for (u32 i = 0; i < n; ++i) g(Pair{i, i});\n}",
    "u64 mask = ~u64{0}; u64 low = x & ~(align - 1); bool renewed = is_new(x);",
    "// struct A { A(); ~A(); u32 x = 0; };  std::atomic<int> y;  Arena a;",
    "#define DECLARE(T) \\\n    T value = T();\nstruct A {\n    u32 x;\n};",
    "std::atomic_ref<T>(*p).store(value);",
    "void* (*volatile allocate)(std::size_t) = [](std::size_t n) { return ::operator new(n); };",
    "struct A {\n    u32 bits : 3;\n    u32 rest : 29;\n};",
]


def self_test():
    failures = []
    for source, expected in SELF_TEST_BAD:
        found = check_text(source, "self_test.cpp")
        if not any(expected in message for _, message in found):
            failures.append("should be flagged with %r: %r -> %r" % (expected, source, found))
    for source in SELF_TEST_GOOD:
        found = check_text(source, "self_test.cpp")
        if found:
            failures.append("should be clean but was flagged: %r -> %r" % (source, found))
    found = check_text("/* a\n b\n*/\nstruct A {\n    u32 x = 1;\n};\n", "self_test.cpp")
    if [line for line, _ in found] != [5]:
        failures.append("line numbers after a block comment are wrong: %r" % (found,))
    for failure in failures:
        print("SELF-TEST FAIL:", failure)
    print("self-test: %d cases, %d failed" % (len(SELF_TEST_BAD) + len(SELF_TEST_GOOD) + 1, len(failures)))
    return 1 if failures else 0


def main(argv):
    if len(argv) == 2 and argv[1] == "--self-test":
        return self_test()
    if len(argv) < 2:
        print(__doc__)
        return 2
    total = 0
    findings = []
    for root in argv[1:]:
        if not os.path.isdir(root):
            print("check_plain_data: not a directory: %s" % root)
            return 2
        checked, found = check_tree(root)
        total += checked
        findings.extend(found)
    for finding in findings:
        print(finding)
    print("check_plain_data: %d files checked, %d findings" % (total, len(findings)))
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
