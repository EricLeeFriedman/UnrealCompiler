#!/usr/bin/env python3
r"""Compares the types our semantic analysis gives expressions with clang's, on the quick benchmark's compiles.

    python tools/sema/compare_types.py --ucc-frontend build/default/tests/sema/Release/ucc-frontend.exe ^
        --quick-cache bench-results/quick-cache/clang [--only NAME] [--reuse-clang] [--show N]

Run tools/sema/compare_layouts.py first: this uses the job files it leaves in --work.

Each compile is given to `clang-cl -fsyntax-only -Xclang -ast-dump`, as tools/parse/compare_bodies.py
does, and every written function body is reduced to the same line of words. Here each word that
stands for an expression (a literal, an operator, a cast, sizeof, new, this) also carries the type
and value category clang gave it; `ucc-frontend --types` writes the same line from our analysis.
Bodies are paired as compare_bodies.py pairs them, and where the words of a pair agree, the
types are compared word by word.

Each expression clang typed falls in one group:

  same             the type and the value category are the same
  same by names    the same once the names clang printed as they were written are looked up.
                   clang's dump takes the typedefs off only the outside of a type: for a
                   "const TCHAR *" it prints that, not "const wchar_t *". Such a name is looked
                   up among the typedefs our analysis found (`ucc-frontend --types` lists them),
                   and a name clang wrote without its namespace is taken for the one we print
                   with it.
  different        neither
  not typed        ours gave no type: what needs overload resolution, a template, a lambda

Expressions whose type depends on a template parameter, where clang has no type either, are
not counted.
"""
import argparse
import collections
import concurrent.futures
import difflib
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "pp"))
sys.path.insert(0, os.path.join(HERE, "..", "parse"))
import clang_args  # noqa: E402
from compare_bodies import bodies_of  # noqa: E402
from compare_with_clang import split_job  # noqa: E402

KEYWORDS = re.compile(r"\b(?:struct|class|union|enum|__interface) ")
TOKENS = re.compile(r"\((?:anonymous|unnamed|lambda)[^()]*\)|[A-Za-z_][A-Za-z_0-9]*|\d+|::|\S")
NAME = re.compile(r"[A-Za-z_]")


POINTER_WORDS = {"__ptr32", "__ptr64", "__sptr", "__uptr", "__unaligned", "__restrict", "typename"}
DECLARATOR = {"*", "&", "&&", "const", "volatile"}


def tokens_of(text):
    """A type's spelling as the words that matter: no class keywords, no spaces, C's "_Bool" as
    "bool" and "(void)" as "()", none of Microsoft's words for a pointer's size."""
    text = KEYWORDS.sub("", text.replace("~", " ")).replace("_Bool", "bool").replace("(void)", "()").replace("std::nullptr_t", "nullptr_t")
    return tuple("(unnamed)" if t[0] == "(" and len(t) > 1 else t for t in TOKENS.findall(text) if t not in POINTER_WORDS)


def balanced_ends(tokens, at):
    """The indexes after `at` where a type that starts at `at` may end: brackets closed, not past a closer or a comma."""
    depth = 0
    for end in range(at, len(tokens)):
        token = tokens[end]
        if token in ("<", "(", "["):
            depth += 1
        elif token in (">", ")", "]"):
            depth -= 1
            if depth < 0:
                return
        elif token == "," and depth == 0:
            return
        if depth == 0:
            yield end + 1


def skip_arguments(tokens, at):
    """At "<": the index after its ">"."""
    depth = 0
    while at < len(tokens):
        depth += (tokens[at] == "<") - (tokens[at] == ">")
        at += 1
        if depth == 0:
            break
    return at


def qualifier_end(tokens, at):
    """If a name with "::" after it starts at `at` ("N::", "A<int>::"), the index after the "::"; else 0."""
    if at >= len(tokens) or not (NAME.match(tokens[at]) or tokens[at] == "(unnamed)"):
        return 0
    end = at + 1
    if end < len(tokens) and tokens[end] == "<":
        end = skip_arguments(tokens, end)
    return end + 1 if end < len(tokens) and tokens[end] == "::" else 0


