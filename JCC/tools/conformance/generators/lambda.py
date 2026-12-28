# lambda.py <seed> <cases> [family...]: random programs about lambdas and packs. Every
# program counts copies, moves and destructors of a class "C", so what is compared is values and what was copied.
import random, sys

PRE = """using size_t = decltype(sizeof(0));
int c_made = 0, c_copied = 0, c_moved = 0, c_gone = 0;
struct C {
    int v;
    C(int x = 1) : v(x) { ++c_made; }
    C(const C& o) : v(o.v + 1) { ++c_copied; }
    C(C&& o) : v(o.v + 2) { ++c_moved; o.v = 0; }
    C& operator=(const C& o) { v = o.v + 3; ++c_copied; return *this; }
    ~C() { c_gone = c_gone * 3 + v + 1; }
};
template <class T> T&& c_move(T& t) { return static_cast<T&&>(t); }
template <class T> T c_value(const T& t) { return t; }
int c_int(int x) { return x; }
int c_int(const C& c) { return c.v; }
template <class T> concept c_Small = sizeof(T) <= 4;
template <class T> concept c_Big = sizeof(T) > 4;
void* operator new(size_t, void* p, int) { return p; }
"""

def mix(*xs):
    e = "0"
    for x in xs: e = f"({e}) * 31 + (unsigned)({x})"
    return e

def ints(r, n): return [str(r.randint(1, 9)) for _ in range(n)]

# ---- captures --------------------------------------------------------------------------------
def capture_family(r):
    L, body = [], []
    body.append(f"int a = {r.randint(1,9)}, b = {r.randint(1,9)}; C c({r.randint(1,9)}), d({r.randint(1,9)});")
    for i in range(r.randint(2, 5)):
        caps = []
        used = []
        kinds = ["a", "&b", "c", "&d", "x = a + 1", "y = c", "z = c_move(d)", "&w = c", "u = C(4)", "t = c.v"]
        picked = r.sample(kinds, r.randint(1, 3))
        default = r.choice(["", "", "=", "&"])
        names = []
        for p in picked:
            if p in ("a", "&b", "c", "&d"):
                n = p.lstrip("&")
                if default == "=" and not p.startswith("&"): continue
                if default == "&" and p.startswith("&"): continue
                if n in names: continue
                caps.append(p); names.append(n)
            else:
                n = p.lstrip("&").split()[0]
                caps.append(p); names.append(n)
        if default:
            caps.insert(0, default)
            for n in ["a", "b", "c", "d"]:
                if r.random() < .4 and n not in names: names.append(n)
        if not names: names = ["a"] if default else []
        uses = [f"c_int({n})" for n in names] or ["1"]
        mut = " mutable" if r.random() < .4 else ""
        bump = ""
        if mut and "a" in names: bump = "a += 1; "
        lam = f"[{', '.join(caps)}](int k){mut} {{ {bump}return {mix('k', *uses)}; }}"
        how = r.choice(["call", "copy", "move", "twice", "temp", "iife", "func"])
        if how == "call": body.append(f"auto l{i} = {lam}; h = h * 7 + l{i}(1);")
        elif how == "copy": body.append(f"auto l{i} = {lam}; auto m{i} = l{i}; h = h * 7 + m{i}(2) + l{i}(3);")
        elif how == "move": body.append(f"auto l{i} = {lam}; auto m{i} = c_move(l{i}); h = h * 7 + m{i}(2);")
        elif how == "twice": body.append(f"auto l{i} = {lam}; h = h * 7 + l{i}(1); h = h * 7 + l{i}(1);")
        elif how == "temp": body.append(f"h = h * 7 + ({lam})(4);")
        elif how == "iife": body.append(f"h = h * 7 + {lam}(5);")
        else: body.append(f"{{ auto l{i} = {lam}; auto v{i} = c_value(l{i}); h = h * 7 + v{i}(6); }}")
        body.append(f"h = h * 11 + a + b + c.v + d.v + c_copied * 5 + c_moved * 13;")
    return L, body

