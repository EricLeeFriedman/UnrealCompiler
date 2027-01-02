# recursive_lambdas.py SEED COUNT: generic lambdas that call themselves with other types, numbers and packs each time, in functions, templates and
# members of templates; and instances of templates told apart by numbers, objects, addresses and strings, converted to one another.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
template <class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
template <class... T> constexpr int sizes() { int r = 5; ((r = mix(r, static_cast<int>(sizeof(T)))), ...); return r; }
template <int N> struct I { static constexpr int v = N; char c[N + 1]{}; constexpr operator int() const { return N * 2 + 1; } };
template <int... N> struct J { static constexpr int n = sizeof...(N); constexpr operator int() const { return sum(N...); } };
template <class T> struct W { T v{}; constexpr operator int() const { return static_cast<int>(v) + 1; } };
template <class... T> struct L { constexpr operator int() const { return sizes<T...>(); } };
struct P { int a; short b; constexpr bool operator==(const P&) const = default; }; struct S3 { char s[3]{}; constexpr S3(const char (&x)[3]) { for (int i = 0; i < 3; ++i) s[i] = x[i]; } };
int g1 = 11, g2 = 22; void h1() {} void h2() {} struct M { int x, y; void f() {} void g() {} }; enum class E { a, b, c };
'''

VALUES = {'int V': ['1', '2', '-1', '300'], 'auto V': ['1', "'a'", '1u', 'E::b', 'P{1, 2}', '&g1', 'true', '2.5'], 'P V': ['P{1, 2}', 'P{1, 3}', 'P{0, 2}', 'P{}'], 'int* V': ['&g1', '&g2', 'nullptr'],
          'int& V': ['g1', 'g2'], 'void (*V)()': ['&h1', '&h2', 'nullptr'], 'int M::*V': ['&M::x', '&M::y', 'nullptr'], 'void (M::*V)()': ['&M::f', '&M::g'], 'E V': ['E::a', 'E::b', 'E::c'],
          'S3 V': ['"ab"', '"ac"', '"bb"'], 'double V': ['1.5', '2.5', '-1.5'], 'auto& V': ['g1', 'g2'], 'auto... V': ['', '1', 'P{1, 2}', '1, P{1, 2}', '1, P{1, 3}', '&g1, 2'], 'bool V': ['true', 'false'],
          'P V, int U': ['P{1, 2}, 3', 'P{1, 2}, 4', 'P{2, 2}, 3'], 'class T, T V': ['int, 3', 'char, 3', 'P, P{1, 2}', 'P, P{2, 2}', 'int*, &g1']}


class Gen:
    def __init__(self, r):
        self.r, self.k, self.out, self.calls = r, 0, [], []

    def recursion(self):
        r = self.r
        self.k += 1
        n = 'f%d' % self.k
        # What the lambda takes: a count that ends it, as a number in a type's arguments or as how many arguments there are.
        by_pack = r.random() < .4
        heads, params, terms, steps, first = [], [], [], [], []
        types = ['int', 'char', 'short', 'long long', 'double', 'W<char>', 'W<int>', 'I<3>', 'L<int, char>', 'J<1, 2>']
        value = lambda: '%s{}' % r.choice([t for t in types if t != 'long long']) if r.random() < .6 else r.choice(['1', "'b'", '2.5', '7ll', 'W<short>{3}', 'I<2>{}'])
        own = r.random() < .75
        if not by_pack:
            if own:
                heads.append('int N'); params.append('I<N>' + r.choice(['', ' n', ' n'])); count = 'N'
            else:
                params.append('auto n'); count = 'n.v'
            steps.append('I<%s - 1>{}' % count); first.append('I<%d>{}' % r.choice([1, 2, 3])); terms.append(count)
        for _ in range(r.choice([0, 0, 1, 1, 2])):
            k = len(heads) + len(params)
            form = r.choice(['H%d h%d', 'H%d h%d', 'auto h%d', 'W<H%d> h%d', 'const H%d& h%d', 'H%d* h%d', 'J<H%d...> h%d', 'L<H%d...> h%d'])
            own_form = 'H%d' in form
            params.append(form % ((k, k) if own_form else k))
            if own_form:
                heads.append(('int... H%d' if 'J<' in form else 'class... H%d' if 'L<' in form else 'class H%d') % k)
            if 'J<' in form:
                made = lambda: r.choice(['J<>{}', 'J<4>{}', 'J<1, 2>{}', 'J<5, 6, 7>{}']); nxt = r.choice(['J<H%d..., 3>{}' % k, 'J<(H%d + 1)...>{}' % k, 'h%d' % k, 'J<9>{}'])
                terms.append(r.choice(['sum(H%d...)' % k, '(int)sizeof...(H%d)' % k]))
            elif 'L<' in form:
                made = lambda: r.choice(['L<>{}', 'L<int>{}', 'L<char, double>{}']); nxt = r.choice(['L<char, H%d...>{}' % k, 'L<W<H%d>...>{}' % k, 'h%d' % k, 'L<short>{}'])
                terms.append('sizes<H%d...>()' % k)
            elif 'W<' in form:
                made = lambda: 'W<%s>{}' % r.choice(['char', 'int', 'double']); nxt = r.choice(['W<W<H%d>>{}' % k, 'W<char>{}', 'h%d' % k]); terms.append('(int)sizeof(H%d)' % k)
            elif '*' in form:
                made = lambda: '(%s*)0' % r.choice(['char', 'int', 'P']); nxt = r.choice(['(W<H%d>*)0' % k, '(char*)0', 'h%d' % k, '&h%d' % k]); terms.append('(int)sizeof(H%d)' % k)
            else:
                made = value; nxt = r.choice(['W<char>{}', 'h%d' % k, "'a'", '1.5', 'h%d' % k]); terms.append('(int)sizeof(h%d)' % k)
            first.append(made()); steps.append(nxt)
        pack = by_pack or r.random() < .5
        if pack:
            own_pack = r.random() < .75
            shape = r.choice(['', '', 'W'])
            if own_pack:
                heads.insert(r.randint(0, len(heads)) if r.random() < .3 else len(heads), 'class... T')
                params.append('W<T>... t' if shape else r.choice(['T... t', 'const T&... t', 'T&&... t']))
                terms.append(r.choice(['sizes<T...>()', '(int)sizeof...(T)', 'sum(t...)']))
            else:
                params.append(r.choice(['auto... t', 'const auto&... t', 'auto&&... t'])); shape = ''
                terms.append(r.choice(['sum(t...)', '(int)sizeof...(t)', 'sizes<decltype(t)...>()']))
            made = (lambda: 'W<%s>{}' % r.choice(['char', 'int', 'double'])) if shape else value
            for _ in range(r.choice([1, 2, 3]) if by_pack else r.choice([0, 1, 2])): first.append(made())
            if by_pack: steps.append('DROP')
            elif shape: steps.append(r.choice(['t...', 'W<char>{}, t...', 't..., W<short>{}', 'W<W<T>>{}...' if own_pack else 't...']))
            else: steps.append(r.choice(['t...', "'a', t...", 't..., 2.5', "(t, 'a')...", 'W<decltype(t)>{}...' if 'auto... t' == params[-1] or 'T... t' == params[-1] else 't...']))
        if by_pack and shape == 'W':
            head_param = 'auto x'
        else:
            head_param = r.choice(['auto x', 'const auto& x'])
        if by_pack:
            params.insert(len(params) - 1, head_param); terms.append('(int)sizeof(x)')
            stop = 'sizeof...(t) == 0'
            steps = [x for x in steps if x != 'DROP'] + ['t...']
        else:
            stop = '%s == 0' % count
        selfp = r.choice(['auto self', 'auto& self', 'const auto& self', 'auto self'])
        if heads and r.random() < .15: heads.insert(0, 'class Self'); selfp = 'Self self'
        call = lambda: 'self(%s)' % ', '.join(['self'] + steps)
        base = 'return %s;' % ('mix(1, %s)' % ' + '.join(r.sample(terms, min(len(terms), 2))))
        form = r.random()
        here = ' + '.join(r.sample(terms, r.randint(1, len(terms))))
        if form < .5: step = 'return mix(%s, %s);' % (call(), here)
        elif form < .65: step = 'return mix(%s, %s);' % (here, call())
        elif form < .8: step = 'int r = %s; r = mix(r, %s); return r;' % (call(), here)
        elif form < .9: step = 'auto in = [&](auto z) { return mix(%s, (int)sizeof(z)); }; return mix(in(%s), %s);' % (call(), value(), here)
        else: step = 'const int b = %s; return mix(%s + %s, b);' % (here, call(), call())
        arrow = r.choice(['', '', ' -> int', ' -> decltype(auto)', ' -> auto'])
        cap = r.choice(['', '&', '=', '&q'])
        if cap: step = step.replace('return mix(', 'return mix(q + ', 1)
        lam = '[%s]%s(%s)%s { if constexpr (%s) %s else { %s } }' % (cap, '<%s>' % ', '.join(heads) if heads else '', ', '.join([selfp] + params), arrow, stop, base, step)
        body = '%sint q = %d; (void)q; auto go = %s; return go(%s);' % (r.choice(['', 'const ']), r.randint(1, 9), lam, ', '.join(['go'] + first))
        where = r.random()
        if where < .3: self.out.append('int %s() { %s }' % (n, body)); self.calls.append('%s()' % n)
        elif where < .55: self.out.append('template <class X> int %s() { %s }' % (n, body)); self.calls.append('%s<char>()' % n)
        elif where < .75: self.out.append('template <class... X> int %s() { %s }' % (n, body)); self.calls.append('%s<%s>()' % (n, r.choice(['', 'int', 'char, double', 'int, int, int'])))
        elif where < .9: self.out.append('template <class T, int K> struct %s { int f() const { %s } };' % (n, body)); self.calls.append('%s<int, 2>{}.f()' % n)
        else: self.out.append('template <int N, class T> constexpr int %s(T t) { %s }' % (n, body.replace('int q', 'const int q').replace('const const', 'const'))); self.calls.append('%s<2>(3)' % n)

    def instances(self):
        r = self.r
        self.k += 1
        n = 'Q%d' % self.k
        param = r.choice(list(VALUES))
        names = {'P V, int U': 'V2, U2', 'class T, T V': 'T2, V2', 'auto... V': 'V2...'}.get(param, 'V2')
        other = param.replace('V', 'V2').replace('U', 'U2').replace('class T, T ', 'class T2, T2 ')
        explicit = r.choice(['', '', 'explicit '])
        out = 'template <%s> struct %s { int v; constexpr %s(int a, int b) : v(a + b) {} ' % (param, n, n)
        out += 'template <%s> constexpr %s%s(const %s<%s>& o) : v(mix(o.v, 1)) {} ' % (other, explicit, n, n, names)
        if r.random() < .5: out += 'constexpr %s& operator+=(const %s& o) { v = mix(v, o.v); return *this; } ' % (n, n)
        plus = 'operator+=' in out
        out += 'friend constexpr int near(const %s& a, const %s& b) { return mix(a.v, b.v + 1); } };' % (n, n)
        self.out.append(out)
        vs = [r.choice(VALUES[param]) for _ in range(3)]
        q = ['%s<%s>' % (n, v) for v in vs]
        self.out.append('int t%s(const %s& x) { return x.v + 1000; } template <class T> int t%s(const T& x) { return x.v; }' % (n, q[0], n))
        self.out.append('int r%s(%s x) { return x.v; }' % (n, r.choice(['const %s&', '%s&&', '%s']) % q[0]))
        body = ['%s a(1, 2); %s b(3, 4); %s c(5, 6); int h = 1;' % tuple(q)]
        stat = ['h = mix(h, t%s(a) + 3 * t%s(b) + 5 * t%s(c));' % (n, n, n), '%s d(b); h = mix(h, d.v);' % q[0], 'h = mix(h, near(c, %s(b)));' % q[2], 'h = mix(h, (int)__is_same(decltype(a), decltype(b)) + 2 * __is_same(decltype(b), decltype(c)));']
        if not explicit: stat += ['h = mix(h, r%s(%s));' % (n, r.choice(['{1, 2}', q[1] + '(7, 8)', q[2] + '(9, 1)'])), 'const %s& k = b; h = mix(h, k.v);' % q[0], '%s m = c; h = mix(h, m.v);' % q[1],
                                  'const %s& e = static_cast<const %s&>(c); h = mix(h, e.v);' % (q[1], q[1])]
        if plus: stat.append('a += %s; h = mix(h, a.v);' % ('b' if not explicit else '%s(b)' % q[0]))
        r.shuffle(stat)
        self.out.append('int i%s() { %s return h; }' % (n, ' '.join(body + stat[:r.randint(3, len(stat))])))
        self.calls.append('i%s()' % n)


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for k in range(count):
        g = Gen(random.Random('recursive_lambdas %d %d' % (seed, k)))
        for _ in range(g.r.randint(4, 7)): g.recursion()
        for _ in range(g.r.randint(2, 4)): g.instances()
        print('%%%% %d_%d' % (seed, k))
        print(PRE + '\n'.join(g.out))
        print('int run() {\n' + '\n'.join('    printf("%%d\\n", %s);' % c for c in g.calls) + '\n    return 0;\n}\nint main() { int r = run(); printf("\\nrun() gave %d\\n", r); return 0; }\n')


main()
