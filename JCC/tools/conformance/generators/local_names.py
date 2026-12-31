# local_names.py SEED COUNT: classes, enumerations, static variables and lambdas that all have the same names, declared in lambdas in
# lambdas (generic ones called with several types too) in every place an expression can stand: function bodies, default arguments,
# initializers of members, of variables, of variable templates and of static members, and lists of member initializers. Each type has a
# number of its own (uid<T>) and each class a function that says which it is, so two of them that got one name are seen.
import random, sys

PRE = r'''
using size_t = decltype(sizeof 0);
extern "C" int printf(const char*, ...);
inline int given = 0;
template<class T> int uid() { static int mine = ++given; return mine; }
template<class T> int uid_of(const T&) { return uid<T>(); }
template<int N> struct Num { static constexpr int v = N; };
struct Empty {};
'''


class Gen:
    def __init__(self, r, cxx23):
        self.r, self.cxx23, self.k = r, cxx23, 0

    def number(self):
        self.k += 1
        return self.k

    # Statements that end in a return, where `v` is what the lambda around them was given (or 0) and `t` a type there (or None).
    def body(self, depth, v, t, statics):
        r, k = self.r, self.number()
        x = v or str(k)
        T = t or r.choice(['int', 'char', 'long long'])
        kinds = ['class', 'class', 'enum', 'closure', 'member', 'nested', 'template']
        if statics: kinds += ['static', 'static', 'static_class']
        if depth > 0: kinds = ['deeper'] * 8 + ['two'] * 3 + kinds
        kind = r.choice(kinds)
        block = r.random() < .3
        o, c = ('{ ', ' }') if block else ('', '')
        if kind == 'deeper': return f'return {self.expr(depth - 1, v, t, statics)};'
        if kind == 'two': return f'int a = {self.expr(depth - 1, v, t, statics)}; int b = {self.expr(depth - 1, v, t, statics)}; return a * 3 + b;'
        if kind == 'class': return f'{o}struct Loc {{ {T} r; int f() const {{ return static_cast<int>(sizeof(r)) * 100 + {k}; }} }}; Loc g{{}}; return g.f() + uid<Loc>() * 1000;{c}'
        if kind == 'enum': return f'{o}enum class Loc : {r.choice(["char", "int", "short"])} {{ a = {k} }}; return static_cast<int>(Loc::a) + uid<Loc>() * 1000 + static_cast<int>(sizeof(Loc)) * 100;{c}'
        if kind == 'closure': return f'{o}auto Loc = [](int z) {{ return z + {k}; }}; return Loc(1) + uid_of(Loc) * 1000;{c}'
        if kind == 'member': return f'{o}struct Loc {{ int m = {k}; int f(int z = [](auto w) {{ struct Loc {{ decltype(w) q; int f() {{ return static_cast<int>(sizeof(q)) + {k}; }} }}; return Loc{{}}.f(); }}({k % 9})) const {{ return m + z; }} }}; return Loc{{}}.f() + uid<Loc>() * 1000;{c}'
        if kind == 'nested': return f'{o}struct Loc {{ struct In {{ {T} r; static int f() {{ return static_cast<int>(sizeof(In)) + {k}; }} }}; In i; }}; Loc g{{}}; return g.i.f() + uid_of(g.i) * 1000;{c}'
        if kind == 'template': return f'{o}struct Loc {{ {T} r; }}; return uid<Num<sizeof(Loc)>>() + uid<Loc*>() * 1000 + uid<Loc[{k % 5 + 1}]>() * 100;{c}'
        if kind == 'static': return f'{o}static {T} n = static_cast<{T}>({k}); n += 1; return static_cast<int>(n);{c}'
        return f'{o}struct Loc {{ static int f() {{ static int n = {k}; return n++; }} }}; Loc::f(); return Loc::f();{c}'

    def expr(self, depth, v, t, statics):
        r = self.r
        k = self.number()
        how = r.choice(['plain', 'capture', 'auto', 'twice', 'own', 'pack', 'mutable', 'both', 'ref', 'value', 'written', 'written_types'] + (['static', 'thrice'] if self.cxx23 else []))
        cap = '&' if v and r.random() < .5 else '=' if v else ''
        arg = r.choice([str(k), "'a'", '2LL', 'Num<%d>::v' % k])
        in_ = lambda v2, t2: self.body(depth, v2, t2, statics)
        if how == 'plain': return f'[{cap}](int v{k}) {{ {in_(f"v{k}", None)} }}({arg})'
        if how == 'capture': return f'[{cap}] {{ {in_(v, t)} }}()'
        if how == 'auto': return f'[{cap}](auto v{k}) {{ {in_(f"v{k}", f"decltype(v{k})")} }}({arg})'
        if how == 'ref': return f'[{cap}](const auto& v{k}) {{ {in_(f"v{k}", None)} }}({arg})'
        if how == 'mutable': return f'[{cap}](auto v{k}) mutable {{ {in_(f"v{k}", f"decltype(v{k})")} }}({arg})'
        if how == 'twice': return f'[](auto f) {{ return f(1) * 7 + f(2LL) * 3 + f(\'c\'); }}([{cap}](auto v{k}) {{ {in_(f"v{k}", f"decltype(v{k})")} }})'
        if how == 'both': return f'[](auto f) {{ return f(1, 2) * 7 + f(2LL, \'d\'); }}([{cap}]<class T{k}>(T{k} v{k}, auto w{k}) {{ {in_(f"v{k}", r.choice([f"T{k}", f"decltype(w{k})"]))} }})'
        if how == 'own': return f'[{cap}]<class T{k}>(T{k} v{k}, int = 1) {{ {in_(f"v{k}", f"T{k}")} }}({arg})'
        # (Not the lambda written in the expansion itself: for two elements of one type ours has one class, clang one for each.)
        if how == 'pack': return f'[](auto f) {{ return f(1, 2) * 7 + f(2LL); }}([{cap}](auto... v{k}) {{ if ((static_cast<int>(v{k}) + ...) > 400) return 0; {in_(None, None)} }})'
        if how == 'value': return f'[](auto f) {{ return f(Num<1>{{}}) * 7 + f(Num<2>{{}}); }}([{cap}]<int N{k}>(Num<N{k}>) {{ {in_(None, None)} }})'
        if how == 'written': return f'[](auto f) {{ return f.template operator()<1>() * 7 + f.template operator()<2>(); }}([{cap}]<int N{k}>() {{ {in_(r.choice([None, f"N{k}"]), None)} }})'
        if how == 'written_types': return f'[](auto f) {{ return f.template operator()<int, char>(1) * 7 + f.template operator()<char, long long>(\'a\'); }}([{cap}]<class T{k}, class... U{k}>(int w{k}) {{ {in_(r.choice([None, f"w{k}"]), f"T{k}")} }})'
        if how == 'static': return f'[](auto v{k}) static {{ {in_(f"v{k}", f"decltype(v{k})")} }}({arg})'
        return f'[{cap}](this auto self, int v{k}) -> int {{ if (v{k} > 200) return 0; {in_(f"v{k}", None)} }}({arg})'

    # A place for expressions: what is declared, and the expressions that use it.
    def place(self, n):
        r = self.r
        e = lambda statics=True: self.expr(r.choice([0, 1, 1, 2]), None, None, statics)
        inl = r.choice(['', 'inline '])
        return r.choice([
            lambda: (f'struct P{n} {{ int a = {e()}; int b = {e()}; }};', [f'P{n}{{}}.a', f'P{n}{{}}.b']),
            lambda: (f'struct P{n} {{ int a = {e()}; int b = {e()}; P{n}(int) {{}} P{n}(char) : a(0) {{}} }};', [f'P{n}(1).a', f'P{n}(1).b', f"P{n}('a').b"]),
            lambda: (f'template<class T> struct P{n} {{ int a = {e()}; int b = {e()}; }};', [f'P{n}<int>{{}}.a', f'P{n}<int>{{}}.b', f'P{n}<char>{{}}.a']),
            lambda: (f'{inl}int p{n} = {e()}; {inl}int p{n}a = {e()};', [f'p{n}', f'p{n}a']),
            lambda: (f'namespace n{n} {{ {inl}int p[2] = {{{e()}, {e()}}}; }}', [f'n{n}::p[0]', f'n{n}::p[1]']),
            lambda: (f'template<class T> int p{n} = {e()};', [f'p{n}<int>', f'p{n}<char>']),
            lambda: (f'struct P{n} {{ static inline int a = {e()}; static int b; }}; int P{n}::b = {e()};', [f'P{n}::a', f'P{n}::b']),
            lambda: (f'template<class T> struct P{n} {{ static inline int a = {e()}; static int b; }}; template<class T> int P{n}<T>::b = {e()};', [f'P{n}<int>::a', f'P{n}<int>::b', f'P{n}<long>::b']),
            lambda: (f'{inl}int p{n}(int a = {e()}, int b = {e()}) {{ return a * 5 + b; }}', [f'p{n}()', f'p{n}(1)']),
            lambda: (f'struct P{n} {{ int f(int a = {e()}, int b = {e()}) {{ return a * 5 + b; }} static int g(int a = {e()}) {{ return a; }} }};', [f'P{n}{{}}.f()', f'P{n}{{}}.f(2)', f'P{n}::g()']),
            lambda: (f'template<class T> int p{n}(T a, int b = {e()}) {{ return b + static_cast<int>(sizeof(a)); }}', [f'p{n}(1)', f"p{n}('a')"]),
            lambda: (f'template<class T> struct P{n} {{ int f(int a = {e()}, T b = 3) {{ return a * 5 + b; }} }};', [f'P{n}<int>{{}}.f()', f'P{n}<long>{{}}.f()']),
            lambda: (f'struct P{n} {{ int a, b; P{n}(int c) : a({e()}), b({e()}) {{}} P{n}(char c, int d = {e()}) : a(d), b(c) {{}} }};', [f'P{n}(1).a', f'P{n}(1).b', f"P{n}('a').a"]),
            lambda: (f'template<class T> struct P{n} {{ int a, b; P{n}(int c) : a({e()}), b({e()}) {{}} }};', [f'P{n}<int>(1).a', f'P{n}<int>(1).b', f'P{n}<char>(1).b']),
            lambda: (f'{inl}int p{n}() {{ int a = {e()}; static int b = {e()}; if (int c = {e()}; c > 0) a += c; return a * 5 + b; }}', [f'p{n}()', f'p{n}()']),
            lambda: (f'template<class T> int p{n}() {{ int a = {e()}; static int b = {e()}; for (int i = 0; i < 2; ++i) a += {e()}; return a * 5 + b; }}', [f'p{n}<int>()', f'p{n}<char>()', f'p{n}<int>()']),
            lambda: (f'{inl}auto p{n}(auto x) {{ return {e()} + {e()}; }}', [f'p{n}(1)', f"p{n}('a')"]),
            lambda: (f'{inl}auto l{n} = [](auto x) {{ return {e()} + {e()}; }};', [f'l{n}(1)', f"l{n}('a')", f'l{n}(2)']),
            lambda: (f'template<class T> struct P{n} {{ template<class U> int f(U u = {e()}) {{ return static_cast<int>(u) + {e()}; }} }};', [f'P{n}<int>{{}}.template f<int>()', f'P{n}<int>{{}}.template f<long long>()', f'P{n}<char>{{}}.template f<int>()']),
            lambda: (f'{inl}int p{n}() {{ struct Loc {{ int a = {e()}; int f(int b = {e()}) {{ return a + b + {e()}; }} }}; return Loc{{}}.f(); }}', [f'p{n}()', f'p{n}()']),
            lambda: (f'template<class T> int p{n}() {{ struct Loc {{ int a = {e()}; int f(int b = {e()}) {{ return a + b + {e()}; }} }}; return Loc{{}}.f(); }}', [f'p{n}<int>()', f'p{n}<char>()']),
            lambda: (f'struct P{n} {{ int a = 1; int b = [this] {{ return a + {e()}; }}() + {e()}; }};', [f'P{n}{{}}.b', f'P{n}{{3}}.b']),
            lambda: (f'struct P{n}B {{ int m; P{n}B(int k) : m(k) {{}} }}; struct P{n} : P{n}B {{ P{n}() : P{n}B({e()}) {{ m += {e()}; }} ~P{n}() {{ printf("~%d ", {e()}); }} operator int() const {{ return m + {e()}; }} }};', [f'P{n}{{}}', f'P{n}{{}}.m']),
        ])()


def program(r):
    cxx23 = r.random() < .3
    g = Gen(r, cxx23)
    decls, calls = [], []
    for n in range(r.randint(2, 4)):
        d, c = g.place(n)
        # (In which order templates' variables are made beside others is not told, and "uid" counts: one of those stands alone.)
        if d.startswith(f'template<class T> int p{n} = ') or 'static inline int a' in d and d.startswith('template'):
            decls, calls = [d], c
            break
        decls.append(d)
        calls += c
    if r.random() < .5: r.shuffle(calls)
    text = ('// C++23\n' if cxx23 else '') + PRE + '\n'.join(decls) + '\nint run() {\n'
    for c in calls: text += f'  printf("= %d\\n", static_cast<int>({c}));\n'
    return text + '  return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(program(random.Random(seed * 100003 + i)))