def this_family(r):
    L = [f"struct S {{ int m = {r.randint(1,9)}; C c{{{r.randint(1,9)}}};"]
    body = []
    for i in range(r.randint(1, 3)):
        cap = r.choice(["this", "=, this", "*this", "&", "=, *this", "&, *this", "this, x = m", "this, &y = c", "self = *this"])
        if cap == "this, x = m": use = "x"
        elif cap == "this, &y = c": use = "y.v"
        elif cap == "self = *this": use = "self.m + self.c.v"
        elif cap in ("&", "=, this"): use = "m + c.v"
        else: use = "m + c.v"
        mut = " mutable" if r.random() < .3 else ""
        set_ = "m += 2; " if ("this" in cap and ("*this" not in cap or mut) and cap != "self = *this") else ""
        L.append(f"int f{i}() {{ auto l = [{cap}]{mut} {{ {set_}return {use}; }}; auto n = l; ++m; return l() * 100 + n() + m; }}")
        body.append(f"h = h * 31 + s.f{i}() + c_copied * 7;")
    L.append("};")
    return L, ["S s;"] + body

# ---- generic lambdas -------------------------------------------------------------------------
def generic_family(r):
    L, body = [], []
    body.append(f"int a = {r.randint(1,9)}; C c({r.randint(1,9)});")
    for i in range(r.randint(2, 5)):
        form = r.choice(["auto", "tmpl", "concept", "requires", "trailing", "two", "pack", "refref", "nested", "decl"])
        if form == "auto": body.append(f"auto g{i} = [a](auto x) {{ return (int)sizeof(x) * 100 + c_int(x) + a; }}; h = h * 31 + g{i}(1) + g{i}(2L) + g{i}('a') + g{i}(c);")
        elif form == "tmpl": body.append(f"auto g{i} = []<class T, int N = 3>(T x, T y) {{ return (int)sizeof(T) * N + c_int(x) - c_int(y); }}; h = h * 31 + g{i}(5, a) + g{i}.operator()<char, 7>('b', 'a');")
        elif form == "concept":
            L.append(f"int ov{i}(c_Small auto x) {{ return 1; }} int ov{i}(c_Big auto x) {{ return 2; }}")
            body.append(f"auto g{i} = [](c_Small auto x) {{ return ov{i}(x) * 10 + 1; }}; auto k{i} = [](auto x) {{ return ov{i}(x); }}; h = h * 31 + g{i}(1) + k{i}(2.0) * 3 + k{i}(c);")
        elif form == "requires":
            body.append(f"auto g{i} = [](auto x) requires (sizeof(x) == 4) {{ return 3; }}; auto q{i} = [&](auto x) {{ if constexpr (requires {{ g{i}(x); }}) return g{i}(x) + a; else return 9; }}; h = h * 31 + q{i}(1) * 100 + q{i}(1.0) * 10 + q{i}('c');")
        elif form == "trailing": body.append(f"auto g{i} = [&](auto&& x) -> decltype(x + a) {{ return x + a; }}; h = h * 31 + g{i}(1) + (int)g{i}(2.5) + (int)sizeof(g{i}(1L));")
        elif form == "two": body.append(f"auto g{i} = [](auto x, decltype(x) y = {{}}) {{ return (int)(x + y) + (int)sizeof(y); }}; h = h * 31 + g{i}(1) + g{i}(2, 3) + g{i}(4.5);")
        elif form == "pack": body.append(f"auto g{i} = [=](auto... xs) {{ return (int)sizeof...(xs) * 1000 + (c_int(xs) + ... + a); }}; h = h * 31 + g{i}() + g{i}(1, 2) + g{i}(c, 3, c);")
        elif form == "refref": body.append(f"auto g{i} = [](auto&&... xs) {{ return (0 + ... + (int)__is_lvalue_reference(decltype(xs))) * 10 + (0 + ... + c_int(xs)); }}; h = h * 31 + g{i}(a, 2, c, C(3));")
        elif form == "nested": body.append(f"auto g{i} = [a](auto x) {{ return [x, a](auto y) {{ return [=](auto z) {{ return c_int(x) * 100 + c_int(y) * 10 + c_int(z) + a; }}; }}; }}; h = h * 31 + g{i}(1)(2)(3) + g{i}(c)('a')(c);")
        else: body.append(f"auto g{i} = [](auto x) {{ static int n = 0; return ++n * 10 + (int)sizeof(x); }}; h = h * 31 + g{i}(1) + g{i}(2) + g{i}('a') + g{i}(3);")
        body.append("h = h * 11 + c_copied * 5 + c_moved * 13;")
    return L, body

