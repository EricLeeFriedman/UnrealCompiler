# template.py <seed> <n> [family...]: random programs about templates. Each
# template gives its own number, so run() tells which was chosen. Calls clang refuses are left out.
import random, subprocess, sys, re, concurrent.futures as cf

PRE = """template <class...> struct V { int q = 1; };
template <class T, class U> struct W { T a{}; U b{}; };
template <class T, int N> struct Arr { T d[N]{}; };
struct B0 {}; struct D0 : B0 {}; template <class T> struct VB { }; struct DV : VB<int> {};
enum class E : char { x };
"""
TYPES = ["int", "char", "long", "double", "int*", "const int*", "char**", "const int", "B0", "D0", "DV", "E", "V<>",
         "V<int>", "V<int, int>", "V<int*>", "V<char, long, int>", "W<int, int>", "W<int, char>", "Arr<int, 3>", "Arr<char, 1>",
         "V<V<int>>", "VB<char>", "int(*)(char)", "void(*)()", "int[3]", "const char[2]", "int B0::*"]

def pattern(r, params, depth=0):
    """A parameter type naming some of the template parameters in `params`."""
    types = [p for p, k in params if k == 'T']
    nums = [p for p, k in params if k == 'N']
    tmpls = [p for p, k in params if k == 'C']
    leaf = r.choice(types) if types and r.random() < .85 else r.choice(["int", "char", "long"])
    if depth > 1: return leaf
    sub = lambda: pattern(r, params, depth + 1)
    opts = [lambda: leaf, lambda: leaf, lambda: f"{sub()}*", lambda: f"const {leaf}*", lambda: f"V<{sub()}>", lambda: f"V<{sub()}, {sub()}>",
            lambda: f"W<{sub()}, {sub()}>", lambda: f"VB<{sub()}>", lambda: f"{sub()}(*)({sub()})", lambda: f"{sub()} B0::*"]
    if nums: opts += [lambda: f"Arr<{sub()}, {r.choice(nums)}>"] * 2
    if tmpls: opts += [lambda: f"{r.choice(tmpls)}<{sub()}>", lambda: f"{r.choice(tmpls)}<{sub()}, {sub()}>"]
    return r.choice(opts)()

def head(r, allow_default=True):
    params = [("T", 'T')]
    if r.random() < .4: params.append(("U", 'T'))
    if r.random() < .25: params.append(("N", 'N'))
    if r.random() < .15: params.append(("C", 'C'))
    decl = []
    for p, k in params:
        d = {'T': f"class {p}", 'N': f"int {p}", 'C': f"template <class...> class {p}"}[k]
        if allow_default and p == "U" and r.random() < .3: d += " = " + r.choice(["int", "T", "char"])
        decl.append(d)
    return params, decl

def function_family(r):
    L = ["template <class T> concept C1 = sizeof(T) >= 2;", "template <class T> concept C2 = C1<T> && sizeof(T) >= 4;",
         "template <class T> concept C3 = C2<T> && __is_integral(T);"]
    for i in range(r.randint(2, 6)):
        params, decl = head(r)
        ret = i + 1
        ps = []
        for j in range(r.choice([1, 1, 1, 2])):
            p = pattern(r, params)
            q = r.random()
            if "(*)" not in p and "B0::*" not in p:
                if q < .12: p += "&"
                elif q < .22: p = "const " + p + " &"
                elif q < .32: p += " &&"
                elif q < .36: p = p + " (&)[3]"
                elif q < .39 and any(x == "N" for x, _ in params): p = p + " (&)[N]"
            else: p = p.replace("(*)", "(*)") 
            if "(&)" in p:
                p = p.replace(" (&)[", f" (&a{j})["); ps.append(p)
            elif "(*)" in p: ps.append(p.replace("(*)", f"(*a{j})", 1))
            else: ps.append(f"{p} a{j}")
        if r.random() < .15: decl.append("class... P"); ps.append("P... p"); ret_s = f"{ret * 100} + (int)sizeof...(P)"
        else: ret_s = str(ret)
        req = ""
        if r.random() < .25: decl[0] = r.choice(["C1", "C2", "C3"]) + " T"
        elif r.random() < .1: req = f"requires {r.choice(['C1', 'C2', 'C3'])}<T> "
        L.append(f"template <{', '.join(decl)}> {req}int f({', '.join(ps)}) {{ return {ret_s}; }}")
    if r.random() < .3: L.append(f"int f({r.choice(TYPES[:8])}) {{ return 50; }}")
    decls = []; calls = []
    for i, t in enumerate(r.sample(TYPES, 14)):
        m = re.match(r"^(.*?)(\[\d\]|)$", t); base, arr = m.group(1), m.group(2)
        decls.append(f"using A{i} = {t}; A{i} x{i}{{}}; const A{i} c{i}{{}};" if "(*)" not in t else f"using A{i} = {t}; A{i} x{i}{{}}; const A{i} c{i}{{}};")
        for e in r.sample([f"x{i}", f"c{i}", f"static_cast<A{i}&&>(x{i})", f"&x{i}", f"&c{i}"] + ([f"A{i}{{}}"] if not arr else []), 3):
            calls.append(f"f({e})")
        if i: calls.append(f"f(x{i}, {r.choice([f'x{i}', f'x{i-1}', '1', chr(39)+'a'+chr(39)])})")
    return L, decls, calls

