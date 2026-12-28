# namespace.py SEED N: random programs whose templates stand in inline, nested and ordinary namespaces and are
# specialized, instantiated, named by using-declarations and befriended from others. Each function returns a number of its own.
import random, sys

TYPES = ["int", "long", "char", "double", "short", "X", "int*", "const char*", "Box<int>", "E"]
VAL = {"int": "1", "long": "2L", "char": "'c'", "double": "1.5", "short": "(short)3", "X": "X{}", "int*": "(int*)nullptr", "const char*": "\"s\"", "Box<int>": "Box<int>{}", "E": "E::a"}

class Gen:
    def __init__(s, seed):
        s.r = random.Random(seed); s.id = 0; s.out = []; s.uses = []; s.specs = set()
        r = s.r
        s.top = "N"
        # the namespaces from N down: (name, is inline)
        s.chain = [("N", False)]
        for k in range(r.choice([1, 1, 2, 2, 3])): s.chain.append((f"v{k}", r.random() < .7))
        s.depth = r.randrange(1, len(s.chain)) if r.random() < .9 else 0   # where the templates are
        s.exprs = []
    def n(s): s.id += 1; return s.id
    def path(s, upto): return "::".join(c[0] for c in s.chain[:upto + 1])
    def shortest(s): return "::".join(c[0] for i, c in enumerate(s.chain[:s.depth + 1]) if i == 0 or not c[1])
    def open(s, upto):
        return " ".join(("inline " if c[1] else "") + f"namespace {c[0]} {{" for c in s.chain[:upto + 1])
    def names(s, frm):
        """ways to name a member of the templates' namespace from the namespace `frm` levels down (-1: global)"""
        w = {s.path(s.depth) + "::", s.shortest() + "::", "::" + s.path(s.depth) + "::"}
        if frm >= 0 and frm <= s.depth:
            rest = s.chain[frm + 1:s.depth + 1]
            w.add("".join(c[0] + "::" for c in rest)); w.add("".join(c[0] + "::" for c in rest if not c[1]))
        return sorted(w)
    def site(s, text):
        """text(q): a declaration written in a namespace around the templates' own"""
        r = s.r; frm = r.randrange(-1, s.depth + 1)
        q = r.choice(s.names(frm)); body = text(q)
        if frm < 0: s.out.append(body)
        elif r.random() < .3 and frm > 0 and all(c[1] or i == 0 for i, c in enumerate(s.chain[:frm + 1])): s.out.append(f"namespace {s.path(frm)} {{ {body} }}")
        else: s.out.append(s.open(frm) + " " + body + " }" * (frm + 1))
    def t(s): return s.r.choice(TYPES)
    def ty(s, t, q): return t.replace("X", q + "X").replace("Box", q + "Box") if t in ("X", "Box<int>") else (q + "E" if t == "E" else t)
    def val(s, t, q): return VAL[t].replace("X", q + "X").replace("Box", q + "Box").replace("E::", q + "E::")
    def gen(s):
        r = s.r; body = ["struct X { int x; };", "enum class E { a };", "template <class T> struct Box { T t; };"]
        funcs = []
        for name in ["f", "g"][: r.choice([1, 2, 2])]:
            shapes = r.sample(["T", "T*", "const T&", "T,int", "Box<T>", "n"], r.choice([1, 2, 3]))
            if "T" in shapes and "const T&" in shapes: shapes.remove("const T&")
            for sh in shapes:
                i = s.n()
                if sh == "n": body.append(f"template <int K, class T> int {name}(T) {{ return {i * 10} + K; }}")
                elif sh == "T,int": body.append(f"template <class T> int {name}(T, int k) {{ return {i * 10} + k; }}")
                else: body.append(f"template <class T> int {name}({sh}) {{ return {i * 10}; }}")
                funcs.append((name, sh))
        i = [s.n() for _ in range(6)]
        body.append(f"template <class T> struct C {{ static int st() {{ return {i[0]*10}; }} int m(T) {{ return {i[1]*10}; }} template <class U> int mt(U) {{ return {i[2]*10}; }} static int d; struct In {{ int k() {{ return {i[3]*10}; }} }}; }};")
        body.append(f"template <class T> int C<T>::d = {i[4]*10};")
        body.append(f"template <class T> int var = {i[5]*10}; template <class T> constexpr int cvar = {s.n()*10};")
        friends = r.random() < .6
        if friends:
            body.append("template <class T> class Priv; template <class T> int peek(Priv<T>& p); template <class T> int look(T);")
            body.append(f"template <class T> class Priv {{ int secret = {s.n()*10}; {r.choice(['friend int peek<>(Priv<T>&);', 'template <class U> friend int peek(Priv<U>&);', 'friend int peek<T>(Priv<T>& p);'])} friend int look<T>(T); friend int hid(Priv, int k) {{ return {s.n()*10} + k; }} }};")
            body.append(f"template <class T> int peek(Priv<T>& p) {{ return p.secret + {s.n()}; }} template <class T> int look(T) {{ Priv<T> p; return p.secret + {s.n()}; }}")
        s.out.append(s.open(s.depth) + "\n" + "\n".join(body) + "\n" + "}" * (s.depth + 1))
        arg = lambda sh, t: {"T": t, "T*": t + "*", "const T&": "const " + t + "&", "T,int": t + ", int", "Box<T>": None, "n": t}[sh]
        for _ in range(r.randrange(1, 5)):                                   # specializations of functions
            name, sh = r.choice(funcs); t = s.t()
            if t in ("const char*", "int*") and sh in ("const T&", "T*"): t = "int"
            if (name, sh, t) in s.specs: continue
            s.specs.add((name, sh, t)); i = s.n()
            def text(q):
                ty = s.ty(t, q); a = f"{q}Box<{ty}>" if sh == "Box<T>" else arg(sh, ty)
                targs = r.choice([f"<{ty}>", f"<{ty}>", ""]) if sh != "n" else f"<7, {ty}>"
                if r.random() < .15 and sh != "n": targs = "<>"
                own = "inline " if r.random() < .2 else ""
                return f"template <> {own}int {q}{name}{targs}({a}) {{ return {i * 10 + 5}; }}"
            s.site(text)
        done = set()
        # of classes, members and variables; the partial ones first, as one after an instance it would have been taken for is no valid program
        kinds = [r.choice(["cls", "part", "st", "m", "mt", "d", "var", "cvar", "varpart", "In"]) for _ in range(r.randrange(0, 5))]
        for kind in sorted(kinds, key=lambda k: "part" not in k):
            t = s.t(); i = s.n() * 10 + 5
            if (kind, t) in done or ((kind in ("st", "m", "mt", "d", "In")) and ("cls", t) in done) or (kind == "cls" and any(d[1] == t for d in done)): continue
            if kind in ("part", "varpart") and any(d[0] == kind for d in done): continue
            done.add((kind, t))
            def text(q):
                y = s.ty(t, q)
                return {"cls": f"template <> struct {q}C<{y}> {{ static int st() {{ return {i}; }} int m({y}); template <class U> int mt(U) {{ return {i+1}; }} static int d; struct In {{ int k(); }}; }};",
                        "part": f"template <class T> struct {q}C<T*> {{ static int st(); int m(T*) {{ return {i}; }} template <class U> int mt(U) {{ return {i+1}; }} static inline int d = {i+2}; struct In {{ int k() {{ return {i+3}; }} }}; }}; template <class T> int {q}C<T*>::st() {{ return {i+4}; }}",
                        "st": f"template <> int {q}C<{y}>::st() {{ return {i}; }}", "m": f"template <> int {q}C<{y}>::m({y}) {{ return {i}; }}",
                        "mt": f"template <> template <> int {q}C<{y}>::mt<int>(int) {{ return {i}; }}", "d": f"template <> int {q}C<{y}>::d = {i};",
                        "var": f"template <> int {q}var<{y}> = {i};", "cvar": f"template <> constexpr int {q}cvar<{y}> = {i};", "varpart": f"template <class T> int {q}var<T*> = {i};",
                        "In": f"template <> int {q}C<{y}>::In::k() {{ return {i}; }}"}[kind]
            s.site(text)
            if kind == "cls": s.site(lambda q: f"int {q}C<{s.ty(t, q)}>::m({s.ty(t, q)}) {{ return {i+5}; }} int {q}C<{s.ty(t, q)}>::d = {i+6}; int {q}C<{s.ty(t, q)}>::In::k() {{ return {i+7}; }}")
        for _ in range(r.randrange(0, 3)):                                   # explicit instantiations
            t = s.t(); kind = r.choice(["f", "f", "C", "st", "var"]); name, sh = r.choice(funcs)
            if (kind, name if kind == "f" else "", t) in done: continue
            done.add((kind, name if kind == "f" else "", t))
            if t in ("const char*", "int*") and sh in ("const T&", "T*"): t = "int"
            def text(q):
                y = s.ty(t, q); a = f"{q}Box<{y}>" if sh == "Box<T>" else arg(sh, y)
                return {"f": f"template int {q}{name}{'<7, ' + y + '>' if sh == 'n' else '<' + y + '>'}({a});", "C": f"template struct {q}C<{y}>;", "st": f"template int {q}C<{y}>::st();", "var": f"template int {q}var<{y}>;"}[kind]
            s.site(text)
        s.out.append("template <class A> struct Pass { static int go(int (*p)(A), A a) { return p(a); } }; template <class A, int (*P)(A)> int targ(A a) { return P(a); } template <class A> struct Hold { int (*p)(A); };")
        # other namespaces that name the templates
        q = s.shortest() + "::"; full = s.path(s.depth) + "::"; ways = ["", q, full, "::" + full]
        fnames = sorted({f[0] for f in funcs})
        extra = []
        i = s.n()
        own = r.random() < .5
        s.out.append("namespace M { " + " ".join(f"using {r.choice(ways[1:])}{x};" for x in fnames + ["C", "var", "cvar", "X", "Box", "E"]) + (f" template <class T> int {fnames[0]}(T, T, T) {{ return {i*10}; }} int {fnames[0]}(X, X) {{ return {i*10+1}; }}" if own else "") + " }")
        s.out.append(f"namespace D {{ using namespace {r.choice(ways[1:])[:-2]}; namespace Alias = {q[:-2]}; }}")
        s.out.append(f"namespace M2 {{ inline namespace w {{ using namespace M; using M::{fnames[-1]}; }} }}")
        def calls(ns):
            e = []
            for _ in range(r.randrange(3, 7)):
                t = s.t(); k = r.choice(["f"] * 5 + ["st", "m", "mt", "d", "var", "cvar", "In", "ptr", "ptr", "adl"])
                v = s.val(t, ns); y = s.ty(t, ns); name, sh = r.choice(funcs)
                if k in ("f", "ptr"):
                    if sh == "n": x = f"{ns}{name}<{r.choice([7, 7, 2])}>({v})" if r.random() < .6 else f"{ns}{name}<7, {y}>({v})"
                    elif sh == "T,int": x = f"{ns}{name}({v}, 3)"
                    elif sh == "Box<T>": x = f"{ns}{name}({ns}Box<{y}>{{}})"
                    elif sh == "T*": x = f"{ns}{name}(({y}*)nullptr)"
                    else: x = f"{ns}{name}{r.choice(['', '<' + y + '>'])}({v})"
                    if k == "ptr" and sh in ("T", "T*", "const T&"):
                        a = arg(sh, y); amp = r.choice(['&', '']); g = '(' + a + ')nullptr' if sh == 'T*' else v; w = r.choice([f"{ns}{name}", f"{ns}{name}", f"{ns}{name}<{y}>"])
                        x = r.choice([f"static_cast<int (*)({a})>({amp}{w})({g})", f"Pass<{a}>::go({amp}{w}, {g})", f"targ<{a}, {amp}{w}>({g})", f"[&] {{ int (*p)({a}) = {amp}{w}; return p({g}); }}()",
                                      f"[&] {{ auto p = {amp}{ns}{name}<{y}>; return p({g}); }}()", f"Hold<{a}>{{{amp}{w}}}.p({g})"])
                elif k == "st": x = f"{ns}C<{y}>::st()"
                elif k == "m": x = f"{ns}C<{y}>{{}}.m({v})"
                elif k == "mt": x = f"{ns}C<{y}>{{}}.mt({r.choice(['1', '2.5'])})"
                elif k == "d": x = f"{ns}C<{y}>::d"
                elif k == "In": x = f"typename {ns}C<{y}>::In{{}}.k()"
                elif k == "adl": x = f"{name}({s.val('X', full)})" if sh in ("T", "const T&") else f"{name}({full}Box<int>{{}})"
                else: x = f"{ns}{k}<{y}>"
                e.append(x)
            return e
        fns = []
        def fn(ns, pre="", wrap=("", ""), tmpl=False):
            i = len(fns); name = f"use{i}"
            es = calls(ns)
            head = "template <class Any> " if tmpl else ""
            fns.append(wrap[2] + name + ("<int>" if tmpl else "") if len(wrap) > 2 else name + ("<int>" if tmpl else ""))
            s.out.append(f"{wrap[0]}{head}int {name}() {{ {pre} int r = 0; " + " ".join(f"r = r * 31 + (int)({x});" for x in es) + f" return r; }}{wrap[1]}")
        fn(q); fn(r.choice(ways[1:]), tmpl=r.random() < .5); fn("M::"); fn("D::")
        fn("M2::") if r.random() < .5 else fn("", pre=f"using namespace {q[:-2]};")
        frm = r.randrange(0, s.depth + 1)
        fn(r.choice(s.names(frm)), wrap=(s.open(frm) + " ", " }" * (frm + 1), s.path(frm) + "::"))
        fn("", pre=" ".join(f"using {r.choice(ways[1:])}{x};" for x in fnames + ["C", "var", "cvar", "X", "Box", "E"]))
        if friends:
            y = r.choice(["int", "long", "char"])
            if r.random() < .5: s.site(lambda q: f"template <> int {q}peek<{y}>({q}Priv<{y}>& p) {{ return p.secret * 2; }}")
            if r.random() < .5: s.site(lambda q: f"template <> int {q}look<{y}>({y}) {{ {q}Priv<{y}> p; return p.secret * 3; }}")
            s.out.append(f"int fr() {{ {q}Priv<{y}> p; {full}Priv<long> p2; return {q}peek(p) + peek(p2) * 7 + {q}look(({y})1) * 11 + hid(p, 4) * 13; }}")
            fns.append("fr")
        s.out.append("int run() { int r = 0; " + " ".join(f"r = r * 7 + {f}();" for f in fns) + " return r; }")
        return "\n".join(s.out) + "\n"

if __name__ == "__main__":
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    for k in range(n):
        print(f"%% {seed}_{k}"); print(Gen(f"{seed}_{k}").gen(), end="")