# ---- templates, default arguments, member initializers ---------------------------------------
def places_family(r):
    L, body = [], []
    for i in range(r.randint(2, 5)):
        k = r.randint(1, 9)
        form = r.choice(["default", "default_iife", "default_call", "nsdmi", "nsdmi_this", "template", "class_template", "global", "static_member", "ctor_init", "static_local", "enum"])
        if form == "default":
            L.append(f"int f{i}(int x, int (*g)(int) = [](int y) {{ static int n = 0; return y * {k} + ++n; }}) {{ return g(x); }}")
            body.append(f"h = h * 31 + f{i}(1) + f{i}(2) * 3 + f{i}(3, [](int y) {{ return y; }});")
        elif form == "default_iife":
            L.append(f"int n{i} = 0; int f{i}(int x = [] {{ return ++n{i} * {k}; }}()) {{ return x; }}")
            body.append(f"h = h * 31 + f{i}(); h = h * 31 + f{i}() + f{i}(1) + n{i};")
        elif form == "default_call":
            L.append(f"template <class T> int f{i}(T x, int d = [](auto v) {{ return (int)sizeof(v) + {k}; }}(T())) {{ return d + c_int((int)x); }}")
            body.append(f"h = h * 31 + f{i}(1) + f{i}('a') * 3 + f{i}(2L, 1);")
        elif form == "nsdmi":
            L.append(f"struct S{i} {{ int m = [] {{ return {k}; }}(); int (*p)(int) = [](int x) {{ return x + {k}; }}; }};")
            body.append(f"S{i} s{i}; h = h * 31 + s{i}.m + s{i}.p(2);")
        elif form == "nsdmi_this":
            L.append(f"struct S{i} {{ int a = {k}; int m = [this] {{ return a * 2; }}(); int n = [&] {{ return m + a; }}(); int o = [a = this->a] {{ return a + 1; }}(); }};")
            body.append(f"S{i} s{i}; S{i} t{i}{{5}}; h = h * 31 + s{i}.m + s{i}.n * 3 + t{i}.m * 7 + t{i}.n + t{i}.o;")
        elif form == "template":
            L.append(f"template <class T, int N> int f{i}(T x) {{ auto l = [x](int y) {{ static int n = 0; n += y; return (int)sizeof(T) * 100 + n + N + c_int((int)x); }}; l(N); return l(1); }}")
            body.append(f"h = h * 31 + f{i}<int, {k}>(1) + f{i}<char, 2>('a') + f{i}<int, {k}>(3) + f{i}<long long, 1>(4);")
        elif form == "class_template":
            L.append(f"template <class T> struct S{i} {{ T v; int m = [this] {{ return (int)v + {k}; }}(); int f(int y) {{ return [this, y](auto z) {{ return (int)v * 100 + y * 10 + (int)z + m; }}(T(3)); }} static inline int s = [] {{ return (int)sizeof(T) + {k}; }}(); }};")
            body.append(f"S{i}<int> s{i}{{4}}; S{i}<char> t{i}{{2}}; h = h * 31 + s{i}.f(1) + t{i}.f(2) * 3 + S{i}<int>::s + S{i}<char>::s * 5;")
        elif form == "global":
            L.append(f"int g{i} = {k}; auto G{i} = [](int x) {{ return x + g{i}; }}; int (*P{i})(int) = G{i}; auto H{i} = [n = {k}](int x) mutable {{ return ++n * 10 + x; }}; int I{i} = [](auto x) {{ return x * 3; }}({k});")
            body.append(f"h = h * 31 + G{i}(1) + P{i}(2) * 3 + H{i}(1) + H{i}(2) * 5 + I{i};")
        elif form == "static_member":
            L.append(f"struct S{i} {{ static constexpr auto l = [](int x) {{ return x * {k}; }}; static constexpr int v = l(3); int a[l(1)]; }};")
            body.append(f"S{i} s{i}; h = h * 31 + S{i}::v + S{i}::l(2) + (int)sizeof(s{i}.a);")
        elif form == "ctor_init":
            L.append(f"struct S{i} {{ int m; C c; S{i}(int x) : m([&] {{ return x + {k}; }}()), c([this] {{ return C(m); }}()) {{}} }};")
            body.append(f"S{i} s{i}(2); h = h * 31 + s{i}.m * 10 + s{i}.c.v + c_copied * 5 + c_moved * 7;")
        elif form == "static_local":
            L.append(f"int f{i}(int x) {{ static auto l = [x](int y) {{ return x * 10 + y; }}; static int z = l({k}); return l(x) * 100 + z; }}")
            body.append(f"h = h * 31 + f{i}(1); h = h * 31 + f{i}(2);")
        else:
            L.append(f"enum {{ E{i} = [] {{ int s = 0; for (int q = 0; q < {k}; ++q) s += q; return s; }}() }}; template <int N> struct T{i} {{ int v = N; }};")
            body.append(f"T{i}<[](int x) {{ return x * {k}; }}(E{i})> t{i}; h = h * 31 + E{i} + t{i}.v;")
    return L, body

