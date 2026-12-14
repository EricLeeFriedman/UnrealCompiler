#!/usr/bin/env python3
r"""Compares the statements and expressions our parser builds with clang's, on the quick benchmark's compiles.

    python tools/parse/compare_bodies.py --ucc-parse build/tests/parse/Release/ucc-parse.exe
        --quick-cache bench-results/quick-cache/ucc [--only NAME] [--reuse-clang] [--show N]

Run tools/parse/compare_with_clang.py first: this uses the job files it leaves in --work.

Each compile is given to `clang-cl -fsyntax-only -Xclang -ast-dump`. The compile uses its
precompiled header, and clang dumps only what is not in it: the translation unit's own code,
which is what this checks. For every function body there that is not inside another function
and was written, not instantiated, the dump is reduced to one line: the statements, operators
and literals in the order they are written. `ucc-parse --bodies` writes the same line from our
tree, and the two are compared, function by function from the end of the translation unit
backwards (the end is where both certainly are at the same place).

What is left out of a line, because clang's tree only has it after type checking or has it in
another shape: names, calls, member access, subscripts, parentheses, constructor initializers
and the inside of types. A body with operands clang put in another order than they are written
(a != b made from operator==, an atomic builtin) is not compared.
"""
import argparse
import concurrent.futures
import difflib
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "pp"))
import clang_args  # noqa: E402
from compare_with_clang import DATE, SOURCE_DATE_EPOCH, TIME, split_job  # noqa: E402

FUNCTIONS = {"FunctionDecl", "CXXMethodDecl", "CXXConstructorDecl", "CXXDestructorDecl", "CXXConversionDecl"}
STATEMENTS = {
    "CompoundStmt": "Compound", "IfStmt": "If", "SwitchStmt": "Switch", "WhileStmt": "While", "DoStmt": "Do", "ForStmt": "For",
    "ReturnStmt": "Return", "CoreturnStmt": "CoReturn", "BreakStmt": "Break", "ContinueStmt": "Continue", "GotoStmt": "Goto",
    "IndirectGotoStmt": "Goto", "LabelStmt": "Label", "CaseStmt": "Case", "DefaultStmt": "Default", "NullStmt": "Null",
    "CXXTryStmt": "Try", "SEHTryStmt": "SehTry", "SEHExceptStmt": "SehExcept", "SEHFinallyStmt": "SehFinally",
    "SEHLeaveStmt": "SehLeave", "MSAsmStmt": "Asm", "GCCAsmStmt": "Asm",
    "IntegerLiteral": "Number", "FloatingLiteral": "Number", "ImaginaryLiteral": "Number", "FixedPointLiteral": "Number",
    "CharacterLiteral": "Char", "StringLiteral": "String", "CXXBoolLiteralExpr": "Bool", "CXXNullPtrLiteralExpr": "Nullptr",
    "GNUNullExpr": "Nullptr", "ConditionalOperator": "Cond", "BinaryConditionalOperator": "Cond", "CStyleCastExpr": "CCast",
    "CXXStaticCastExpr": "NamedCast", "CXXDynamicCastExpr": "NamedCast", "CXXConstCastExpr": "NamedCast",
    "CXXReinterpretCastExpr": "NamedCast", "CXXNewExpr": "New", "CXXDeleteExpr": "Delete", "SizeOfPackExpr": "SizeofPack",
    "CXXNoexceptExpr": "Noexcept", "CXXTypeidExpr": "Typeid", "CXXUuidofExpr": "Typeid", "TypeTraitExpr": "TypeTrait",
    "ArrayTypeTraitExpr": "TypeTrait", "ExpressionTraitExpr": "TypeTrait", "CXXThrowExpr": "Throw", "CXXFoldExpr": "Fold",
    "StmtExpr": "StmtExpr",
}
ASSIGNMENTS = {"=", "+=", "-=", "*=", "/=", "%=", "<<=", ">>=", "&=", "^=", "|="}
SKIPPED = {"RequiresExpr", "ConceptSpecializationExpr", "CXXDefaultArgExpr", "CXXDefaultInitExpr", "FullComment"}
LITERALS = {"IntegerLiteral", "FloatingLiteral", "CharacterLiteral", "StringLiteral"}
QUOTED = re.compile(r"'([^']*)'")
FIXITY = re.compile(r" (prefix|postfix) '([^']+)'")


