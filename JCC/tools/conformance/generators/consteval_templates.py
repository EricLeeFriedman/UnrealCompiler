# consteval_templates.py SEED COUNT: templates with consteval parts: functions, constructors, conversions and operators that are consteval in
# templates, members of class templates and lambdas; constexpr templates that become consteval by what they call; "if consteval"; and their
# values as template arguments, default arguments, initializers of members and variables, array bounds, and elements of packs. Every function
# that may run at both times says which it was, so a call worked out at the wrong time is seen.
import random, sys

PRE = r'''
using size_t = decltype(sizeof 0);
extern "C" int printf(const char*, ...);
template<int N> struct Num { static constexpr int v = N; };
template<auto V> struct Val { static constexpr auto v = V; static int n() { static int k = 0; return ++k; } };
template<class A, class B> inline constexpr bool same = false; template<class A> inline constexpr bool same<A, A> = true;
struct P2 { int x; int y = 3; constexpr bool operator==(const P2&) const = default; };
template<size_t N> struct Str { char s[N]{}; consteval Str(const char (&t)[N]) { for (size_t i = 0; i < N; ++i) s[i] = t[i]; } constexpr int sum() const { int r = 0; for (char c : s) r += c; return r; } };
constexpr int when(int a) { if consteval { return a + 1000; } else { return a + 2000; } }
template<class T> constexpr int whent(T a) { if (__builtin_is_constant_evaluated()) return static_cast<int>(a) + 3000 + static_cast<int>(sizeof(T)); return static_cast<int>(a) + 4000 + static_cast<int>(sizeof(T)); }
static int id(int x) { return x; }
inline int log_count = 0;
'''


