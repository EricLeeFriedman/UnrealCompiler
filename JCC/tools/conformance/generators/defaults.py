# defaults.py SEED COUNT: what is written once and evaluated at each use: default arguments (of functions, templates, member functions,
# constructors, virtual functions, inherited constructors, call operators) and default member initializers (of classes, class templates,
# unions, bases and nested aggregates, with braces left out and designators), holding lambdas, consteval calls, statics, exceptions,
# __builtin_LINE and one another. In a constant program every use is worked out while compiling too, and must agree.
import os, random, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import combine

MORE = '''consteval int now(int x) { return x * 3 + 1; }
consteval int line(int l = __builtin_LINE()) { return l & 7; }
constexpr int where() { if (__builtin_is_constant_evaluated()) return 1; return 2; }
struct Imm { int v; consteval Imm(int x, int y = now(2)) : v(x * y) {} };
constexpr int imm(Imm i, Imm j = 3) { return i.v - j.v; }
template<int N> struct Lit { char s[N]; int n = N; consteval Lit(const char (&t)[N]) : s() { for (int i = 0; i < N; ++i) s[i] = t[i]; } };
template<Lit A> consteval int length() { return A.n + A.s[0] % 10; }
template<class T> constexpr T made(T t = T(7), int k = sizeof(T)) { return t + k; }
'''