class Node:
    __slots__ = ("kind", "text", "children")

    def __init__(self, kind, text):
        self.kind = kind
        self.text = text
        self.children = []


def split_line(line):
    """(depth, text) of a line of clang's dump: two columns of line drawing for each level."""
    at = 0
    while at < len(line) and line[at] in " |`-":
        at += 1
    return at // 2, line[at:].rstrip()


def read_tree(rows):
    """A function's lines, as (depth, text), made into a tree."""
    root = Node(rows[0][1].split(" ", 1)[0], rows[0][1])
    base = rows[0][0]
    stack = [root]
    for depth, text in rows[1:]:
        node = Node(text.split(" ", 1)[0], text)
        del stack[depth - base:]
        stack[-1].children.append(node)
        stack.append(node)
    return root


def operator_of(text):
    """The operator a BinaryOperator or CXXOperatorCallExpr line names: the last quoted word that is one."""
    for word in reversed(QUOTED.findall(text)):
        if word and not (word[0].isalnum() or word[0] in "_<" and len(word) > 3):
            return word
    return "?"


def first_literal(node):
    stack = [node]
    while stack:
        n = stack.pop()
        if n.kind in LITERALS:
            return STATEMENTS[n.kind]
        stack.extend(reversed(n.children))
    return "Number"


def is_declaration(kind):
    return kind.endswith("Decl") or kind.endswith("Attr")


def is_code(kind):
    return kind.endswith(("Stmt", "Expr", "Operator", "Literal")) or kind in ("ExprWithCleanups", "word")


TYPE = re.compile(r"^\w+ 0x[0-9a-f]+ <.*?> '([^']*)'(?::'([^']*)')?( lvalue| xvalue)?")
# The words that stand for an expression: tools/sema/compare_types.py compares their types.
EXPRESSIONS = {"Number", "Char", "String", "Bool", "Nullptr", "Cond", "CCast", "NamedCast", "New", "Delete", "SizeofPack", "Noexcept",
               "Typeid", "TypeTrait", "Throw"}


def type_note(text):
    """"@" and the type on an expression's line (without its sugar at the top, where clang gives
    that), spaces as "~", then "#L" for an lvalue and "#X" for an xvalue. "@*" if the line has
    no type that can be compared: a dependent one, a placeholder."""
    m = TYPE.match(text)
    if not m:
        return "@*"
    name = m.group(2) or m.group(1)
    if not name or name.startswith("<"):
        return "@*"
    return "@" + name.replace(" ", "~") + {None: "", " lvalue": "#L", " xvalue": "#X"}[m.group(3)]


def callee_text(node):
    """The line of the declaration a callee names: under the conversions clang wraps it in."""
    while node.kind != "DeclRefExpr" and node.children:
        node = node.children[0]
    return node.text


def call_note(call, arguments):
    """"Call@(" and the type each argument of a call has once it is converted for its parameter
    (the type on the argument's own line: clang wraps the argument in the conversion), ";" between
    them, ")". An argument whose type cannot be compared is "*"; default arguments are left out.
    "Call@*" for a call clang has not resolved: one that depends on a template's parameters."""
    if type_note(call.text) == "@*":
        return "Call@*"
    names = []
    for argument in arguments:
        if argument.kind == "CXXDefaultArgExpr":
            break
        m = TYPE.match(argument.text)
        name = (m.group(2) or m.group(1)) if m else ""
        # A type with a character in it ("A<'x'>") ends early at the quote: not compared.
        cut_short = name.count("<") != name.count(">") or name.count("(") != name.count(")")
        names.append("*" if not name or name.startswith("<") or cut_short else name.replace(" ", "~"))
    return "Call@(" + ";".join(names) + ")"


