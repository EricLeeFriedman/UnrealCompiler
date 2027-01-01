# binding_packs.py SEED COUNT: structured bindings with parameter packs: of tuple-like classes, aggregates and arrays made from packs; a
# binding in the lambda of each element of a fold; bindings that are captured, given on, returned and named in expansions, in function
# templates, generic lambdas, members of class templates and constants. What is copied, moved and ended is printed as it happens.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
namespace std { using size_t = decltype(sizeof 0); template<class T> struct tuple_size; template<size_t I, class T> struct tuple_element; }
using std::size_t;
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
constexpr void say(const char* t, int n) { if (!ce()) printf("%s%d ", t, n); }
struct S { int v; constexpr S(int x = 0) : v(x) { say("+", v); } constexpr S(const S& o) : v(o.v) { say("c", v); } constexpr S(S&& o) : v(o.v) { o.v += 50; say("m", v); }
  constexpr S& operator=(const S& o) { v = o.v; say("=", v); return *this; } constexpr S& operator=(S&& o) { v = o.v; o.v += 70; say("~=", v); return *this; } constexpr ~S() { say("-", v); } };
constexpr int val(const S& s) { return s.v; } constexpr int val(int v) { return v; }
template<class T> constexpr int val(const T& t);
template<class T> constexpr T&& fwd(__remove_reference_t(T)& t) { return static_cast<T&&>(t); }
template<class T> constexpr __remove_reference_t(T)&& mv(T&& t) { return static_cast<__remove_reference_t(T)&&>(t); }
template<size_t... I> struct Seq { static constexpr size_t n = sizeof...(I); };
template<class T, T... I> struct Ints { using type = Seq<static_cast<size_t>(I)...>; };
template<size_t N> using Upto = typename __make_integer_seq<Ints, size_t, N>::type;
template<class T> inline constexpr int kind = 1; template<class T> inline constexpr int kind<const T> = 10 + kind<T>; template<class T> inline constexpr int kind<T&> = 100 + kind<T>;
template<class T> inline constexpr int kind<T&&> = 200 + kind<T>; template<> inline constexpr int kind<S> = 2; template<> inline constexpr int kind<short> = 3; template<> inline constexpr int kind<char> = 4;
template<size_t I, class T> struct Leaf { T v; };
template<class Q, class... T> struct Leaves; template<size_t... I, class... T> struct Leaves<Seq<I...>, T...> : Leaf<I, T>... {};
template<size_t I, class T> constexpr T& leaf(Leaf<I, T>& l) { return static_cast<T&>(l.v); } template<size_t I, class T> constexpr const T& leaf(const Leaf<I, T>& l) { return static_cast<const T&>(l.v); }
template<size_t I, class T, class... U> struct At : At<I - 1, U...> {}; template<class T, class... U> struct At<0, T, U...> { using type = T; };
// By member get, by a get that argument-dependent lookup finds, and by copy.
template<class... T> struct Tup : Leaves<Upto<sizeof...(T)>, T...> {
  template<size_t I> constexpr auto& get() & { return leaf<I>(*this); } template<size_t I> constexpr const auto& get() const& { return leaf<I>(*this); }
  template<size_t I> constexpr auto&& get() && { return static_cast<typename At<I, T...>::type&&>(leaf<I>(*this)); } };