class Gen(combine.Gen):
    def __init__(self, r, constant):
        super().__init__(r, constant)
        self.pack, self.locals = '', []
        self.uses = []     # expressions that use what is declared so far; '@' is a number

    def small(self, names):
        r = self.r
        k = r.randint(1, 9)
        return r.choice([lambda: str(k), lambda: 'now(%d)' % k, lambda: 'line()', lambda: 'imm(%d)' % k, lambda: 'imm(%d, %d)' % (k, k + 1), lambda: 'length<"a%s">()' % ('b' * (k % 4)),
                         lambda: 'made<%s>()' % r.choice(['int', 'short', 'long long']), lambda: 'made(%d)' % k] + [lambda: r.choice(names)] * (3 if names else 0) +
                        ([lambda: r.choice(self.uses).replace('@', str(k))] * 3 if self.uses else []))()

    # An expression where no local variable can be captured: with `names` it is in a class, whose members those are.
    def body(self, names, depth, inside):
        r = self.r
        if depth <= 0 or r.random() < .35: return self.small(names)
        x = self.name('v')
        kept = self.locals
        self.locals = [x]
        inner = self.e(depth, [x] + names, 'int')
        self.locals = kept
        head = r.choice(['[&]', '[this]', '[=, this]', '[&, this]']) if inside else '[]'
        return r.choice([
            lambda: '%s(int %s) { return %s; }(%s)' % (head, x, inner, self.small(names)),
            lambda: '%s(auto %s) { return %s; }(%s)' % (head, x, inner, self.small(names)),
            lambda: '%s(int %s = %s) { return %s; }()' % (head, x, self.small([]), inner),
            lambda: '%s(auto... a) { int %s = (0 + ... + a); return %s; }(%s, %s)' % (head, x, inner, self.small(names), self.small(names)),
            lambda: '%s<class T = int>(T %s) { if consteval { return %s; } else { return %s; } }(%s)' % (head, x, inner, inner, self.small(names)) if False else '%s<class T = int>(int %s) { T t = %s; return t; }(%s)' % (head, x, inner, self.small(names)),
            lambda: '(%s + %s)' % (self.small(names), self.small(names)),
            lambda: 'L(%s).get()' % self.small(names),
            lambda: 'Agg{.a = %s}.c[1]' % self.small(names),
        ])()

    def declare(self, i):
        r = self.r
        cx = 'constexpr ' if self.constant else ''
        d = lambda: self.body([], r.randint(0, 2), False)
        m = lambda *names: self.body(list(names), r.randint(0, 2), True)
        n = 'D%d' % i
        kind = r.randrange(13)
        if kind == 0:
            self.added = ['%s(@)' % n, '%s()' % n, '%s(@, @)' % n]
            return '%sint %s(int a = %s, int b = %s, const L& c = L(%s)) { return a * 5 + b * 3 + c.v; }' % (cx, n, d(), d(), self.small([]))
        if kind == 1:
            self.added = ['%s(@)' % n, "%s<char>('a')" % n, '%s<int, 2>(@, @)' % n]
            return 'template<class T, int N = %s> %sint %s(T a, int b = %s + N, T c = T(%s)) { return a + b * 3 + c + N; }' % (r.choice(['now(1)', 'line()', 'sizeof(T)', '[](int k) { return k; }(3)']), cx, n, d(), d())
        if kind == 2:
            self.added = ['%s{}.sum()' % n, '%s{@}.sum()' % n, '%s{.b = @}.sum()' % n, '%s{@, @}.sum()' % n, '%s().sum()' % n]
            return 'struct %s { int a = %s; int b = %s; L c{%s}; int d[2] = {%s, %s}; %sint sum() const { return a + b * 3 + c.v * 5 + d[1]; } };' % (n, m(), m('a'), m('a', 'b'), self.small(['a']), m('c.v'), cx)
        if kind == 3:
            self.added = ['%s<int>{}.sum()' % n, '%s<short>{@}.sum()' % n, '%s<long long>().sum()' % n, '%s<int>{.b = @}.sum(@)' % n]
            return 'template<class T> struct %s { T a = static_cast<T>(%s); int b = static_cast<int>(a + %s); Box<T> c{static_cast<T>(%s)}; %sint sum(int k = %s) const { return static_cast<int>(a + b * 3 + c.x) + k; } };' % (n, m(), m('b' if False else '2'), self.small(['b']), cx, d())
        if kind == 4:
            self.added = ['%s().n' % n, '%s(@).n' % n, '%s(@, @).n' % n, '[] { %s x[2] = {{@}}; return x[0].n + x[1].n; }()' % n]
            return 'struct %s { int k = %s; int n; %s%s(int a = %s, int b = %s) : n(a + b * 2 + k) {} };' % (n, m(), cx, n, d(), d())
        if kind == 5:
            self.added = ['%s(@).sum()' % n, '%s(@, @).sum()' % n, '%s{@}.sum()' % n]
            return 'struct %sB { int n; int e = %s; %s%sB(int a, int b = %s) : n(a - b) {} };\nstruct %s : %sB { using %sB::%sB; int f = %s; L g = %s; %sint sum() const { return n + e * 3 + f * 5 + g.v; } };' % (n, m(), cx, n, d(), n, n, n, n, m('n', 'e'), m('f'), cx)
        if kind == 6:
            self.added = ['static_cast<const %sB&>(%s{}).f()' % (n, n), '%s{}.f()' % n, 'static_cast<const %sB&>(%s{}).f(@)' % (n, n)]
            return 'struct %sB { %svirtual int f(int k = %s) const { return k; } %svirtual ~%sB() {} };\nstruct %s : %sB { int q = %s; %sint f(int k = %s) const override { return k * 3 + q; } };' % (n, cx, d(), cx, n, n, n, m(), cx, d())
        if kind == 7:
            self.added = ['%s(@)' % n, '%s()' % n]
            return '%sauto %s = [k = %s](int a = %s, auto... r) { return a * 2 + k + static_cast<int>(sizeof...(r)); };' % (cx or 'static ', n, self.small([]), d())
        if kind == 8:
            self.added = ['%s{}.in.b' % n, '%s{{@}}.sum()' % n, '%s{@, @}.sum()' % n, '%s{.o = @}.sum()' % n]
            return 'struct %s { struct In { int a = %s; int b = a + 1; } in; int o = in.b + %s; In arr[2] = {{o}, {}}; %sint sum() const { return in.a + o * 3 + arr[0].b + arr[1].a; } };' % (n, self.small([]), self.small([]), cx)
        if kind == 9:
            self.added = ['%s{}.a' % n, '%s{.a = @}.a' % n]
            return 'union %s { %s };' % (n, 'int a = %s; short s;' % m())
        if kind == 10:
            self.added = ['%s<now(2)>' % n, '%s<@>' % n, '(%s<@> + %s<1>)' % (n, n)]
            return 'template<int N> %s int %s = %s + N;' % ('constexpr' if self.constant else 'inline', n, d())
        if kind == 11:
            self.added = ['%s<int>::go(@)' % n, '%s<char>::go()' % n, '%s<int>{}.of(@)' % n]
            return 'template<class T> struct %s { static %sint go(int a = %s, int b = sizeof(T)) { struct In { int x = %s; int y = x * 2; }; return a + b + In{}.y + In{b}.y; } T t = %s; %sint of(auto k, int z = %s) const { return k + z + t; } };' % (n, cx, d(), self.small([]), self.small([]), cx, d())
        self.added = ['%s{}.sum()' % n, '%s{@, @}.sum()' % n, '%s(@).sum()' % n]
        return 'struct %s { int a; int b; %s%s() : %s(%s) {} %s%s(int x, int y = %s) : a(x), b(y) {} %sint sum() const { return get(a); } %sint get(int k, int z = %s) const { return k * z + b; } };' % (n, cx, n, n, d(), cx, n, d(), cx, cx, d())


def program(r):
    constant = r.random() < .4
    g = Gen(r, constant)
    decls = []
    for i in range(r.randint(2, 5)):
        decls.append(g.declare(i))
        g.uses += g.added
    text = '// C++23\n' + combine.PRE + (combine.QUIET if constant else combine.TRACED) + combine.COMMON + MORE + '\n'.join(decls) + '\nint run() {\n'
    for _ in range(r.randint(4, 8)):
        c = r.choice(g.uses)
        while '@' in c: c = c.replace('@', str(r.randint(0, 9)), 1)
        text += '  printf("= %%d\\n", static_cast<int>(%s));\n' % c
        if constant: text += '  { constexpr int k = %s; printf("k %%d\\n", k); }\n' % c
        elif r.random() < .3: text += '  for (int i = 0; i < 2; ++i) printf("= %%d\\n", static_cast<int>(%s));\n' % c
    if not constant: text += '  printf("live %d\\n", live);\n'
    return text + '  return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(program(random.Random(seed * 100003 + i)))