PASSED_THROUGH = {"ExprWithCleanups", "ImplicitCastExpr", "MaterializeTemporaryExpr", "CXXBindTemporaryExpr", "CXXFunctionalCastExpr",
                  "ConstantExpr"}
UNRESOLVED = {"ParenListExpr", "CXXUnresolvedConstructExpr", "CXXDependentScopeMemberExpr", "UnresolvedLookupExpr"}


def split_top(text, separator):
    """`text` split at the separators that are not inside brackets."""
    parts, depth, start = [], 0, 0
    for at, ch in enumerate(text):
        if ch in "<([":
            depth += 1
        elif ch in ">)]":
            depth -= 1
        elif ch == separator and depth == 0:
            parts.append(text[start:at])
            start = at + 1
    parts.append(text[start:])
    return [part.strip() for part in parts if part.strip()]


def constructor_signature(text):
    """The parameter types of the constructor a CXXConstructExpr line names: "(" and the types,
    ";" between them, ")". "*" if the line names none."""
    signature = next((q for q in reversed(QUOTED.findall(text)) if q.startswith("void (")), None)
    if signature is None:
        return "*"
    depth = 0
    end = 5
    for end in range(5, len(signature)):
        depth += (signature[end] == "(") - (signature[end] == ")")
        if depth == 0:
            break
    return "(" + ";".join(part.replace(" ", "~") for part in split_top(signature[6:end], ",")) + ")"


def constructor_note(variable):
    """For a VarDecl: "(" and the parameter types of the constructor that initializes it, ";"
    between them, ")"; "-" if no constructor does; "*" if clang has not resolved it (in a
    template)."""
    expression = next((c for c in variable.children if is_code(c.kind)), None)
    while expression is not None:
        if expression.kind in UNRESOLVED or type_note(expression.text) == "@*":
            return "*"
        if expression.kind in ("CXXConstructExpr", "CXXTemporaryObjectExpr") and " elidable" not in expression.text:
            return constructor_signature(expression.text)
        if expression.kind not in PASSED_THROUGH and " elidable" not in expression.text:
            return "-"
        expression = next((c for c in expression.children if is_code(c.kind)), None)
    return "-"