template<class... T> struct Free : Leaves<Upto<sizeof...(T)>, T...> {};
template<size_t I, class... T> constexpr auto& get(Free<T...>& t) { return leaf<I>(t); } template<size_t I, class... T> constexpr const auto& get(const Free<T...>& t) { return leaf<I>(t); }
template<size_t I, class... T> constexpr auto&& get(Free<T...>&& t) { return static_cast<typename At<I, T...>::type&&>(leaf<I>(t)); }
template<class... T> struct Vals : Leaves<Upto<sizeof...(T)>, T...> { template<size_t I> constexpr auto get() const { return leaf<I>(*this); } };
template<class T, int N> struct Arr { T a[N]; };
template<class A, class B> struct Two { A a; B b; }; template<class A, class B, class C> struct Three { A a; B b; C c; };
template<class A, class B> struct Der : Two<A, B> {};
namespace std {
template<class... T> struct tuple_size<Tup<T...>> { static constexpr size_t value = sizeof...(T); }; template<size_t I, class... T> struct tuple_element<I, Tup<T...>> : At<I, T...> {};
template<class... T> struct tuple_size<Free<T...>> { static constexpr size_t value = sizeof...(T); }; template<size_t I, class... T> struct tuple_element<I, Free<T...>> : At<I, T...> {};
template<class... T> struct tuple_size<Vals<T...>> { static constexpr size_t value = sizeof...(T); }; template<size_t I, class... T> struct tuple_element<I, Vals<T...>> : At<I, T...> {};
template<class T> requires(sizeof(tuple_size<T>) != 0) struct tuple_size<const T> { static constexpr size_t value = tuple_size<T>::value; }; template<size_t I, class T> struct tuple_element<I, const T> { using type = const typename tuple_element<I, T>::type; };
}
template<class T> constexpr int val(const T& t) { if constexpr (requires { t.a; t.b; t.c; }) return val(t.a) * 9 + val(t.b) * 3 + val(t.c); else if constexpr (requires { t.a; t.b; }) return val(t.a) * 3 + val(t.b); else return static_cast<int>(t); }
#define K(x) (kind<decltype(x)> * 1000 + kind<decltype((x))>)
#define SHOW(x) printf("[%d %d %d] ", kind<decltype(x)>, kind<decltype((x))>, val(x))
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = r * 3 + val(t)), ...); return r % 100003; }
template<class... T> void show(T&&... t) { ((printf("<%d %d> ", kind<T&&>, val(t))), ...); }
inline int gi = 5;
'''


class Gen:
    def __init__(self, r):
        self.r, self.k, self.lines, self.decls = r, 0, [], []

    def name(self, p):
        self.k += 1
        return '%s%d' % (p, self.k)

    def elem(self, refs=False):
        r = self.r
        t = r.choice(['int', 'S', 'short', 'char', 'S', 'const int', 'const S'])
        return t, ('%d' if 'S' not in t else r.choice(['S(%d)', '{%d}'])) % r.randint(1, 9)

    # (type, initializer, how many bindings) of what is bound.
    def whole(self, n=None):
        r = self.r
        n = n or r.randint(1, 4)
        k = r.randrange(7)
        es = [self.elem() for _ in range(n)]
        ts = ', '.join(t for t, _ in es)
        if k == 0 or k == 1 or k == 2:
            w = ['Tup', 'Free', 'Vals'][k]
            inits = ', '.join('{%s}' % v if not v.startswith('S') else '{%s}' % v for _, v in es)
            return '%s<%s>' % (w, ts), '{{%s}}' % inits, n
        if k == 3 and n == 2: return 'Two<%s>' % ts, '{%s}' % ', '.join(v for _, v in es), 2
        if k == 4 and n == 3: return 'Three<%s>' % ts, '{%s}' % ', '.join(v for _, v in es), 3
        if k == 5 and n == 2: return 'Der<%s>' % ts, '{{%s}}' % ', '.join(v for _, v in es), 2
        t = r.choice(['int', 'S', 'short'])
        w = 'Tup<%s>' % ', '.join([t] * n)
        return w, '{{%s}}' % ', '.join('{%d}' % r.randint(1, 9) for _ in range(n)), n

    def bind(self):
        return self.r.choice(['auto', 'auto&', 'auto&&', 'const auto&', 'const auto', 'auto'])

    # An expression of the names `ns`.
    def use(self, ns):
        r = self.r
        k = r.randrange(6)
        if k == 0: return 'sum(%s)' % ', '.join(ns)
        if k == 1: return '(' + ' + '.join('val(%s)' % n for n in ns) + ')'
        if k == 2: return '(K(%s) %% 997 + val(%s))' % (r.choice(ns), r.choice(ns))
        if k == 3: return '[&] { return val(%s) * 2; }()' % r.choice(ns)
        if k == 4: return '[%s](auto q) { return val(%s) * q; }(3)' % (r.choice(['=', '&', '&']), r.choice(ns))
        return '[x = %s] { return val(x) + 1; }()' % r.choice(ns)

    def names(self, n):
        return [self.name('b') for _ in range(n)]

    # A function template whose parameter pack has things that are bound, one after another, `n` bindings each.
    def each(self):
        r, n = self.r, self.r.randint(1, 3)
        f = self.name('f')
        ns = self.names(n)
        b = self.bind()
        take = r.choice(['T&... t', 'const T&... t', 'T... t', 'T&&... t'])
        src = r.choice(['t', 't', 'mv(t)', 'static_cast<T&&>(t)'])
        if b == 'auto&' and src != 't': src = 't'
        inner = 'auto; '
        ret = self.use(ns)
        form = r.randrange(6)
        if form == 0: body = 'return ([&] { %s [%s] = %s; return %s; }() + ... + 0);' % (b, ', '.join(ns), src, ret)
        elif form == 1: body = 'int s = 0; ([&](auto&& q) { %s [%s] = %s; s = s * 5 + %s; }(%s), ...); return s;' % (b, ', '.join(ns), 'q', ret, src)
        elif form == 2: body = 'int a[] = {0, [](auto& q) { %s [%s] = q; auto g = [&]<class... U>(U... u) { return (u + ... + %s); }; return g(1, 2); }(t)...}; int s = 0; for (int x : a) s = s * 7 + x; return s;' % (b, ', '.join(ns), ret)
        elif form == 3: body = 'auto one = [&]<class Q>(Q&& q, auto... more) { %s [%s] = q; if constexpr (sizeof(Q) %% 8 == 0) return %s + (more + ... + 0); else return %s * 2; }; return (one(%s, 1, 2) + ... + 1);' % (b, ', '.join(ns), ret, self.use(ns), src)
        elif form == 4: body = 'int s = 0; auto g = [&](auto&... q) { auto h = [&s](auto& p) { %s [%s] = p; s += %s; return [%s] { return %s; }; }; return (h(q)() + ... + 0); }; int x = g(t...); return x * 3 + s;' % (b, ', '.join(ns), ret, r.choice(['=', '=', ', '.join('%s = %s' % (x, x) for x in ns)]), self.use(ns))
        else: body = 'int s = 1; for (int i = 0; i < 2; ++i) ([&] { %s [%s] = %s; static int n = 0; n += %s; s = s * 3 + n + i; }(), ...); return s;' % (b, ', '.join(ns), 't', ret)
        self.decls.append('template<class... T> int %s(%s) { %s }' % (f, take, body))
        ws = [self.whole(n) for _ in range(r.randint(1, 3))]
        args = []
        for t, i, _ in ws:
            w = self.name('w')
            self.lines.append('%s%s %s%s;' % (r.choice(['', '', 'const ']), t, w, i))
            args.append(w if r.random() < .7 or 'T&...' in take else 'mv(%s)' % w if r.random() < .5 else '%s%s' % (t, i))
        self.lines.append('printf("%s %%d\\n", %s(%s));' % (f, f, ', '.join(args)))
        for a in args:
            if a.startswith('w'):
                more = self.names(n)
                self.lines.append('{ %s [%s] = %s; printf("%%d\\n", sum(%s)); }' % (self.r.choice(['auto&', 'const auto&', 'auto']), ', '.join(more), a, ', '.join(more)))

    # Bindings of one thing, given on as a pack.
    def given(self):
        r = self.r
        t, i, n = self.whole()
        w, ns = self.name('w'), self.names(n)
        b = self.bind()
        pre = '%s%s %s%s; ' % (r.choice(['', '', 'const ', 'static ']), t, w, i)
        src = w if b == 'auto&' or r.random() < .6 else r.choice(['mv(%s)' % w, '%s%s' % (t, i)])
        out = pre + '%s [%s] = %s; ' % (b, ', '.join(ns), src)
        for x in ns:
            if r.random() < .5: out += 'SHOW(%s); ' % x
        k = r.randrange(6)
        if k == 0: out += 'show(%s); ' % ', '.join(r.choice([x, x, 'mv(%s)' % x, 'fwd<decltype(%s)>(%s)' % (x, x)]) for x in ns)
        elif k == 1: out += '[&](auto&&... p) { ((printf("%%d ", K(p) + val(p))), ...); auto q = [p...] { return sum(p...); }; printf("%%d ", q()); }(%s); ' % ', '.join(ns)
        elif k == 2: out += 'auto l = [%s]<class... Q>(Q... q) { return sum(%s) + (q + ... + 0) + static_cast<int>(sizeof...(Q)); }; printf("%%d ", l(1, 2L)); ' % (r.choice(['&', '=', ', '.join(ns), ', '.join('&' + x for x in ns)]), ', '.join(ns))
        elif k == 3: out += '[&]<size_t... I>(Seq<I...>) { ((printf("%%d ", static_cast<int>(I) * %s)), ...); }(Upto<%d>{}); ' % (self.use(ns), r.randint(0, 3))
        elif k == 4: out += 'auto mk = [&] { return Tup<%s>{{%s}}; }; auto [%s] = mk(); printf("%%d ", %s); ' % (', '.join('__remove_cvref(decltype(%s))' % x for x in ns), ', '.join('{%s}' % x for x in ns), ', '.join(x + 'x' for x in ns), self.use([x + 'x' for x in ns]))
        else: out += 'printf("%%d ", %s); ' % self.use(ns)
        self.lines.append('{ %sprintf("| "); } printf("\\n");' % out)

    # A member of a class template that has a pack.
    def member(self):
        r = self.r
        c, n = self.name('C'), r.randint(1, 3)
        ns = self.names(n)
        ws = [self.elem()[0] for _ in range(n)]
        w = r.choice(['Tup', 'Free', 'Vals'])
        b = self.bind()
        self.decls.append('template<class... T> struct %s { %s<T...> t; int z = [this] { auto& [%s] = t; return %s; }(); int go() { %s [%s] = t; return [&, this] { return %s + z; }(); } template<class... U> int more(U... u) const { const auto& [%s] = t; return ((%s + u) + ... + z); } static int st(%s<T...> p) { auto&& [%s] = mv(p); return sum(%s); } };' % (
            c, w, ', '.join(ns), self.use(ns), b, ', '.join(ns), self.use(ns), ', '.join(ns), self.use(ns), w, ', '.join(ns), ', '.join(ns)))
        v = self.name('v')
        init = '{{%s}}' % ', '.join('{%d}' % r.randint(1, 9) for _ in range(n))
        self.lines.append('%s<%s> %s{%s}; printf("%%d %%d %%d %%d\\n", %s.z, %s.go(), %s.more(1, 2), %s<%s>::st(%s));' % (c, ', '.join(ws), v, init, v, v, v, c, ', '.join(ws), init))

    # In constants.
    def constant(self):
        r = self.r
        f = self.name('k')
        n = r.randint(1, 3)
        ns = self.names(n)
        b = self.bind()
        ws = [self.whole(n) for _ in range(r.randint(1, 3))]
        body = r.choice(['return ([&] { %s [%s] = t; return sum(%s); }() + ... + 0);', 'int s = 0; ((s = s * 3 + [](auto& q) { %s [%s] = q; auto l = [=] { return sum(%s); }; return l(); }(t)), ...); return s;',
                         'int s = 1; auto g = [&s](auto& q) { %s [%s] = q; s = s * 2 + sum(%s); return s; }; return (g(t) + ... + 0);']) % (b, ', '.join(ns), ', '.join(ns))
        self.decls.append('template<class... T> constexpr int %s(T... t) { %s }' % (f, body))
        args = ', '.join('%s%s' % (t, i) for t, i, _ in ws)
        self.lines.append('{ constexpr int c = %s(%s); int d = %s(%s); printf("%%d %%d\\n", c, d); }' % (f, args, f, args))

    # A loop over an array of what is bound; and a binding in a condition, assigned through.
    def loop(self):
        r = self.r
        n = r.randint(1, 3)
        ts = [self.elem()[0].replace('const ', '') for _ in range(n)]
        w = r.choice(['Tup', 'Free'])
        a, ns = self.name('a'), self.names(n)
        els = ', '.join('{{%s}}' % ', '.join('{%d}' % r.randint(1, 9) for _ in range(n)) for _ in range(r.randint(1, 3)))
        b = r.choice(['auto', 'auto&', 'auto&&', 'const auto&'])
        up = 'if constexpr (requires { %s = %s; }) { %s = %s; } ' % (ns[0], ns[-1], ns[0], ns[-1]) if b in ('auto&', 'auto&&') and ts[0] == ts[-1] else ''
        self.lines.append('{ %s<%s> %s[] = {%s}; for (%s [%s] : %s) { %sprintf("%%d ", %s); if (val(%s) == 4) continue; [&](auto... m) { printf("%%d ", (m + ... + val(%s))); }(1, 2); } for (const auto& [%s] : %s) printf("%%d ", sum(%s)); } printf("\\n");' % (
            w, ', '.join(ts), a, els, b, ', '.join(ns), a, up, self.use(ns), ns[0], ns[-1], ', '.join(ns), a, ', '.join(ns)))

    def program(self):
        for _ in range(self.r.randint(3, 6)): self.r.choice([self.each, self.each, self.given, self.given, self.member, self.constant, self.loop])()
        return PRE + '\n'.join(self.decls) + '\nint run() {\n  ' + '\n  '.join(self.lines) + '\n  return gi;\n}\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d\n%s' % (seed, i, Gen(random.Random(seed * 100003 + i)).program()))


main()