def same_by_names(theirs, ours, typedefs):
    """Whether clang's spelling is ours once the names it kept as written are looked up."""
    seen = set()
    stack = [(0, 0)]
    while stack:
        i, j = stack.pop()
        if (i, j) in seen:
            continue
        seen.add((i, j))
        if i == len(theirs) and j == len(ours):
            return True
        if i < len(theirs) and j < len(ours) and theirs[i] == ours[j]:
            stack.append((i + 1, j + 1))
        if (0 < i < len(theirs) - 1 and j < len(ours) and theirs[i - 1] in ("<", ",") and theirs[i + 1] in (">", ",") and NAME.match(theirs[i])
                and (ours[j] in ("true", "false") or ours[j].isdigit())):
            # A template argument clang kept as the constant's name, "TLogScope<bMaybeHasAux>": we print its value.
            stack.append((i + 1, j + 1))
        if i < len(theirs):
            # A qualifier clang wrote and we do not have: the typedef's own.
            end = qualifier_end(theirs, i)
            if end:
                stack.append((end, j))
            if theirs[i] == "::":
                stack.append((i + 1, j))
            after = skip_arguments(theirs, i + 1) if i + 1 < len(theirs) and theirs[i + 1] == "<" else i + 1
            for meaning in typedefs.get(theirs[i], ()):
                if meaning == ("*",):
                    # A typedef inside a template: any type.
                    stack.extend((after, end) for end in balanced_ends(ours, j))
                    continue
                if ours[j:j + len(meaning)] == meaning:
                    stack.append((i + 1, j + len(meaning)))
                if "(" in meaning:
                    # A function type's name with a pointer to it: we print "R (*)(P)".
                    at = i + 1
                    while at < len(theirs) and theirs[at] in DECLARATOR:
                        at += 1
                    split = meaning.index("(")
                    whole = meaning[:split] + ("(",) + theirs[i + 1:at] + (")",) + meaning[split:]
                    if at > i + 1 and ours[j:j + len(whole)] == whole:
                        stack.append((at, j + len(whole)))
            if (theirs[i] == "," or (i > 0 and theirs[i - 1] == "<" and j > 0 and ours[j - 1] == "<")) and j < len(ours) and ours[j] == ">":
                # Template arguments clang wrote out that are the parameters' defaults: after
                # the ones we print, or all of them ("TJsonWriter<>").
                depth = 0
                for at in range(i, len(theirs)):
                    depth += (theirs[at] == "<") - (theirs[at] == ">")
                    if depth < 0:
                        stack.append((at, j))
                        break
            if theirs[i] in ("const", "volatile"):
                # "const P" where P is a pointer's name: we print "T *const".
                at = i + 1
                while qualifier_end(theirs, at):
                    at = qualifier_end(theirs, at)
                if at < len(theirs):
                    for meaning in typedefs.get(theirs[at], ()):
                        if meaning == ("*",):
                            stack.extend((at + 1, end + 1) for end in balanced_ends(ours, j) if end < len(ours) and ours[end] == theirs[i])
                            continue
                        end = j + len(meaning)
                        if ours[j:end] == meaning and end < len(ours) and ours[end] == theirs[i]:
                            stack.append((at + 1, end + 1))
        if j < len(ours):
            # A qualifier we print and clang did not write.
            end = qualifier_end(ours, j)
            if end:
                stack.append((i, end))
    return False