def walk(root, out, types=False):
    """Appends the words of a statement or expression. Returns False if it cannot be compared.

    With `types`, a word that stands for an expression is followed by type_note of its line."""
    comparable = True
    note = type_note if types else (lambda text: "")
    stack = [root]
    while stack:
        n = stack.pop()
        kind = n.kind
        if kind == "word":  # a word put on the stack to come out in its place
            out.append(n.text)
            continue
        if kind in SKIPPED or not is_code(kind):
            continue  # a declaration, or what a type or a template argument is made of
        children = n.children
        word = STATEMENTS.get(kind)
        if word:
            out.append(word + note(n.text) if word in EXPRESSIONS else word)
            if types and kind == "CXXNewExpr":
                # The object it makes: by a constructor, if it is of class type.
                made = next((c for c in children if c.kind == "CXXConstructExpr"), None)
                if made is not None:
                    out.append("Make@" + constructor_signature(made.text))
        elif types and kind == "CXXTemporaryObjectExpr":
            out.append("Make@" + constructor_signature(n.text))
        elif types and kind == "CXXFunctionalCastExpr":
            # "T(a)": a constructor's call if that is what converts a to T.
            made = children[0] if children else None
            while made is not None and made.kind in ("CXXBindTemporaryExpr", "ImplicitCastExpr", "MaterializeTemporaryExpr"):
                made = made.children[0] if made.children else None
            if made is not None and made.kind == "CXXConstructExpr" and " elidable" not in made.text:
                out.append("Make@" + constructor_signature(made.text))
        elif kind == "CXXThisExpr":
            if " implicit" not in n.text:
                out.append("This" + note(n.text))
        elif kind == "PredefinedExpr":
            out.append("String" + note(n.text))
            continue
        elif kind == "UserDefinedLiteral":
            out.append(first_literal(n) + note(n.text))
            continue
        elif kind == "UnaryOperator":
            m = FIXITY.search(n.text)
            if m:
                out.append(("Postfix:" if m.group(1) == "postfix" else "Unary:") + m.group(2) + note(n.text))
        elif kind == "AddrLabelExpr":
            out.append("Unary:&&" + note(n.text))
        elif kind in ("BinaryOperator", "CompoundAssignOperator"):
            op = operator_of(n.text)
            out.append(("Assign:" if op in ASSIGNMENTS else "Binary:") + op + note(n.text))
        elif types and kind == "CallExpr":
            out.append(call_note(n, children[1:]))
        elif types and kind == "CXXMemberCallExpr":
            # Not the call of a conversion function, which nothing in the source stands for.
            callee = children[0].text if children else ""
            if not re.search(r"(\.|->)operator [A-Za-z_]", callee):
                out.append(call_note(n, children[1:]))
        elif kind == "CXXOperatorCallExpr":
            op = operator_of(n.text)
            operands = children[1:]
            if op == "()" and types:
                out.append(call_note(n, children[2:]))
            # The function called, as a call's is noted: "$(a;b)" after the word. A member
            # function's parameters are the operands after the first, which is its object.
            called = ""
            if types and children:
                member = "CXXMethod" in callee_text(children[0])
                called = "$" + call_note(n, operands[1:] if member else operands)[len("Call@"):]
            if op in ("()", "[]", "->"):
                pass
            elif op in ("++", "--"):
                out.append(("Postfix:" if len(operands) == 2 else "Unary:") + op + note(n.text) + called)
                operands = operands[:1]  # a postfix one has a made-up second operand
            elif len(operands) == 1:
                out.append("Unary:" + op + note(n.text) + called)
            elif op in ASSIGNMENTS:
                out.append("Assign:" + op + note(n.text) + called)
            else:
                out.append("Binary:" + op + note(n.text) + called)
            children = operands
        elif kind in ("CXXRewrittenBinaryOperator", "AtomicExpr"):
            comparable = False  # clang has the operands in another order than they are written
        elif kind == "UnaryExprOrTypeTraitExpr":
            if " sizeof" in n.text:
                out.append("Sizeof" + note(n.text))
            elif "alignof" in n.text:
                out.append("Alignof" + note(n.text))
        elif kind == "LambdaExpr":
            out.append("Lambda")
            children = [c for c in children[-1:] if c.kind == "CompoundStmt"]
        elif kind == "DeclStmt":
            out.append("DeclStmt" + ("@" + "|".join(constructor_note(c) for c in children if c.kind == "VarDecl") if types else ""))
            # The initializers of the variables it declares.
            children = [g for c in children if c.kind in ("VarDecl", "DecompositionDecl") for g in c.children]
        elif kind == "CXXCatchStmt":
            out.append("Handler")
            if children and children[0].kind == "VarDecl":
                stack.extend(reversed(children[1:]))
                stack.append(Node("word", "DeclStmt"))
                continue
        elif kind == "CXXForRangeStmt":
            out.append("RangeFor")
            # init, range, begin, end, condition, increment, loop variable, body.
            if len(children) == 8:
                stack.append(children[7])
                stack.append(Node("word", "DeclStmt"))
                for c in reversed(children[1].children):
                    if c.kind == "VarDecl":
                        stack.extend(reversed(c.children))
                stack.append(children[0])
                continue
        stack.extend(reversed(children))
    return comparable


def function_name(text):
    """The name on a function declaration's line, as ucc-parse writes it."""
    head = text.split("'", 1)[0].rstrip()
    if " operator" in head:
        return "operator"
    if head.endswith(">"):  # a constructor of a class template is written with its arguments
        depth = 0
        for at in range(len(head) - 1, -1, -1):
            depth += (head[at] == ">") - (head[at] == "<")
            if depth == 0:
                head = head[:at]
                break
    return head.split()[-1] if head.split() else "?"