# ---- recursion, function pointers, closures kept in classes ------------------------------------
def closure_family(r):
    L = ["template <class F> struct Keep { F f; int n = 0; };", "template <class F> Keep(F) -> Keep<F>;",
         "template <class F> int apply(F f, int x) { return f(x); }", "template <class F> int apply_ref(F&& f, int x) { return f(x); }"]
    body = [f"int a = {r.randint(1,9)}; C c({r.randint(1,9)});"]
    for i in range(r.randint(2, 5)):
        k = r.randint(2, 7)
        form = r.choice(["self", "self_auto", "fptr", "plus", "cond", "keep", "keep_c", "array", "byval", "ret", "ptr_to_call", "const_copy", "assign", "size"])
        if form == "self": body.append(f"auto f{i} = [&](auto& self, int n) -> int {{ return n <= 1 ? a : n * self(self, n - 1); }}; h = h * 31 + f{i}(f{i}, {k});")
        elif form == "self_auto": body.append(f"auto f{i} = [a](auto self, int n) {{ if (n <= 0) return a; return self(self, n - 1) + n; }}; h = h * 31 + f{i}(f{i}, {k});")
        elif form == "self_this": body.append(f"auto f{i} = [c](this auto self, int n) -> int {{ return n <= 0 ? c.v : self(n - 1) + n; }}; h = h * 31 + f{i}({k}) + c_copied * 5 + c_moved * 3;")
        elif form == "fptr": body.append(f"int (*p{i})(int) = [](int x) {{ return x * {k}; }}; auto l{i} = [](auto x) {{ return x + {k}; }}; int (*q{i})(int) = l{i}; long (*r{i})(long) = l{i}; h = h * 31 + p{i}(a) + q{i}(2) * 3 + (int)r{i}(4);")
        elif form == "plus": body.append(f"auto p{i} = +[](int x) {{ return x + {k}; }}; h = h * 31 + apply(p{i}, a) + apply(+[](int x) {{ return x; }}, 2) + (int)sizeof(p{i});")
        elif form == "cond": body.append(f"auto l{i} = [](int x) {{ return x + {k}; }}; int (*p{i})(int) = a > 4 ? l{i} : [](int x) {{ return x - 1; }}; h = h * 31 + p{i}(3);")
        elif form == "keep": body.append(f"Keep k{i}{{[a, b = {k}](int x) {{ return a * x + b; }}}}; auto m{i} = k{i}; h = h * 31 + m{i}.f(2) + k{i}.f(3) * 5 + (int)sizeof(k{i});")
        elif form == "keep_c": body.append(f"{{ Keep k{i}{{[c](int x) {{ return c.v * x; }}}}; auto m{i} = k{i}; auto n{i} = c_move(m{i}); h = h * 31 + n{i}.f(2) + k{i}.f(3) * 5; }} h = h * 31 + c_copied * 5 + c_moved * 7 + c_gone;")
        elif form == "array": body.append(f"int (*t{i}[3])(int) = {{[](int x) {{ return x + 1; }}, [](int x) {{ return x * {k}; }}, nullptr}}; h = h * 31 + t{i}[0](a) + t{i}[1](a) * 7 + (t{i}[2] == nullptr);")
        elif form == "byval": body.append(f"{{ auto l{i} = [c](int x) {{ return c.v + x; }}; h = h * 31 + apply(l{i}, 1) + apply_ref(l{i}, 2) * 3 + apply(c_move(l{i}), 3) * 5; }} h = h * 31 + c_copied * 5 + c_moved * 7 + c_gone;")
        elif form == "ret":
            L.append(f"static auto make{i}(int k) {{ C c(k); return [c, k](int x) {{ return c.v * 100 + k * 10 + x; }}; }}")
            body.append(f"{{ auto l{i} = make{i}({k}); h = h * 31 + l{i}(1) + make{i}(2)(3) * 3; }} h = h * 31 + c_copied * 5 + c_moved * 7 + c_gone;")
        elif form == "ptr_to_call": body.append(f"auto l{i} = [a](int x) {{ return a + x + {k}; }}; auto m{i} = &decltype(l{i})::operator(); h = h * 31 + (l{i}.*m{i})(1);")
        elif form == "const_copy": body.append(f"{{ const auto l{i} = [c, a](int x) {{ return c.v + a + x; }}; auto m{i} = l{i}; auto n{i}(c_move(m{i})); h = h * 31 + n{i}(1) + l{i}(2); }} h = h * 31 + c_copied * 5 + c_moved * 7 + c_gone;")
        elif form == "assign": body.append(f"auto l{i} = [](int x) {{ return x * {k}; }}; decltype(l{i}) m{i}; m{i} = l{i}; h = h * 31 + m{i}(a) + decltype(l{i}){{}}(2);")
        else: body.append(f"char q{i} = 1; short s{i} = 2; double d{i} = 3; auto l{i} = [q{i}, s{i}, d{i}, &a, c] {{ return q{i} + s{i} + (int)d{i} + a + c.v; }}; h = h * 31 + l{i}() + (int)sizeof(l{i}) + (int)alignof(decltype(l{i}));")
    return L, body