def without_top_const(tokens):
    """A type's words without a const at its top: "T *const" and "const A<int *>", not "const T *"."""
    if tokens and tokens[-1] == "const":
        return tokens[:-1]
    if not tokens or tokens[0] != "const":
        return tokens
    is_vector = len(tokens) > 1 and tokens[1] == "__attribute__"  # a GNU vector type's own parentheses
    depth = 0
    for token in tokens:
        if token in ("<", "(", "["):
            if depth == 0 and token != "<" and not is_vector:
                return tokens  # a function or an array: the const is the element's
            depth += 1
        elif token in (">", ")", "]"):
            depth -= 1
        elif depth == 0 and token in ("*", "&", "&&"):
            return tokens  # the const is the pointee's
    return tokens[1:]


def split_note(word):
    """(word, type, category) of "Binary:+@int#L"; the type is None if there is no note."""
    at = word.find("@")
    if at < 0:
        return word, None, ""
    note = word[at + 1:]
    category = ""
    if note.endswith(("#L", "#X")):
        note, category = note[:-2], note[-1]
    return word[:at], note, category


def load(path, instances=False):
    """The bodies of a file of lines: (name, words, (word, type, category) for each, the calls).
    With `instances`, the bodies of template instances instead, which the others leave out:
    their name is "<name> <the function's type>"."""
    rows = []
    for line in open(path, encoding="utf-8", errors="replace").read().split("\n")[:-1]:
        name, _, words = line.partition("\t")
        if name.startswith("@inst ") != instances:
            continue
        if instances:
            _, type_name, specialization, own, short = (name.split(" ", 4) + ["?", "?", "?", "?"])[:5]
            name = short + " " + type_name + " " + specialization + " " + own
        # An operator's word may end in "$" and the function it calls: "$(a;b)", or "$?why".
        split = [w.partition("$") for w in words.split()]
        parts = [(split_note(w), op or None) for w, _, op in split]
        # The calls are compared apart: they are no part of what pairs two bodies up.
        calls = [p[1] for p, _ in parts if p[0] == "Call"]
        makes = [p[1] for p, _ in parts if p[0] == "Make"]
        parts = [(p, op) for p, op in parts if p[0] not in ("Call", "Make")]
        rows.append((name, tuple(p[0] for p, _ in parts), [p for p, _ in parts], calls, makes, [op for _, op in parts]))
    return rows


def load_typedefs(path):
    """A typedef's last name to the spellings of the types typedefs of that name stand for."""
    table = collections.defaultdict(set)
    for line in open(path, encoding="utf-8", errors="replace").read().split("\n")[:-1]:
        name, _, meaning = line.partition("\t")
        name_tokens = tokens_of(name)
        if name_tokens:
            table[name_tokens[-1]].add(tokens_of(meaning))
    return table