CLASS_NAME = re.compile(r" (?:struct|class|union) ([A-Za-z_][A-Za-z_0-9]*)")


def argument_text(text):
    """A "TemplateArgument" line as one argument of a specialization's name: a type without its
    sugar, a number, or "*" for what is not compared."""
    quoted = QUOTED.findall(text)
    if text.startswith("TemplateArgument type") and quoted:
        return quoted[-1].replace(" ", "~")
    if text.startswith("TemplateArgument integral") and quoted:
        value = {"true": "1", "false": "0"}.get(quoted[0], quoted[0])
        return value if value.lstrip("-").isdigit() else "*"
    return "*"


def body_of(rows, result, types=False, specialization="-"):
    n = read_tree(rows)
    body = [c for c in n.children if c.kind in ("CompoundStmt", "CXXTryStmt")]
    defaulted = " default" in n.text.rsplit("'", 1)[-1]  # "= default" has a body clang made
    if body and not defaulted and " implicit " not in n.text.split("'", 1)[0]:
        words = []
        ok = walk(body[0], words, types)
        name = function_name(n.text)
        if "_instantiation" in n.text:
            # A template's body in an instance: named with the function's type there.
            quoted = QUOTED.findall(n.text)
            # The function's own template arguments are the first lines under it.
            own = []
            for child in n.children:
                if child.kind != "TemplateArgument":
                    continue
                if child.text.startswith("TemplateArgument pack"):
                    own.extend(argument_text(element.text) for element in child.children if element.kind == "TemplateArgument")
                else:
                    own.append(argument_text(child.text))
            own_text = "<" + ";".join(own) + ">" if own else "-"
            name = "@inst " + (quoted[0] if quoted else "?").replace(" ", "~") + " " + specialization + " " + own_text + " " + name
        result.append((name, words if ok else None))