class Gen:
    def __init__(self, r, cxx23):
        self.r, self.cxx23, self.k = r, cxx23, 0
        self.known = []  # those of `const` that may be used now: not what is being declared
        self.const = []  # expressions that are constants, with @ for a constant int
        self.runs = []   # expressions that need not be, with @ for any int

    def n(self):
        self.k += 1
        return self.k

    # A constant int.
    def c(self, depth=1, names=()):
        r = self.r
        if names and r.random() < .5: return r.choice(names)
        if depth > 0 and self.known and r.random() < .75: return r.choice(self.known).replace('@', self.c(depth - 1, names))
        k = r.randint(1, 9)
        return r.choice([str(k), str(k), 'when(%d)' % k, 'Num<%d>::v' % k, 'whent(%d)' % k, "whent('a')", 'P2{%d}.y' % k])

    # Any int, where `names` are the variables there are.
    def e(self, depth, names=()):
        r = self.r
        if depth <= 0 or r.random() < .2: return r.choice(list(names) * 2 + [self.c(1), 'id(%d)' % r.randint(1, 9)])
        kind = r.randrange(5)
        if kind == 0 and self.runs: return r.choice(self.runs).replace('@', self.e(depth - 1, names))
        if kind == 1: return '(%s + %s)' % (self.e(depth - 1, names), self.e(depth - 1, names))
        if kind == 2: return 'when(%s)' % self.e(depth - 1, names)
        if kind == 3: return '(%s & 1 ? %s : %s)' % (self.e(depth - 1, names), self.e(depth - 1, names), self.c())
        return self.c(2)

    def decl(self):
        r, n = self.r, self.n()
        T = r.choice(['int', 'char', 'long long', 'short', 'unsigned'])
        self.known = list(self.const)
        c = self.c
        kind = r.randrange(26)
        if kind == 0:
            self.const += ['f%d(@)' % n, 'f%d<%s>(@)' % (n, T)]
            return 'template<class T> consteval int f%d(T a) { %s return static_cast<int>(a) * 2 + static_cast<int>(sizeof(T)) + when(%s); }' % (n, r.choice(['', 'static_assert(sizeof(T) != 3);', 'T b = a; b += T(1); a = b;']), c())
        if kind == 1:
            self.const += ['f%d<%s>()' % (n, c(0)), 'f%d<%d, %s>()' % (n, r.randint(1, 9), T)]
            return 'template<int N, class T = %s> consteval int f%d(T t = T(%s)) { if constexpr (N > 5) return N + when(1) + static_cast<int>(t); else return whent(t) - N; }' % (T, n, c())
        if kind == 2:
            self.const += ['f%d(@)' % n, 'f%d(@, @)' % n, 'f%d<%d>(@)' % (n, r.randint(1, 5)), "f%d(@, 'c', 5LL)" % n]
            return 'template<int K = %d, class... T> consteval int f%d(T... a) { int s = K; ((s = s * 3 + static_cast<int>(a) + static_cast<int>(sizeof(a))), ...); return s %% 9973; }' % (r.randint(1, 9), n)
        if kind == 3:
            self.const += ['C%d<%s>(@).v' % (n, T), 'C%d(@).get()' % n, 'C%d<%s>::make(@).v' % (n, T), 'static_cast<int>(C%d<%s>(@))' % (n, T)]
            self.runs += ['C%d<%s>(@).twice(@)'.replace('(@).', '(%s).' % c(0)) % (n, T)]
            return ('template<class T> struct C%d { T v; consteval C%d(T a, int b = %s) : v(static_cast<T>(a + b)) {} consteval int get() const { return static_cast<int>(v) + 1; } static consteval C%d make(T a) { return C%d(a, 1); } '
                    'consteval operator int() const { return static_cast<int>(v) * 2; } constexpr int twice(int k) const { return static_cast<int>(v) * 2 + when(k); } };') % (n, n, c(), n, n)
        if kind == 4:
            self.runs += ['g%d(%s)' % (n, c(0)), 'g%d(%s, @)' % (n, c(0))]
            return 'struct I%d { int v; %sconsteval I%d(%s a) : v(static_cast<int>(a) + when(%d)) {} }; %sint g%d(I%d i, int k = %s) { return i.v * 3 + k; }' % (n, 'template<class T> ' if r.random() < .5 else '', n, 'T' if False else 'int', r.randint(1, 9), r.choice(['constexpr ', 'inline ', '']), n, n, c()) if r.random() < .5 else \
                   'struct I%d { int v; template<class T> consteval I%d(T a) : v(static_cast<int>(a) + static_cast<int>(sizeof(T)) + when(%d)) {} }; %sint g%d(I%d i, int k = %s) { return i.v * 3 + k; }' % (n, n, r.randint(1, 9), r.choice(['constexpr ', 'inline ', '']), n, n, c())
        if kind == 5:
            self.const += ['f%d<"a%s">()' % (n, 'b' * r.randint(0, 5)), 'f%d<"xy", @>()' % n]
            return 'template<Str S, int K = %s> consteval int f%d() { return S.sum() + K + static_cast<int>(sizeof(S)); }' % (c(), n)
        if kind == 6:
            self.const += ['v%d<%s>' % (n, T), 'v%d<%s, @>' % (n, T)]
            return 'template<class T, int K = %s> constexpr int v%d = [](auto a) consteval { return static_cast<int>(a) + static_cast<int>(sizeof(T)) + when(K %% 7); }(%s);' % (c(), n, c())
        if kind == 7:
            self.const += ['m%d(@)' % n, 'm%d(\'b\')' % n]
            return 'template<class T> constexpr int m%d(T a) { return %s + static_cast<int>(sizeof(T)); }' % (n, self.escalate('a'))
        if kind == 8:
            self.const += ['l%d(@)' % n, "l%d('c')" % n]
            return 'constexpr auto l%d = [](auto a) %s{ return static_cast<int>(a) * 2 + %s; };' % (n, r.choice(['consteval ', 'consteval ', '']), self.escalate('a') if r.random() < .5 else 'when(%d)' % n)
        if kind == 9:
            self.runs += ['D%d<%s>{}.sum()' % (n, T), 'D%d<%s>{%s}.sum()' % (n, T, c(0)), 'D%d<%s>().arr()' % (n, T)]
            return 'template<class T> struct D%d { int a = %s; int b = %s + static_cast<int>(sizeof(T)); T t = static_cast<T>(%s); static constexpr int s = %s; constexpr int sum() const { return a * 5 + b * 3 + static_cast<int>(t) + s; } int arr() const { int x[(%s) %% 7 + 1] = {}; return static_cast<int>(sizeof(x)) + x[0]; } };' % (n, c(), c(), c(), c(), c())
        if kind == 10:
            self.runs += ['h%d<%s>()' % (n, T), 'h%d(@)' % n, "h%d(static_cast<short>(@), @)" % n]
            return 'template<class T = %s> %sint h%d(T a = static_cast<T>(%s), int b = %s) { return static_cast<int>(a) * 3 + b + %s; }' % (T, r.choice(['', 'constexpr ', 'inline ']), n, c(), c(), c())
        if kind == 11:
            self.const += ['static_cast<int>(sizeof(X%d<@>))' % n, 'X%d<@>::v' % n]
            return 'template<int N> struct X%d { char c[(N %% 11 + 11) %% 11 + 1]; static consteval int of() { return N * 2 + when(3); } static constexpr int v = of(); };' % n
        if kind == 12:
            self.const += ['p%d<%s>(@)' % (n, ', '.join(c(0) for _ in range(r.randint(0, 4)))), 'p%d<1, 2>(@)' % n]
            return 'template<int... I> consteval int p%d(int k) { int a[] = {k, (I + k)...}; int s = 0; for (int x : a) s = s * 2 + x; return (s + ... + when(I)) %% 9973; }' % n
        if kind == 13:
            self.runs += ['q%d(@)' % n, "q%d('d')" % n, 'q%d<%s>(@)' % (n, T)]
            return 'template<class T> int q%d(T a) { static int k = %s; constexpr int c = %s; k += c; auto f = [&](int z = %s) { return z + k + static_cast<int>(a); }; return f() + f(%s); }' % (n, c(), c(1), c(), self.e(1, ['static_cast<int>(a)']))
        if kind == 14:
            self.const += ['(O%d<int>{@} + O%d<int>{@}).v' % (n, n), 'O%d<int>{@}[@]' % n, 'O%d<int>{@}(@, 2)' % n, '(O%d<int>{@} == O%d<int>{3} ? 1 : 2)' % (n, n)]
            return ('template<class T> struct O%d { T v; consteval O%d operator+(O%d o) const { return {v + o.v}; } consteval int operator[](T i) const { return static_cast<int>(v * i) %% 997; } template<class U> consteval int operator()(T a, U b) const { return static_cast<int>(a - b) + static_cast<int>(sizeof(U)); } '
                    'friend consteval bool operator==(O%d a, O%d b) { return a.v == b.v; } };') % (n, n, n, n, n)
        if kind == 15:
            self.const += ['Val<w%d(@)>::v.x' % n, 'w%d(@).y' % n, 'Val<w%d(@)>::v.y' % n]
            self.runs += ['Val<w%d(%s)>::n()' % (n, c(0))]
            return 'template<class T> consteval P2 w%d(T a) { return P2{static_cast<int>(a) %% 5, %s %% 7}; }' % (n, c())
        if kind == 16:
            self.const += ['B%d<%s>::k' % (n, T), 'B%d<%s>().all(@)' % (n, T)]
            return 'template<class T> struct A%d { consteval int base(int k) const { return k + static_cast<int>(sizeof(T)) + when(2); } }; template<class T> struct B%d : A%d<T> { using A%d<T>::base; static constexpr int k = A%d<T>{}.base(%s); constexpr int all(int q) const { return %s; } };' % (n, n, n, n, n, c(), r.choice(['this->base(q)', 'base(4) + q', 'A%d<T>::base(5) + when(q)' % n]))
        if kind == 17:
            self.const += ['z%d(@)' % n]
            self.runs += ['z%d(@)' % n]
            return 'template<class T> constexpr int z%d(T a) { if consteval { return %s; } else { return static_cast<int>(a) + 7; } }' % (n, self.escalate('a') if False else 'static_cast<int>(a) + when(%d)' % n)
        if kind == 18:
            self.const += ['E%d<@>::two' % n, 'static_cast<int>(E%d<@>::one)' % n]
            return 'template<int N> struct E%d { enum { one = when(N %% 100), two = one + %s }; };' % (n, c())
        if kind == 19:
            D = r.choice(['double', 'float'])
            self.runs += ['static_cast<int>(F%d<%s>{%s} * 2)' % (n, T, c(0)), 'static_cast<int>(d%d(%s) * 4)' % (n, c(0)), 'static_cast<int>(static_cast<double>(F%d<%s>{%s}))' % (n, T, c(0))]
            return 'template<class T> consteval %s d%d(T a) { return static_cast<%s>(a) / 4 + when(%s); } template<class T> struct F%d { int v; consteval operator double() const { return v * 0.5 + when(v); } };' % (D, n, D, c(), n)
        if kind == 20:
            self.runs += ['s%d(%s)[@ & 1]' % (n, c(0)), 's%d<%s>(%s)[1]' % (n, T, c(0)), '*o%d<%s>(%s)' % (n, T, c(0))]
            return 'template<class T> consteval const char* s%d(T a) { return static_cast<int>(a) %% 2 ? "odd" : "even"; } template<class T> inline int at%d[4] = {1, %s, 3, 4}; template<class T> consteval int* o%d(T a) { return &at%d<T>[(static_cast<int>(a) %% 4 + 4) %% 4]; }' % (n, n, c(), n, n)
        if kind == 21:
            self.runs += ['H%d<%s>(@).all()' % (n, T), 'H%d<%s>().all()' % (n, T)]
            return 'template<class T> struct K%d { T t; int u = %s; consteval K%d(int a) : t(static_cast<T>(a)) {} consteval K%d(int a, int b) { t = static_cast<T>(a - b); u += when(a); } }; template<class T> struct H%d : K%d<T> { K%d<T> m{%s, %s}; int z; H%d(int a = 1) : K%d<T>(%s), z(a) {} int all() const { return static_cast<int>(this->t) + this->u * 2 + static_cast<int>(m.t) * 3 + m.u + z; } };' % (n, c(), n, n, n, n, n, c(), c(), n, n, c())
        if kind == 22:
            self.runs += ['t%d(%s)' % (n, c(0)), 't%d<%s>(%s)' % (n, T, c(0)), 'u%d(%s)' % (n, c(0))]
            return 'template<class T> struct L%d { int v; consteval operator int() const { return v + when(3); } }; template<class T> int t%d(T a, const int& b = L%d<T>{%s}) { int k = L%d<T>{%s}; return static_cast<int>(a) + b * 2 + k; } struct J%d { int v; consteval J%d(int a) : v(when(a)) {} }; inline int u%d(const J%d& a, J%d b = %s) { return a.v - b.v * 2; }' % (n, n, n, c(), n, c(), n, n, n, n, n, c())
        if kind == 23:
            self.const += ['x%d(@)' % n, 'x%d(@, 2, @)' % n]
            return 'template<class T> consteval int y%d(T a) { return static_cast<int>(a) %% 100 + when(1); } template<class... T> constexpr int x%d(T... a) { return (y%d(a) + ... + %s); }' % (n, n, n, c())
        if kind == 24:
            self.const += ['i%d(@)' % n]
            return 'template<class T> constexpr int i%d(T a) { if constexpr (sizeof(T) %s 4) { return %s; } else { int k = %s; return whent(a) + k; } }' % (n, r.choice(['<', '==', '>']), self.escalate('a'), self.escalate('sizeof(a)'))
        self.const += ['r%d<%d>(@)' % (n, r.randint(1, 6))]
        return 'template<int N> consteval int r%d(int a) { if constexpr (N == 0) return a; else return (r%d<N - 1>(a) * 3 + %s) %% 9973; }' % (n, n, c())

    # A use of the parameter `a` as a constant, where there is a consteval function to give it to.
    def escalate(self, a):
        fs = [x for x in self.known if x.startswith('f') and x.endswith('(@)') and '<' not in x]
        return self.r.choice(fs).replace('@', a) if fs else 'static_cast<int>(%s) + when(%s)' % (a, a)

    def program(self):
        r = self.r
        decls = [self.decl() for _ in range(r.randint(4, 9))]
        self.known = self.const
        lines = []
        for x in range(r.randint(3, 6)): lines.append('  printf("= %%d\\n", static_cast<int>(%s));' % self.c(3))
        for x in range(r.randint(4, 8)): lines.append('  printf("= %%d\\n", static_cast<int>(%s));' % self.e(3, ['v', 'v']))
        for x in range(r.randint(1, 3)):
            lines.append(r.choice(['  { constexpr int k = %s; static_assert(k == (%s)); printf("k %%d\\n", k); }', '  { static const int k = %s; printf("s %%d %%d\\n", k, static_cast<int>(%s)); }',
                                   '  { constinit static int k = %s; k += %s; printf("i %%d\\n", k); }', '  { int k[] = {%s, %s}; printf("a %%d %%d\\n", k[0], k[1]); }',
                                   '  switch (v) { case (%s) %% 5 + 3: printf("c\\n"); break; default: printf("d %%d\\n", %s); }']) % ((lambda q: (q, q))(self.c(2))))
        g = ['int start0 = %s;' % self.e(2), 'constinit int start1 = %s;' % self.c(2), 'inline constexpr int start2 = %s;' % self.c(2)]
        lines.append('  printf("g %d %d %d\\n", start0, start1, start2);')
        return PRE + '\n'.join(decls + g) + '\nint run() {\n  int v = id(4);\n' + '\n'.join(lines) + '\n  return 0;\n}\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        r = random.Random(seed * 100003 + i)
        print('%%%% %d_%d\n// C++23\n%s' % (seed, i, Gen(r, True).program()))


main()