def compare_rows(ours, theirs, typedefs):
    """Pairs the bodies of two lists (as load gives them) that have the same words, and compares
    the types word by word. Yields (name, our words, index, verdict, our type, our category,
    clang's type, clang's category) for each expression clang typed, and once for each pair of
    bodies with the verdict "paired"."""
    matcher = difflib.SequenceMatcher(None, [(r[0], r[1]) for r in ours], [(r[0], r[1]) for r in theirs], autojunk=False)
    for block in matcher.get_matching_blocks():
        for k in range(block.size):
            name = ours[block.a + k][0]
            a = ours[block.a + k][2]
            b = theirs[block.b + k][2]
            yield name, a, 0, "paired", None, "", None, ""
            my_ops = ours[block.a + k][5]
            their_ops = theirs[block.b + k][5]
            for at, ((word, mine, my_category), (_, their, their_category)) in enumerate(zip(a, b)):
                # The function an overloaded operator calls, where either side names one.
                my_op, their_op = my_ops[at], their_ops[at]
                if their_op and their_op != "*":
                    if my_op is None or my_op.startswith("?"):
                        verdict = "operator not resolved"
                    else:
                        verdict = "operator same" if same_parameters(my_op, their_op, typedefs) else "operator different"
                    yield name, a, at, verdict, my_op or "?built-in", "", their_op, ""
                elif their_op is None and my_op and not my_op.startswith("?") and their is not None and their != "*":
                    yield name, a, at, "operator different", my_op, "", "(built-in)", ""
                if word == "DeclStmt":
                    # The constructor that initializes each variable declared.
                    if mine is None or their is None:
                        continue
                    my_list, their_list = mine.split("|"), their.split("|")
                    if len(my_list) != len(their_list):
                        continue  # declarations that are not variables on one side
                    for x, y in zip(my_list, their_list):
                        if x in ("*", "") or y in ("*", ""):
                            continue
                        if x.startswith("?"):
                            verdict = "constructor not resolved"
                        elif x == "-" or y == "-":
                            verdict = "constructor same" if x == y else "constructor different"
                        else:
                            x_list = [e for e in x[1:-1].split(";") if e]
                            y_list = [e for e in y[1:-1].split(";") if e]
                            verdict = "constructor same" if len(x_list) == len(y_list) else "constructor different"
                            for e, f in zip(x_list, y_list):
                                e_tokens, f_tokens = tokens_of(e), tokens_of(f)
                                if verdict == "constructor same" and e_tokens != f_tokens and not same_by_names(f_tokens, e_tokens, typedefs):
                                    e_plain, f_plain = without_top_const(e_tokens), without_top_const(f_tokens)
                                    if e_plain != f_plain and not same_by_names(f_plain, e_plain, typedefs):
                                        verdict = "constructor different"
                        yield name, a, at, verdict, x, "", y, ""
                    continue
                if their is None or their == "*" or mine is None:
                    continue
                if mine.startswith("?"):
                    verdict = "not typed"
                else:
                    my_tokens, their_tokens = tokens_of(mine), tokens_of(their)
                    if my_tokens == their_tokens:
                        verdict = "same"
                    elif same_by_names(their_tokens, my_tokens, typedefs):
                        verdict = "same by names"
                    else:
                        verdict = "different"
                    if verdict != "different" and my_category != their_category:
                        verdict = "different category"
                yield name, a, at, verdict, mine, my_category, their, their_category
            # The calls: which function each one means, by the types its parameters give the arguments.
            my_calls = ours[block.a + k][3]
            their_calls = theirs[block.b + k][3]
            if len(my_calls) != len(their_calls):
                if their_calls:
                    yield name, a, 0, "calls not aligned", str(len(my_calls)), "", str(len(their_calls)), ""
                continue
            for at, (mine, their) in enumerate(zip(my_calls, their_calls)):
                if their == "*" or mine == "*":
                    continue
                if mine.startswith("?"):
                    verdict = "call not resolved"
                else:
                    mine_list = [x for x in mine[1:-1].split(";") if x]
                    their_list = [x for x in their[1:-1].split(";") if x]
                    if mine_list and mine_list[-1] == "...":
                        # What an ellipsis takes: only the parameters before it are compared.
                        mine_list.pop()
                        their_list = their_list[:len(mine_list)] if len(their_list) >= len(mine_list) else their_list + ["?"]
                    verdict = "call same" if len(mine_list) == len(their_list) else "call different"
                    for x, y in zip(mine_list, their_list):
                        if y == "*" or verdict == "call different":
                            continue
                        # clang's argument keeps a const at the top that a parameter taken by
                        # value does not have ("(T* const)p"): it does not count.
                        x_tokens, y_tokens = tokens_of(x), tokens_of(y)
                        if x_tokens == y_tokens or same_by_names(y_tokens, x_tokens, typedefs):
                            continue
                        y_plain = without_top_const(y_tokens)
                        x_plain = without_top_const(x_tokens)
                        if x_plain != y_plain and not same_by_names(y_plain, x_plain, typedefs):
                            verdict = "call different"
                yield name, a, at, verdict, mine, "", their, ""
            # The objects made by "T(a)" and "new T(a)": which constructor.
            my_makes = ours[block.a + k][4]
            their_makes = theirs[block.b + k][4]
            if len(my_makes) != len(their_makes):
                continue
            for at, (mine, their) in enumerate(zip(my_makes, their_makes)):
                if their == "*":
                    continue
                verdict = "constructor not resolved" if mine.startswith("?") else "constructor same" if same_parameters(mine, their, typedefs) else "constructor different"
                yield name, a, at, verdict, mine, "", their, ""