# ---- packs -----------------------------------------------------------------------------------
FOLD_OPS = ["+", "-", "*", "/", "%", "^", "&", "|", "<<", ">>", "==", "!=", "<", ">", "<=", ">=", "&&", "||", ","]

def fold_family(r):
    L, body = [], []
    for i in range(r.randint(2, 6)):
        op = r.choice(FOLD_OPS)
        kind = r.choice(["left", "right", "binleft", "binright", "assign"])
        n = r.choice([1, 2, 3, 4]) if op not in ("&&", "||", ",") or r.random() < .7 else 0
        if op in ("<<", ">>", "/", "%") and kind != "assign": n = 1 if kind != "left" else min(n, 2) or 1
        if kind == "left": e = f"(... {op} xs)"
        elif kind == "right": e = f"(xs {op} ...)"
        elif kind == "binleft": e = f"(3 {op} ... {op} xs)"
        elif kind == "binright": e = f"(xs {op} ... {op} 2)"
        else:
            e = f"((z {r.choice(['+=', '*=', '^=', '-='])} xs), ..., z)"
        if n == 0 and kind in ("left", "right") and op not in ("&&", "||", ","): n = 2
        args = ", ".join(str(r.randint(1, 5)) for _ in range(n))
        ret = "(void)" if op == "," and n == 0 and kind in ("left", "right") else ""
        L.append(f"template <class... T> int f{i}(T... xs) {{ int z = 1; {f'{e}; return 7;' if ret else f'return (int){e};'} }}")
        body.append(f"h = h * 31 + f{i}({args});")
        if r.random() < .4:
            body.append(f"auto g{i} = [](auto... xs) {{ int z = 1; {f'{e}; return 7;' if ret else f'return (int){e};'} }}; h = h * 31 + g{i}({args});")
    return L, body

