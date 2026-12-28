# converted.py SEED N: a class X made from objects of other classes, by constructors that take them as an lvalue, a const one or an
# rvalue, or by their conversion functions, wherever an object of another class is converted: arguments of functions, operators and lambdas,
# default arguments, returned objects, casts, members and elements. Run while compiling and when the program runs: both must give
# what clang gives.
import random, sys

seed, count = int(sys.argv[1]), int(sys.argv[2])


class Program:
    def __init__(self, r):
        self.r, self.number = r, 0

    def next(self):
        self.number += 1
        return self.number

    def classes(self):
        r, out = self.r, []
        own = r.random() < 0.5  # (classes that count how they are copied)
        for name, base in (('Y', ''), ('D', ' : Y')):
            made = f'Y(k + {self.next()})' if base else 'i(k)'
            body = f'constexpr {name}(int k) : {made} {{}}'
            if own and r.random() < 0.7:
                for form, add in ((f'const {name}& o', 100), (f'{name}&& o', 1000)):
                    inner = ('Y(static_cast<%s>(o))' % form[:-2]) if base else 'i(o.i)'
                    body += f' constexpr {name}({form}) : {inner} {{ i += {add}; }}'
            out.append(f'struct {name}{base} {{ {"" if base else "int i; "}{body} }};')
        out.append('struct X;')
        converts = [f'constexpr operator X() {q};' for q in r.choice([['const'], ['const&', '&&'], ['&', '&&', 'const&']])]
        out.append('struct V { int i; constexpr V(int k) : i(k) {} ' + ' '.join(converts) + ' };')
        forms = ['const Y&'] + [f for f in ('Y&', 'Y&&', 'const Y&&', 'D&', 'const D&', 'D&&') if r.random() < 0.45]
        made = [f'constexpr X({f} o) : n(o.i * {self.next()} + {self.next()}) {{}}' for f in forms]
        out.append('struct X { int n; constexpr X(int k, int) : n(k) {} ' + ' '.join(made) + ' };')
        out += ['constexpr V::' + c.split(' ', 1)[1][:-1] + f' {{ return X(i * {self.next()} + {self.next()}, 0); }}' for c in converts]
        return out

    def source(self):
        """an expression of class Y, D or V"""
        r, k = self.r, self.next()
        c = r.choice('YYDV')
        low = c.lower()
        forms = [low, low, f'c{low}', f'static_cast<{c}&&>({low})', f'static_cast<const {c}&>({low})', f'{c}({k})', f'{c}{{{k}}}', f'make<{c}>({k})',
                 f'same({low})', f'same(c{low})', f'fw<{c}>({low})', f'fw<{c}&>({low})', f'(k ? {low} : {low}2)', f'(k ? {c}({k}) : {low})',
                 f'h{low}.o', f'H<{c}>{{{k}}}.o', f'{low}s[1]', f'(*&{low})']
        if c != 'V':
            forms += ['yr', 'static_cast<Y&&>(yr)', 'static_cast<Y&>(d)', 'cyr']
        return r.choice(forms)

    def use(self):
        r, e = self.r, self.source()
        forms = [f'f({e})', f'fc({e})', f'fr({e})', f'l({e})', f'lc({e})', f'lr({e})', f'lg({r.choice(["1", "y"])}, {e})', f'X({e}).n', f'static_cast<X>({e}).n',
                 f'A{{{e}, 1}}.x.n', f'B({e}).x.n', f'(Z() + {e})', f'Z()({e})', f'Z()[{e}]', f'Z().m({e})', f'inv(l, {e})', f'inv(lr, {e})', f'many({e}, {self.source()})',
                 f'back<{r.randrange(self.returns)}>(k)', f'back<{r.randrange(self.returns)}>(k)', f'le({r.randrange(3)}).n', f'given{r.randrange(3)}()', f'lt({e}).n']
        return r.choice(forms)

    def returned(self, k):
        r = self.r
        c = r.choice('YDV')
        value = r.choice(['o', 'o', '(o)', f'static_cast<{c}&&>(o)', f'static_cast<const {c}&>(o)', f'{c}({k})', 'q', f'make<{c}>(3)'])
        first = r.choice([f'{c} o(k + {k});', f'const {c} o(k + {k});', f'{c} p(k + {k}); {c}& o = p;', f'{c} p(k + {k}); {c}&& o = static_cast<{c}&&>(p);'])
        if 'const' in first:
            value = value.replace(f'static_cast<{c}&&>(o)', 'o')
        return f'{first} {c} q(k); (void)q; return {value};'

    def write(self):
        r, out = self.r, self.classes()
        out += ['template <class T> constexpr T&& fw(__remove_reference_t(T)& t) { return static_cast<T&&>(t); }',
                'template <class T> constexpr T make(int k) { return T(k); }', 'template <class T> constexpr T& same(T& t) { return t; }',
                'template <class T> struct H { T o; };', 'constexpr int f(X x) { return x.n; }', 'constexpr int fc(const X& x) { return x.n; }',
                'constexpr int fr(X&& x) { return x.n; }', 'constexpr int two(X a, X b) { return a.n * 3 + b.n; }',
                'template <class F, class... T> constexpr int inv(F& g, T&&... t) { return g(fw<T>(t)...); }',
                'template <class... T> constexpr int many(T&&... t) { return two(fw<T>(t)...) + (f(fw<T>(t)) + ... + 0); }',
                'struct A { X x; int k; };', 'struct B { X x; template <class T> constexpr B(T&& t) : x(fw<T>(t)) {} };',
                'struct Z {', '    constexpr int operator+(X x) const { return x.n; }', '    constexpr int operator()(const X& x) const { return x.n; }',
                '    constexpr int operator[](X x) const { return x.n; }', '    constexpr int m(X&& x) const { return x.n; }', '};',
                'template <int I> constexpr X made(int k);', 'template <int I> constexpr int back(int k) { return made<I>(k).n; }']
        self.returns = r.randint(1, 4)
        for i in range(self.returns):
            out.append(f'template <> constexpr X made<{i}>(int k) {{ {self.returned(i + 1)} }}')
        for i in range(3):
            c = r.choice('YDV')
            out.append(f'constexpr int given{i}(X x = {r.choice([f"{c}({i})", f"make<{c}>({i})", f"{c}{{{i}}}"])}) {{ return x.n; }}')
        out += ['constexpr unsigned f() {', '    unsigned s = 0;', '    int k = 1;', '    Y y(3), y2(4), ys[2] = {5, 6};', '    D d(7), d2(8), ds[2] = {9, 10};',
                '    V v(11), v2(12), vs[2] = {13, 14};', '    const Y cy(15);', '    const D cd(16);', '    const V cv(17);', '    Y& yr = d;', '    const Y& cyr = d2;',
                '    H<Y> hy{18};', '    H<D> hd{19};', '    H<V> hv{20};', '    auto l = [](X x) { return x.n; };', '    auto lc = [k](const X& x) { return x.n + k; };',
                '    auto lr = [&](X&& x) { return x.n * k; };', '    auto lg = [](auto, X x) { return x.n; };', '    auto lt = [](auto o) -> X { return o; };',
                f'    auto le = [&](int which) -> X {{ if (which == 0) return {self.source()}; if (which == 1) return {self.source()}; return {self.source()}; }};']
        out += [f'    s = s * 7 + (unsigned){self.use()};' for _ in range(r.randint(4, 12))]
        out += ['    return s;', '}', 'constexpr unsigned constant = f();', 'unsigned when_run() { return f(); }', 'int run() {',
                '    printf("%u %u\\n", constant, when_run());', '    return constant == when_run();', '}']
        return '\n'.join(out)


for k in range(count):
    print(f'%% {seed}_{k}')
    print('extern "C" int printf(const char*, ...);')
    print(Program(random.Random(seed * 1000 + k)).write())