LAMBDA_AT = re.compile(r"\(lambda~at~([^()]*?):(\d+)(?::\d+)?\)")


def lambdas_in(text):
    """Where the lambdas a type names are written: (file name, line) of each. Ours has no column."""
    return [(re.split(r"[\/]", path)[-1].lower(), line) for path, line in LAMBDA_AT.findall(text)]


def same_specialization(mine, theirs, typedefs):
    """Whether "Name<a;b>" of ours and of clang's name one class template specialization: the
    same template and arguments, where an argument written "*" is not compared."""
    if mine == "-" or theirs == "-":
        return mine == theirs
    my_name, _, my_arguments = mine.partition("<")
    their_name, _, their_arguments = theirs.partition("<")
    my_list = [x for x in my_arguments[:-1].split(";") if x]
    their_list = [x for x in their_arguments[:-1].split(";") if x]
    if my_name != their_name or len(my_list) != len(their_list):
        return False
    for x, y in zip(my_list, their_list):
        if x == "*" or y == "*" or x == y:
            continue
        if lambdas_in(x) != lambdas_in(y):
            return False  # two lambdas are two types, though both are spelled "(lambda at ...)"
        x_tokens, y_tokens = tokens_of(x), tokens_of(y)
        if x_tokens != y_tokens and not same_by_names(y_tokens, x_tokens, typedefs):
            return False
    return True


def pair_instances(ours, theirs, typedefs):
    """The bodies of template instances that both have: two lists, the same length and in the
    same order, for compare_rows. Two bodies are the same instance if they have the same name
    and words, the functions' types are the same (by names if need be), they are members of the
    same class template specialization or of none, and, for a function template's, the
    template's arguments are the same."""
    by_shape = collections.defaultdict(list)
    for row in theirs:
        short, type_name, specialization, own = (row[0].split(" ") + ["?", "?", "?"])[:4]
        by_shape[(short, row[1])].append((tokens_of(type_name), specialization, own, row))
    mine, clangs = [], []
    for row in ours:
        short, type_name, specialization, own = (row[0].split(" ") + ["?", "?", "?"])[:4]
        my_tokens = tokens_of(type_name)
        candidates = by_shape.get((short, row[1]), [])
        matches = []
        for k, (their_tokens, their_specialization, their_own, their_row) in enumerate(candidates):
            if their_tokens != my_tokens and not same_by_names(their_tokens, my_tokens, typedefs):
                continue
            if not same_specialization(specialization, their_specialization, typedefs) or not same_specialization(own, their_own, typedefs):
                continue
            matches.append(k)
        # (Members of different classes that are not templates, with one name, type and
        # arguments, "Name<const wchar_t*, uint16>" of each of several Fields structs, cannot be
        # told apart here: none of them is paired.)
        if len(matches) != 1 and not (matches and all(candidates[k][3] == candidates[matches[0]][3] for k in matches)):
            continue
        k = matches[0]
        mine.append(row)
        clangs.append((row[0],) + candidates[k][3][1:])
        del candidates[k]
    return mine, clangs