def pack_family(r):
    L = ["int two(int a, int b = 10, int c = 100) { return a + b * 3 + c * 7; }", "template <class... T> int count(T...) { return sizeof...(T); }",
         "template <class... T> int sum(T... x) { return (0 + ... + c_int(x)); }", "template <class... Bs> struct Over : Bs... { using Bs::operator()...; };",
         "template <class... Bs> Over(Bs...) -> Over<Bs...>;"]
    body = [f"C c({r.randint(1,9)});"]
    for i in range(r.randint(2, 4)):
        form = r.choice(["args", "nested_expand", "init_list", "braces", "bases", "mem_init", "using", "capture", "capture_ref", "init_capture", "over", "tmpl_args", "subscript", "new", "lambda_in_expand", "empty", "outer", "types", "alignas", "sizeof_member", "default_pack", "nttp"])
        n = r.randint(0, 3)
        nn = max(n, 1)
        args = ", ".join(str(r.randint(1, 9)) for _ in range(nn))
        args0 = ", ".join(str(r.randint(1, 9)) for _ in range(n))
        if form == "args":
            L.append(f"template <class... T> int f{i}(T... x) {{ return two(x...) * 100 + sum(x + 1 ..., x * 2 ...) + count(x..., 1, x...); }}")
            body.append(f"h = h * 31 + f{i}({args if nn < 3 else args.split(', ')[0]});")
        elif form == "nested_expand":
            L.append(f"template <class... T> int f{i}(T... x) {{ return sum((x + sum(x...))...) + sum(sum(x, x...)...) * 3; }}")
            body.append(f"h = h * 31 + f{i}({args0});")
        elif form == "init_list":
            L.append(f"template <class... T> int f{i}(T... x) {{ int a[] = {{0, c_int(x)...}}; int b[] = {{c_int(x) * 2 ..., 5}}; int s = 0; for (int v : a) s = s * 3 + v; for (int v : b) s = s * 5 + v; return s + sizeof(a) * 7; }}")
            body.append(f"h = h * 31 + f{i}({args0});")
        elif form == "braces":
            L.append(f"struct P{i} {{ int a, b, c, d; }}; template <class... T> int f{i}(T... x) {{ P{i} p{{x...}}; P{i} q = {{1, x...}}; C cs[] = {{C(x)...}}; return p.a + p.b * 3 + p.c * 5 + p.d * 7 + q.a * 11 + q.b * 13 + q.d + sum(cs[0]) + (int)(sizeof(cs) / sizeof(C)); }}")
            body.append(f"h = h * 31 + f{i}({args}); h = h * 31 + c_gone + c_copied;")
        elif form == "bases":
            L.append(f"template <int N> struct B{i} {{ int v; B{i}(int x = N) : v(x + N) {{}} int g() const {{ return v; }} }}; template <int... N> struct D{i} : B{i}<N>... {{ D{i}() = default; D{i}(decltype(N)... x) : B{i}<N>(x * 2)... {{}} int f() const {{ return (0 + ... + B{i}<N>::g()) * 10 + (int)sizeof...(N); }} }};")
            body.append(f"D{i}<1, 2, 3> d{i}; D{i}<4, 5> e{i}(7, 8); h = h * 31 + d{i}.f() + e{i}.f() * 3 + (int)sizeof(d{i});")
        elif form == "mem_init":
            L.append(f"template <class... T> struct D{i} : T... {{ int n; D{i}(const T&... t) : T(t)..., n(sizeof...(t)) {{}} }}; struct X{i} {{ C x; }}; struct Y{i} {{ C y; }};")
            body.append(f"{{ X{i} x; Y{i} y; D{i}<X{i}, Y{i}> d(x, y); auto e = d; h = h * 31 + d.x.v + e.y.v * 5 + d.n; }} h = h * 31 + c_gone + c_copied * 3 + c_moved;")
        elif form == "using":
            L.append(f"struct A{i} {{ int f(int) {{ return 1; }} int m = 3; }}; struct B{i} {{ int f(char) {{ return 2; }} int k = 4; }}; template <class... T> struct D{i} : T... {{ using T::f...; int g() {{ return f(1) * 10 + f('a'); }} }};")
            body.append(f"D{i}<A{i}, B{i}> d{i}; h = h * 31 + d{i}.g() + d{i}.f('b') + d{i}.m + d{i}.k;")
        elif form == "capture":
            L.append(f"template <class... T> int f{i}(T... x) {{ auto l = [x...] {{ return sum(x...) * 100 + sizeof...(x); }}; auto m = l; auto n = [=] {{ return sum(x...); }}; return l() + m() * 3 + n() * 5 + (int)sizeof(l); }}")
            body.append(f"h = h * 31 + f{i}({args}); h = h * 31 + f{i}(c, c); h = h * 31 + c_copied * 5 + c_moved * 7 + c_gone;")
        elif form == "capture_ref":
            L.append(f"template <class... T> int f{i}(T... x) {{ auto l = [&x...](int k) {{ ((x += k), ...); }}; l(1); auto m = [&](int k) {{ ((x += k), ...); }}; m(2); return sum(x...) + (int)sizeof(l) + (int)sizeof(m) * 3; }}")
            body.append(f"h = h * 31 + f{i}({args});")
        elif form == "init_capture":
            L.append(f"template <class... T> int f{i}(T... x) {{ auto l = [...y = x * 2, n = sizeof...(x)] {{ return sum(y...) * 10 + (int)n; }}; auto m = [...z = c_move(x)] {{ return sum(z...); }}; auto k = [&...r = x] {{ ((r += 1), ...); }}; k(); return l() * 100 + m() + sum(x...); }}")
            body.append(f"h = h * 31 + f{i}({args}); h = h * 31 + c_moved;")
        elif form == "over":
            # (Not written in the braces: clang 18 moves a closure prvalue into a base, which may be elided.)
            body.append(f"auto oc{i} = [c](double x) {{ return c.v + (int)x; }}; Over o{i}{{[](int x) {{ return x + 1; }}, [](char x) {{ return x + 2; }}, oc{i}, [](auto*) {{ return 5; }}}}; int z{i} = 0; h = h * 31 + o{i}(1) + o{i}('a') * 3 + o{i}(2.5) * 5 + o{i}(&z{i}) * 7 + (int)sizeof(o{i}) * 0;")
        elif form == "tmpl_args":
            L.append(f"template <class... T> struct L{i} {{ static const int n = sizeof...(T); }}; template <class... T> int f{i}(T... x) {{ return L{i}<T...>::n + L{i}<T*..., T&...>::n * 10 + L{i}<decltype(x + 1)...>::n * 100 + (0 + ... + (int)sizeof(T*[sizeof(T)])); }}")
            body.append(f"h = h * 31 + f{i}({args0});")
        elif form == "subscript":
            L.append(f"template <class... T> int f{i}(T... i) {{ int a[10] = {{0, 1, 2, 3, 4, 5, 6, 7, 8, 9}}; return (0 + ... + a[i]) + (0 + ... + (i < 5 ? a[i + 1] : 0)); }}")
            body.append(f"h = h * 31 + f{i}({args0});")
        elif form == "new":
            L.append(f"struct P{i} {{ int a, b, c; P{i}(int x = 1, int y = 2, int z = 3) : a(x), b(y), c(z) {{}} }}; template <class... T> int f{i}(T... x) {{ alignas(P{i}) char m[sizeof(P{i})]; P{i}* p = new (static_cast<void*>(m), x...) P{i}; P{i} q(x..., x...); P{i} r{{x...}}; return p->a + q.a * 10 + q.b * 100 + r.c * 1000; }}")
            body.append(f"h = h * 31 + f{i}({args.split(', ')[0]});")
        elif form == "lambda_in_expand":
            L.append(f"template <class... T> int f{i}(T... x) {{ return sum([x] {{ return x * 2; }}()...) + sum([&](auto k) {{ return x + k; }}(10)...) * 100; }}")
            body.append(f"h = h * 31 + f{i}({args0});")
        elif form == "empty":
            L.append(f"template <class... T> int f{i}(T... x) {{ return (true && ... && (x > 0)) * 100 + (false || ... || (x > 3)) * 10 + sizeof...(x); }} template <class... T> int g{i}(T... x) {{ (void)(x, ...); return ((x > 0) && ...) + ((x > 0) || ...) * 2; }}")
            body.append(f"h = h * 31 + f{i}({args0}) + g{i}({args0}) * 1000;")
        elif form == "outer":
            L.append(f"template <class... T> struct S{i} {{ template <class... U> static int f(T... t, U... u) {{ auto l = [=](auto... v) {{ return sum(t...) * 1000 + sum(u...) * 100 + sum(v...) * 10 + sizeof...(T) + sizeof...(U) + sizeof...(v); }}; return l(t..., u...) + l(); }} }};")
            body.append(f"h = h * 31 + S{i}<int, int>::f({', '.join(['1', '2'] + ([args0] if args0 else []))}); h = h * 31 + S{i}<>::f({args0});")
        elif form == "types":
            L.append(f"template <class... T> int f{i}() {{ return (0 + ... + (int)sizeof(T)) + (0 + ... + (int)alignof(T)) * 100; }} template <class... T> int g{i}(T... x) {{ return f{i}<T...>() + f{i}<const T*..., decltype(x)...>() * 7; }}")
            body.append(f"h = h * 31 + g{i}('a', 2, 3.0) + f{i}<>();")
        elif form == "alignas":
            L.append(f"template <class... T> struct alignas(T...) S{i} {{ alignas(T...) char c; }};")
            body.append(f"h = h * 31 + (int)sizeof(S{i}<int, double>) + (int)alignof(S{i}<short>) * 10;")
        elif form == "sizeof_member":
            L.append(f"template <class... T> struct S{i} {{ int v[sizeof...(T) + 1] = {{(int)sizeof(T)...}}; int f() {{ int s = 0; for (int x : v) s = s * 10 + x; return s; }} }};")
            body.append(f"S{i}<char, short, int> s{i}; S{i}<> z{i}; h = h * 31 + s{i}.f() + z{i}.f() + (int)sizeof(s{i});")
        elif form == "default_pack":
            L.append(f"template <class... T> int f{i}(T... x, int y = 5) {{ return sizeof...(x) * 10 + y; }} template <class H, class... T> int g{i}(H h, T... t) {{ if constexpr (sizeof...(t) == 0) return h; else return h + g{i}(t...) * 3; }}")
            body.append(f"h = h * 31 + f{i}<int, int>(1, 2) + f{i}<int>(1, 9) * 3 + f{i}() + g{i}({args});")
        else:
            L.append(f"template <int... N> struct S{i} {{ static int f() {{ int a[] = {{N..., 0}}; int s = 0; for (int x : a) s = s * 10 + x; return s; }} }}; template <int... N> int g{i}() {{ return S{i}<(N * 2)...>::f() + S{i}<N..., N...>::f() + [] {{ return (0 + ... + N); }}(); }}")
            body.append(f"h = h * 31 + g{i}<{args0}>();")
    return L, body