def class_family(r):
    L = []
    two = r.random() < .5
    L.append(f"template <class A, class B{' = int' if r.random() < .5 else ''}> struct S {{ static constexpr int v = 0; }};" if two else
             "template <class A> struct S { static constexpr int v = 0; };")
    for i in range(r.randint(3, 7)):
        params, decl = head(r, False)
        def one():
            p = pattern(r, params)
            q = r.random()
            if "(*)" not in p and "B0::*" not in p:
                if q < .1: p += "&"
                elif q < .15: p += " &&"
                elif q < .25: p = "const " + p
                elif q < .32: p += "[]"
                elif q < .4: p += "[3]"
            return p
        args = [one() for _ in range(2 if two else 1)]
        L.append(f"template <{', '.join(decl)}> struct S<{', '.join(args)}> {{ static constexpr int v = {i + 1}; }};")
    if r.random() < .4: L.append(f"template <> struct S<{', '.join(r.choice(TYPES[:12]) for _ in range(2 if two else 1))}> {{ static constexpr int v = 40; }};")
    # (also through alias templates and a variable template with its own specializations)
    L.append("template <class X> using Ptr = X*; template <class X> using Twice = V<X, X>; template <class X> using Same = X;")
    L.append("template <class X> constexpr int vt = 1; template <class X> constexpr int vt<X*> = 2; template <class X> constexpr int vt<V<X, X>> = 3; template <class X> constexpr int vt<const X> = 4; template <> constexpr int vt<int> = 5;")
    pool = TYPES + ["int&", "int&&", "const char&", "int[]", "const int[3]", "Ptr<int>", "Twice<char>", "Same<const long>", "int(&)[3]", "V<int&, char*>"]
    calls = []
    for i in range(24):
        a = [r.choice(pool) for _ in range(2 if two else 1)]
        if two and r.random() < .3: a[1] = a[0]
        if two and r.random() < .1: a = a[:1]
        calls.append(f"S<{', '.join(a)}>::v")
    for t in r.sample(pool, 8): calls.append(f"vt<{t}>")
    return L, [], calls