def bodies_of(lines, types=False):
    """(name, words or None) for each written function body outside other functions, in order.
    With `types`, the words are as walk makes them with it, and the bodies clang instantiated
    from templates are listed too, each named "@inst <the function's type> <name>".

    Reads the dump a line at a time, keeping only one function's lines: a whole dump can be
    gigabytes."""
    result = []
    skip = None  # lines deeper than this are not looked at
    rows = None  # the lines of the function being read
    specs = []   # the class template specializations around the current line: [depth, name, arguments, depth of a pack]
    rows_spec = "-"
    for line in lines:
        depth, text = split_line(line)
        if not text:
            continue
        if rows is not None:
            if depth > rows[0][0]:
                rows.append((depth, text))
                continue
            body_of(rows, result, types, rows_spec)
            rows = None
        while specs and depth <= specs[-1][0]:
            specs.pop()
        if types and specs and text.startswith("TemplateArgument"):
            # The arguments of the specialization: its direct children, and a pack's own.
            spec = specs[-1]
            if depth == spec[0] + 1:
                spec[3] = depth if text.startswith("TemplateArgument pack") else None
                if spec[3] is None:
                    spec[2].append(argument_text(text))
                continue
            if spec[3] is not None and depth == spec[3] + 1:
                spec[2].append(argument_text(text))
                continue
        if skip is not None:
            if depth > skip:
                continue
            skip = None
        kind = text.split(" ", 1)[0]
        if types and kind in ("ClassTemplateSpecializationDecl", "ClassTemplatePartialSpecializationDecl"):
            m = CLASS_NAME.search(text)
            specs.append([depth, m.group(1) if m else "?", [], None])
        if "_instantiation" in text and not types and (kind in FUNCTIONS or kind == "ClassTemplateSpecializationDecl"):
            skip = depth
        elif kind == "CXXRecordDecl" and " implicit " in text and text.endswith(" definition"):
            skip = depth  # the class of a lambda in a namespace's variable: clang lists it in the namespace too
        elif kind in FUNCTIONS:
            rows = [(depth, text)]
            rows_spec = specs[-1][1] + "<" + ";".join(specs[-1][2]) + ">" if specs else "-"
        elif not is_declaration(kind):
            skip = depth  # a type or an initializer: what a lambda there holds is not listed
    if rows is not None:
        body_of(rows, result, types, rows_spec)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-parse", "--parse-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "parse-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--show", type=int, default=5, help="how many differing bodies to describe")
    parser.add_argument("--pch", action="store_true", help="also the compiles that make the precompiled headers (slow)")
    parser.add_argument("--show-missing", action="store_true", help="name the bodies only one side has")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's lines from an earlier run")
    args = parser.parse_args()

    work = os.path.abspath(args.work)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    jobs = []
    # With --pch, the compiles that make the precompiled headers come first: clang dumps all of
    # such a compile, so the engine's and the library's headers are compared there.
    made = [a for a in capture["setup"] if args.pch and a["exe"].lower().endswith("clang-cl.exe")]
    for index, action in enumerate(made + capture["sample"]):
        if args.only and not any(o in action["args"] or o in (action.get("source") or action.get("desc") or "") for o in args.only):
            continue
        flat = clang_args.flatten(action["args"], action["cwd"])
        source, includes, systems, forced, rest = split_job(flat)
        is_pch = index < len(made)
        name = f"pch{index}_{os.path.basename(source)}" if is_pch else f"{index - len(made):03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "flat": flat, "job_file": os.path.join(work, name + ".job"),
               "ours": os.path.join(work, name + ".ours.txt"), "clang": os.path.join(work, name + ".clang.bodies"), "whole": is_pch}
        if is_pch:
            for arg in rest:
                if arg.startswith("-resource-dir="):
                    systems.insert(0, arg[len("-resource-dir="):] + "\\include")
            predefines = os.path.join(work, name + ".predefines.h")
            empty = os.path.join(work, "empty.cpp")
            open(empty, "w").close()
            listed = subprocess.run([args.clang, empty, *rest, "-E", "-Xclang", "-dM"], cwd=action["cwd"], capture_output=True,
                                    env=dict(os.environ, SOURCE_DATE_EPOCH=SOURCE_DATE_EPOCH))
            if listed.returncode != 0:
                sys.exit(f"clang could not list its predefined macros:\n{listed.stderr.decode(errors='replace')}")
            open(predefines, "wb").write(listed.stdout.replace(b"\r\n", b"\n"))
            with open(job["job_file"], "w", encoding="utf-8", newline="\n") as f:
                f.write(f"cwd {action['cwd']}\nmain {source}\npredefines {predefines}\ndate {DATE}\ntime {TIME}\n")
                f.writelines(f"I {d}\n" for d in includes)
                f.writelines(f"S {d}\n" for d in systems)
                f.writelines(f"FI {d}\n" for d in forced)
        elif not os.path.exists(job["job_file"]):
            sys.exit(f"{job['job_file']} is missing: run compare_with_clang.py first")
        jobs.append(job)
    if not jobs:
        sys.exit("no compiles selected")

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["clang"]):
            return None
        process = subprocess.Popen([args.clang, *job["flat"], "-fsyntax-only", "-Xclang", "-ast-dump", "-fno-color-diagnostics"],
                                   cwd=job["cwd"], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, encoding="utf-8", errors="replace")
        bodies = bodies_of(process.stdout)
        if process.wait() != 0:
            if not job["whole"]:
                return f"clang failed on {job['source']}"
            # clang's dumper crashes part way through some whole compiles: what it wrote
            # before that is still compared.
            open(job["clang"] + ".partial", "w").close()
        elif os.path.exists(job["clang"] + ".partial"):
            os.remove(job["clang"] + ".partial")
        with open(job["clang"], "w", encoding="utf-8", newline="\n") as f:
            for name, words in bodies:
                f.write(name + "\t" + ("?" if words is None else " ".join(words)) + "\n")
        return None

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for error in pool.map(run_clang, jobs):
            if error:
                sys.exit(error)

    list_path = os.path.join(work, "body_jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours']}\n" for job in jobs)
    result = subprocess.run([os.path.abspath(args.ucc_parse), "--jobs", list_path, "--kinds", "--bodies"], capture_output=True)
    if result.returncode not in (0, 1):
        sys.exit(f"ucc-parse failed ({result.returncode}): {result.stderr.decode(errors='replace')[-2000:]}")

    def load(path):
        rows = []
        for line in open(path, encoding="utf-8", errors="replace").read().split("\n")[:-1]:
            name, _, words = line.partition("\t")
            rows.append((name, words.split()))
        return rows

    compared = same = rewritten = only_clang = only_ours = 0
    shown = 0
    stopped_early = 0
    seen = set()
    differing_compiles = 0
    for job in jobs:
        theirs = load(job["clang"])
        ours = load(job["ours"] + ".bodies")
        # clang's list is the end of ours (all of it when the compile has no precompiled header).
        # Bodies that are the same pair up first; between those, bodies pair up by name.
        partial = os.path.exists(job["clang"] + ".partial")
        stopped_early += partial
        if partial:
            ours = ours[:len(theirs) + 500]
        elif not job["whole"]:
            ours = ours[-(len(theirs) + 500):]
        differs = False
        pairs = []
        lonely = []
        exact = difflib.SequenceMatcher(None, [(n, tuple(w)) for n, w in ours], [(n, tuple(w)) for n, w in theirs], autojunk=False)
        for tag, i1, i2, j1, j2 in exact.get_opcodes():
            if tag == "equal":
                pairs.extend(zip(range(i1, i2), range(j1, j2)))
                continue
            named = difflib.SequenceMatcher(None, [n for n, _ in ours[i1:i2]], [n for n, _ in theirs[j1:j2]], autojunk=False)
            for tag2, a1, a2, b1, b2 in named.get_opcodes():
                if tag2 == "equal":
                    pairs.extend(zip(range(i1 + a1, i1 + a2), range(j1 + b1, j1 + b2)))
                else:
                    lonely.extend(("ours", k, ours[k][0]) for k in range(i1 + a1, i1 + a2))
                    lonely.extend(("clang", k, theirs[k][0]) for k in range(j1 + b1, j1 + b2))
        start = min((j for j, _ in pairs), default=len(ours))
        end = max((j for j, _ in pairs), default=0)
        for side, at, name in lonely:
            if side == "ours" and at < start and not job["whole"]:
                continue  # before clang's first: the precompiled header's
            if side == "ours" and at > end and partial:
                continue  # after clang's last
            only_ours += side == "ours"
            only_clang += side == "clang"
            if args.show_missing:
                print(f"{job['source']}: only {side} has {name}")
        for j, i in pairs:
            if theirs[i][1] == ["?"]:
                rewritten += 1
                continue
            compared += 1
            if theirs[i][1] == ours[j][1]:
                same += 1
                continue
            differs = True
            a, b = ours[j][1], theirs[i][1]
            at = next((k for k in range(min(len(a), len(b))) if a[k] != b[k]), min(len(a), len(b)))
            key = (tuple(a[at:at + 4]), tuple(b[at:at + 4]))
            if shown < args.show and key not in seen:  # one of each kind of difference
                seen.add(key)
                shown += 1
                print(f"\n{job['source']}: {ours[j][0]} differs at word {at}")
                print("    ours:  " + " ".join(a[max(0, at - 8):at]) + " >>> " + " ".join(a[at:at + 8]))
                print("    clang: " + " ".join(b[max(0, at - 8):at]) + " >>> " + " ".join(b[at:at + 8]))
        differing_compiles += differs
    print(f"{len(jobs)} compiles, {compared} function bodies compared, {compared - same} differ (in {differing_compiles} compiles), "
          f"{rewritten} not compared for operands clang reordered, {only_clang} only in clang's dump, {only_ours} only in ours")
    if stopped_early:
        print(f"clang's dump stopped early (its dumper crashed) in {stopped_early} compiles: compared up to there")
    return 1 if compared != same or only_clang or only_ours else 0


if __name__ == "__main__":
    sys.exit(main())