def same_parameters(mine, theirs, typedefs):
    """Whether two lists of parameter types, "(a;b)", are the same, by names if need be."""
    my_list = [x for x in mine[1:-1].split(";") if x]
    their_list = [x for x in theirs[1:-1].split(";") if x]
    if len(my_list) != len(their_list):
        return False
    for x, y in zip(my_list, their_list):
        if y == "*":
            continue  # a type clang's line does not give whole
        x_tokens, y_tokens = tokens_of(x), tokens_of(y)
        if x_tokens != y_tokens and not same_by_names(y_tokens, x_tokens, typedefs):
            # A parameter taken by value may be declared const, which is not part of the
            # function's type. And our spelling keeps a typedef's name where a template
            # argument was written with one: looked up the other way round.
            x_plain, y_plain = without_top_const(x_tokens), without_top_const(y_tokens)
            if x_plain != y_plain and not same_by_names(y_plain, x_plain, typedefs) and not same_by_names(x_plain, y_plain, typedefs):
                return False
    return True


def describe(name, a, at, verdict, mine, my_category, their, their_category):
    if verdict.startswith("call") or verdict.startswith("constructor") or verdict.startswith("operator"):
        return (f"{name}, {'call' if verdict.startswith('call') else 'word'} {at}: {verdict}\n"
                f"    ours:  {mine.replace('~', ' ')}\n"
                f"    clang: {their.replace('~', ' ')}")
    return (f"{name}, word {at}: {verdict}\n"
            "    words: " + " ".join(w for w, _, _ in a[max(0, at - 6):at]) + " >>> " + " ".join(w for w, _, _ in a[at:at + 6]) + "\n"
            f"    ours:  {mine.replace('~', ' ')} {my_category}\n"
            f"    clang: {their.replace('~', ' ')} {their_category}")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--ucc-frontend", "--sema-dump", required=True)
    parser.add_argument("--clang", default=r"C:\Program Files\LLVM\bin\clang-cl.exe")
    parser.add_argument("--quick-cache", required=True)
    parser.add_argument("--work", default=os.path.join("bench-results", "sema-compare"))
    parser.add_argument("--only", action="append", default=[])
    parser.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 4) // 2))
    parser.add_argument("--show", type=int, default=5, help="how many of each kind of difference to describe")
    parser.add_argument("--show-untyped", type=int, default=0, help="how many kinds of expression ours did not type to list")
    parser.add_argument("--show-unresolved", type=int, default=0, help="how many of the calls most often not resolved to list")
    parser.add_argument("--reuse-clang", action="store_true", help="keep clang's lines from an earlier run")
    args = parser.parse_args()

    work = os.path.abspath(args.work)
    capture = json.load(open(os.path.join(args.quick_cache, "capture.json"), encoding="utf-8"))
    jobs = []
    for index, action in enumerate(capture["sample"]):
        if args.only and not any(o in action["args"] or o in (action.get("source") or "") for o in args.only):
            continue
        flat = clang_args.flatten(action["args"], action["cwd"])
        source = split_job(flat)[0]
        name = f"{index:03d}_{os.path.basename(source)}"
        job = {"name": name, "cwd": action["cwd"], "source": source, "flat": flat, "job_file": os.path.join(work, name + ".job"),
               "ours": os.path.join(work, name + ".ours.txt"), "clang": os.path.join(work, name + ".clang.types")}
        if not os.path.exists(job["job_file"]):
            sys.exit(f"{job['job_file']} is missing: run compare_layouts.py first")
        jobs.append(job)
    if not jobs:
        sys.exit("no compiles selected")

    def run_clang(job):
        if args.reuse_clang and os.path.exists(job["clang"]):
            return None
        process = subprocess.Popen([args.clang, *job["flat"], "-fsyntax-only", "-Xclang", "-ast-dump", "-fno-color-diagnostics"],
                                   cwd=job["cwd"], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, encoding="utf-8", errors="replace")
        bodies = bodies_of(process.stdout, types=True)
        if process.wait() != 0:
            return f"clang failed on {job['source']}"
        with open(job["clang"], "w", encoding="utf-8", newline="\n") as f:
            for name, words in bodies:
                f.write(name + "\t" + ("?" if words is None else " ".join(words)) + "\n")
        return None

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for error in pool.map(run_clang, jobs):
            if error:
                sys.exit(error)

    list_path = os.path.join(work, "type_jobs.txt")
    with open(list_path, "w", encoding="utf-8", newline="\n") as f:
        f.writelines(f"{job['job_file']}\t{job['ours']}\n" for job in jobs)
    result = subprocess.run([os.path.abspath(args.ucc_frontend), "--jobs", list_path, "--types"], capture_output=True)
    if result.returncode not in (0, 1):
        sys.exit(f"ucc-frontend failed ({result.returncode}): {result.stderr.decode(errors='replace')[-2000:]}")
    for line in result.stdout.decode(errors="replace").splitlines():
        if line.startswith("pass "):
            print("ucc-frontend: " + line)

    counts = collections.Counter()
    call_counts = collections.Counter()
    call_causes = collections.Counter()
    call_names = collections.Counter()
    inst_counts = collections.Counter()
    by_word = collections.defaultdict(collections.Counter)
    untyped = collections.Counter()
    causes = collections.Counter()
    shown = collections.Counter()
    seen = set()
    bodies = unpaired = 0
    for job in jobs:
        theirs = load(job["clang"])
        ours = load(job["ours"] + ".types")
        typedefs = load_typedefs(job["ours"] + ".typedefs")
        ours = ours[-(len(theirs) + 500):]  # clang's list is the end of ours: the rest is the precompiled header's
        paired = 0
        for name, a, at, verdict, mine, my_category, their, their_category in compare_rows(ours, theirs, typedefs):
            if verdict == "paired":
                paired += 1
                continue
            if verdict.startswith("call") or verdict.startswith("constructor") or verdict.startswith("operator"):
                call_counts[verdict] += 1
                if verdict.endswith("not resolved"):
                    why, _, called = mine[1:].partition(":")
                    call_causes[verdict.split()[0] + ": " + (why or "?")] += 1
                    if called and not verdict.startswith("operator"):
                        call_names[why + " " + called] += 1
                if verdict in ("call different", "constructor different", "operator different"):
                    key = (mine, their)
                    if shown[verdict] < args.show and key not in seen:
                        seen.add(key)
                        shown[verdict] += 1
                        print(f"\n{job['source']}: " + describe(name, a, at, verdict, mine, my_category, their, their_category))
                continue
            word = a[at][0]
            kind = word.split(":")[0]
            counts[verdict] += 1
            by_word[kind][verdict] += 1
            if verdict == "not typed":
                untyped[word + " " + their] += 1
                causes[mine[1:]] += 1
            elif verdict.startswith("different"):
                key = (word, mine, their, my_category, their_category)
                if shown[verdict] < args.show and key not in seen:
                    seen.add(key)
                    shown[verdict] += 1
                    print(f"\n{job['source']}: " + describe(name, a, at, verdict, mine, my_category, their, their_category))
        bodies += paired
        unpaired += len(theirs) - paired
        # The bodies of template instances.
        their_instances = load(job["clang"], instances=True)
        my_instances, clang_instances = pair_instances(load(job["ours"] + ".types", instances=True), their_instances, typedefs)
        inst_counts["clang's"] += len(their_instances)
        for name, a, at, verdict, mine, my_category, their, their_category in compare_rows(my_instances, clang_instances, typedefs):
            inst_counts[verdict] += 1
            if verdict in ("different", "different category", "call different", "constructor different"):
                key = (verdict, mine, their, my_category, their_category)
                if shown["inst " + verdict] < args.show and key not in seen:
                    seen.add(key)
                    shown["inst " + verdict] += 1
                    print(f"\n{job['source']}: in an instance, " + describe(name, a, at, verdict, mine, my_category, their, their_category))
    total = sum(counts.values())
    print(f"\n{len(jobs)} compiles, {bodies} function bodies paired ({unpaired} of clang's not: see compare_bodies.py), {total} expressions with a type in clang's dump")
    for verdict in ("same", "same by names", "different", "different category", "not typed"):
        print(f"    {verdict:<20}{counts[verdict]:>10}  {100.0 * counts[verdict] / max(1, total):5.1f}%")
    print(f"\n    {'by kind':<12}{'same':>10}{'by names':>10}{'different':>10}{'category':>10}{'not typed':>10}")
    for kind in sorted(by_word, key=lambda k: -sum(by_word[k].values())):
        c = by_word[kind]
        print(f"    {kind:<12}{c['same']:>10}{c['same by names']:>10}{c['different']:>10}{c['different category']:>10}{c['not typed']:>10}")
    calls = call_counts["call same"] + call_counts["call different"] + call_counts["call not resolved"]
    print(f"\n    {calls} calls in bodies where ours and clang's line up ({call_counts['calls not aligned']} bodies where they do not):")
    for verdict, text in (("call same", "the same function, by its parameters' types"), ("call different", "different"), ("call not resolved", "not resolved by us")):
        print(f"    {text:<45}{call_counts[verdict]:>10}  {100.0 * call_counts[verdict] / max(1, calls):5.1f}%")
    inst_total = sum(inst_counts[v] for v in ("same", "same by names", "different", "different category", "not typed"))
    clang_instances_total = inst_counts["clang's"]
    inst_calls = inst_counts["call same"] + inst_counts["call different"] + inst_counts["call not resolved"]
    print(f"\n    bodies of template instances: {inst_counts['paired']} of the {clang_instances_total} in clang's dump are ours too, "
          f"with {inst_total} expressions and {inst_calls} calls:")
    for verdict in ("same", "same by names", "different", "different category", "not typed", "call same", "call different", "call not resolved",
                    "constructor same", "constructor different", "constructor not resolved"):
        print(f"    {verdict:<26}{inst_counts[verdict]:>10}")
    constructors = call_counts["constructor same"] + call_counts["constructor different"] + call_counts["constructor not resolved"]
    print(f"\n    {constructors} variables declared and objects made by an expression in those bodies:")
    for verdict, text in (("constructor same", "the same constructor, or none in both"), ("constructor different", "different"),
                          ("constructor not resolved", "not resolved by us")):
        print(f"    {text:<45}{call_counts[verdict]:>10}  {100.0 * call_counts[verdict] / max(1, constructors):5.1f}%")
    operators = call_counts["operator same"] + call_counts["operator different"] + call_counts["operator not resolved"]
    print(f"\n    {operators} overloaded operators in those bodies, where either side names the function called:")
    for verdict, text in (("operator same", "the same function, by its parameters' types"), ("operator different", "different"),
                          ("operator not resolved", "not resolved by us")):
        print(f"    {text:<45}{call_counts[verdict]:>10}  {100.0 * call_counts[verdict] / max(1, operators):5.1f}%")
    print("\n    why the calls and constructors not resolved were not:")
    for text, n in call_causes.most_common():
        print(f"    {n:>8}  {text}")
    if args.show_unresolved:
        print("\n    the calls most often not resolved (why, the name called):")
        for text, n in call_names.most_common(args.show_unresolved):
            print(f"    {n:>8}  {text}")
    print("\n    what stopped the ones not typed (the innermost operand without a type):")
    for text, n in causes.most_common():
        print(f"    {n:>8}  {text}")
    if args.show_untyped:
        print("\n    most common expressions ours did not type (word, clang's type):")
        for text, n in untyped.most_common(args.show_untyped):
            print(f"    {n:>8}  {text.replace('~', ' ')}")
    wrong = counts["different"] + counts["different category"] + call_counts["call different"] + call_counts["constructor different"]
    wrong += call_counts["operator different"]
    wrong += inst_counts["different"] + inst_counts["different category"] + inst_counts["call different"] + inst_counts["constructor different"]
    return 1 if wrong else 0


if __name__ == "__main__":
    sys.exit(main())