def ctad_family(r):
    L = ["template <class T> constexpr int id = 0;"] + [f"template <> constexpr int id<{t}> = {i + 1};" for i, t in enumerate(
        ["int", "char", "long", "double", "int*", "const int*", "char*", "const char*", "B0", "D0", "V<int>", "V<>"])]
    params = [("T", 'T')]
    two = r.random() < .5
    if two: params.append(("U", 'T'))
    body = ["int k = 0;"]
    decl = ", ".join(f"class {p}" + (" = char" if p == "U" and r.random() < .5 else "") for p, _ in params)
    agg = r.random() < .2
    if agg:
        body += ["T a;"] + (["U b;"] if two else [])
    else:
        for i in range(r.randint(1, 4)):
            ps = []
            for j in range(r.choice([1, 1, 2])):
                p = pattern(r, params)
                q = r.random()
                if "(*)" not in p and "B0::*" not in p:
                    if q < .15: p += "&"
                    elif q < .3: p = "const " + p + " &"
                    elif q < .4: p += " &&"
                ps.append(p.replace("(*)", f"(*a{j})", 1) if "(*)" in p else f"{p} a{j}")
            tm = ""
            if r.random() < .25: tm = "template <class X> "; ps.append(f"X x")
            body.append(f"{tm}S({', '.join(ps)}) : k({i + 1}) {{}}")
    guides = []
    for i in range(r.randint(0, 3)):
        gp, gd = head(r, False)
        ps = []
        for j in range(r.choice([1, 1, 2])):
            p = pattern(r, gp)
            if r.random() < .2 and "(*)" not in p and "B0::*" not in p: p += r.choice(["&", " &&"])
            ps.append(p)
        res = [r.choice([p for p, k in gp if k == 'T'] + ["int", "long", "T*"]) for _ in params]
        guides.append(f"template <{', '.join(gd)}> S({', '.join(ps)}) -> S<{', '.join(res)}>;")
    if r.random() < .3: guides.append(f"S({r.choice(TYPES[:8])}) -> S<{', '.join(r.choice(['int', 'long', 'char']) for _ in params)}>;")
    L.append(f"template <{decl}> struct S {{ {' '.join(body)} }};")
    L += guides
    L.append("template <class X> int which(X) { return 0; }")
    L.append("template <class A> int which(S<A>) { return 100 + id<A>; }" if not two else "template <class A, class B> int which(S<A, B>) { return 100 + id<A> * 20 + id<B>; }")
    decls = []; calls = []
    for i, t in enumerate(r.sample(TYPES, 12)):
        if "[" in t: decls.append(f"using A{i} = {t}; A{i} x{i}{{}}; const A{i} c{i}{{}};")
        else: decls.append(f"using A{i} = {t}; A{i} x{i}{{}}; const A{i} c{i}{{}};")
        for e in r.sample([f"x{i}", f"c{i}", f"static_cast<A{i}&&>(x{i})", f"&x{i}", f"&c{i}"], 3):
            o, c = r.choice([("(", ")"), ("{", "}")])
            calls.append(f"[&] {{ S s{o}{e}{c}; return which(s) * 10 + s.{'k' if not agg else 'a == decltype(s.a){}'}; }}()")
        if i:
            calls.append(f"which(S{{x{i}, x{i-1}}})")
            calls.append(f"which(S(x{i}, {r.choice(['1', chr(39)+'a'+chr(39), '2.0', f'x{i}'])}))")
    calls.append("[] { S s{1}; S t{s}; S u(s); return which(t) + which(u) * 7; }()")
    return L, decls, calls