# ---- arrays of closures ----------------------------------------------------------------------
def array_family(r):
    L, body = [], []
    for i in range(r.randint(2, 4)):
        k = r.randint(1, 9)
        lam = r.choice([f"[c](int y) {{ return c.v * 10 + y; }}", f"[k = C({k})](int y) {{ return k.v * 10 + y; }}", f"[x = {k}](int y) {{ return x + y; }}", f"[](int y) {{ return y + {k}; }}", f"[c, x = {k}](int y) mutable {{ return ++x + c.v + y; }}"])
        forms = r.sample(["local", "two", "unbound", "new", "new2d", "member", "structcopy", "newmember", "captured", "range", "bind", "temp", "casts"], r.randint(2, 4))
        uses = {
            "local": "F a[3] = {f, F(f), static_cast<F>(f)}; h = h * 7 + a[0](1) + a[1](2) + a[2](3);",
            "two": "F a[2][2] = {{f, f}, {f, F(f)}}; h = h * 7 + a[1][1](1) + a[0][1](2);",
            "unbound": "F a[] = {f, f}; h = h * 7 + a[1](1) + (int)(sizeof a / sizeof a[0]);",
            "new": "F* p = new F[2]{f, f}; h = h * 7 + p[0](1) + p[1](2); delete[] p;",
            "newn": "int n = 2; F* p = new F[n]{f, f}; h = h * 7 + p[1](1); delete[] p;",
            "newunb": "F* p = new F[]{f, F(f)}; h = h * 7 + p[1](1); delete[] p;",
            "new2d": "F (*p)[2] = new F[2][2]{{f, f}, {f, f}}; h = h * 7 + p[1][1](1); delete[] p;",
            "member": "struct S { F m[2]; S(const F& g) : m{g, g} {} }; S s(f); S t = s; h = h * 7 + t.m[1](1);",
            "structcopy": "struct S { F a[2]; }; S s{{f, f}}; S t = s; S u = static_cast<S&&>(t); h = h * 7 + u.a[1](1) + s.a[0](2);",
            "newmember": "struct S { F m[2]; }; S* p = new S{{f, f}}; S* q = new S(*p); h = h * 7 + q->m[1](1); delete p; delete q;",
            "static": "static F a[2] = {f, f}; h = h * 7 + a[1](1);",
            "captured": "F a[2] = {f, f}; auto w = [a]() mutable { return a[0](1) + a[1](2); }; auto w2 = w; auto w3 = static_cast<decltype(w)&&>(w2); h = h * 7 + w() + w3();",
            "range": "F a[2] = {f, f}; for (F& g : a) h = h * 7 + g(1); for (F g : a) h = h * 7 + g(2);",
            "bind": "F a[2] = {f, f}; auto [x, y] = a; auto& [u, v] = a; h = h * 7 + y(3) + x(4) + v(5) + u(6);",
            "temp": "using A = F[2]; h = h * 7 + A{f, f}[1](1);",
            "casts": "F a[2]{F{f}, (F)f}; h = h * 7 + a[1](1) + (F(f))(2) + static_cast<F&&>(a[0])(3);",
        }
        inner = " ".join(f"{{ {uses[n]} }}" for n in forms)
        tm = r.random() < .5
        if tm:
            L.append(f"template <class F> void t{i}(F f, unsigned& h) {{ {inner} }}")
            body.append(f"{{ C c({k}); auto f = {lam}; t{i}(f, h); }}")
        else:
            body.append(f"{{ C c({k}); auto l = {lam}; using F = decltype(l); F& f = l; {inner} }}")
        body.append("h = h * 11 + c_copied * 5 + c_moved * 13 + c_gone;")
    return L, body

FAMILIES = {"capture": capture_family, "this": this_family, "generic": generic_family, "places": places_family,
            "closure": closure_family, "fold": fold_family, "pack": pack_family, "array": array_family}

def case(r, family):
    L, body = FAMILIES[family](r)
    run = ["int run() {", "    unsigned h = 0;", "    {"] + ["        " + b for b in body] + ["    }", "    return h * 31 + c_made * 3 + c_copied * 5 + c_moved * 7 + c_gone;", "}"]
    return "\n".join(L + run) + "\n"

if __name__ == "__main__":
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    fams = sys.argv[3:] or list(FAMILIES)
    out = [PRE]
    for i in range(n):
        family = fams[i % len(fams)]
        out.append(f"%% {family}-{seed}-{i}\n" + case(random.Random(f"{seed}/{i}/{family}"), family))
    sys.stdout.write("".join(out))