def body_family(r):
    """if constexpr, folds, generic lambdas, dependent member templates, decltype(auto)."""
    L = ["template <class X> constexpr int sz = (int)sizeof(X); template <class X> constexpr int sz<X&> = 100 + (int)sizeof(X); template <class X> constexpr int sz<X&&> = 200 + (int)sizeof(X);",
         "template <class T> struct H { T t{}; template <class U = T, int K = 2> int g(U u = U()) const { return K * 100 + (int)sizeof(U) + (int)sizeof(T) * 10; } template <class... U> static int n(U&&...) { return (0 + ... + sz<U>) + (int)sizeof...(U) * 1000; } template <int K> struct In { template <class U> static int h() { return K + sz<U> * 3; } }; };"]
    conds = ["__is_same(X, int)", "sizeof(X) > 2", "__is_integral(X)", "__is_pointer(X)", "__is_class(X)", "__is_const(X)", "__is_reference(X)", "__is_array(X)",
             "__is_base_of(B0, X)", "requires(X x) { x.q; }", "requires(X x) { *x; }", "requires { typename X::type; }", "requires(X x) { x + 1; }"]
    decls = []; calls = []
    for i in range(3):
        cs = r.sample(conds, 3)
        deduce = r.choice(["T", "T&", "const T&", "T&&", "T*"])
        L.append(f"template <class X> constexpr int cls{i}() {{ if constexpr ({cs[0]}) return 1; else if constexpr ({cs[1]}) return 2; else if constexpr ({cs[2]}) {{ return 3; }} return 4; }}")
        ret = r.choice(["decltype(auto)", "auto", "auto&&"])
        expr = r.choice(["(t)", "t", "static_cast<T&&>(t)", "(0, t)", "(true ? t : t)"])
        L.append(f"template <class T> {ret} pass{i}({deduce} t) {{ return {expr}; }}")
    L.append(f"template <class... T> int fold1(T... t) {{ int r = 0; ((r = r * 3 + (int)sizeof(t)), ...); return r + (... + (int)sizeof(T)) * 1000 + (int)(... && (sizeof(T) > 1)); }}")
    L.append(f"template <class... T> int fold2(T&&... t) {{ return H<int>::n(static_cast<T&&>(t)...) + cls0<T...[0]>(); }}" if False else
             f"template <class... T> int fold2(T&&... t) {{ return H<int>::n(static_cast<T&&>(t)...) + H<char>::n(t...) * 7; }}")
    L.append("template <class T> int dep(T v) { H<T> h; return h.template g<char>() + h.template g<T, 5>(v) * 3 + h.g() * 7 + H<T>::template In<4>::template h<T*>() * 11 + h.g(1L) * 13; }")
    for i, t in enumerate(r.sample(TYPES, 9)):
        decls.append(f"using A{i} = {t}; A{i} x{i}{{}}; const A{i} c{i}{{}};")
        calls.append(f"cls{i % 3}<A{i}>()")
        calls.append(f"cls{(i + 1) % 3}<decltype((c{i}))>()")
        for j in range(3):
            e = r.choice([f"x{i}", f"c{i}", f"static_cast<A{i}&&>(x{i})", f"&x{i}"])
            calls.append(f"sz<decltype(pass{j}({e}))>")
        calls.append(f"[] (auto&& a, auto... m) {{ return sz<decltype(a)> * 100 + sz<decltype(({'a'}))> + fold1(m...); }}({r.choice([f'x{i}', f'c{i}', '1'])}, x{i}, 'a')")
        calls.append(f"[]<class Q>(Q* p) {{ return cls{i % 3}<Q>() + sz<Q>; }}(&{r.choice(['x', 'c'])}{i})")
        calls.append(f"fold2(x{i}, c{i}, {r.choice(['1', '2.0', f'static_cast<A{i}&&>(x{i})'])})")
        calls.append(f"dep(x{i})")
        calls.append(f"dep(c{i})")
    return L, decls, calls

FAMILIES = [function_family, function_family, class_family, ctad_family, ctad_family, body_family]

def clang_errors(src):
    o = subprocess.run(["clang++", "-std=c++20", "-fsyntax-only", "-w", "-fno-ms-compatibility", "-ferror-limit=0", "--target=x86_64-pc-windows-msvc", "-xc++", "-"], input=src.encode(), capture_output=True)
    return o.returncode, [int(m.group(1)) for m in re.finditer(r"<stdin>:(\d+):\d+: (?:error|note: in instantiation)", o.stderr.decode(errors="replace"))]

def one(seed):
    r = random.Random(seed)
    fam = FAMILIES[seed % len(FAMILIES)] if not ONLY else ONLY[seed % len(ONLY)]
    for attempt in range(20):
        L, decls, calls = fam(r)
        top = PRE + "\n".join(L) + "\n"
        # Declarations clang refuses are dropped first, then the calls.
        for _ in range(12):
            lines = top.split("\n")
            code, bad = clang_errors(top)
            if code == 0: break
            drop = {b - 1 for b in bad if 0 < b <= len(lines) and b > PRE.count("\n")}
            if not drop: break
            top = "\n".join(l for i, l in enumerate(lines) if i not in drop)
        if code != 0: continue
        for _ in range(8):
            src = top + "int run() {\n unsigned r = 7;\n " + " ".join(decls) + "\n" + "".join(f" r = r * 31 + (unsigned)({c});\n" for c in calls) + " return (int)(r & 0x7fffffff);\n}\n"
            code, bad = clang_errors(src)
            if code == 0: break
            first = top.count("\n") + 4
            drop = {b - first for b in bad if first <= b < first + len(calls)}
            if not drop: break
            calls = [c for i, c in enumerate(calls) if i not in drop]
        if code == 0 and len(calls) >= 5: return src

ONLY = []
if __name__ == "__main__":
    ONLY = [globals()[n + "_family"] for n in sys.argv[3:]]
    base = int(sys.argv[1]); n = int(sys.argv[2])
    with cf.ThreadPoolExecutor(4) as ex:
        for s, p in zip(range(base, base + n), ex.map(one, range(base, base + n))):
            if p: print(f"%% t{s}\n{p}")
