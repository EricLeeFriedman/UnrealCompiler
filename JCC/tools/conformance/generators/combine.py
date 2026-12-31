# combine.py SEED COUNT: language features put inside one another. Each feature is a way to write a number that has another number
# in it (a lambda, a binding, an exception, a statement expression, a local class, a designated initializer, a pointer to member, ...);
# they are nested at random, in a plain function, a function template, a member of a class template, a generic lambda, a constructor's
# initializer or a default argument. In a constant program every function is worked out while compiling too, and must agree.
import random, sys

PRE = '''using size_t = decltype(sizeof 0);
extern "C" int printf(const char*, ...);
namespace std { template<class E> class initializer_list { const E* b; const E* e; public: constexpr initializer_list() : b(0), e(0) {} constexpr const E* begin() const { return b; } constexpr const E* end() const { return e; } constexpr size_t size() const { return e - b; } }; }
'''
TRACED = '''static int live; static void ev(const char* s, int a) { printf("%s%d ", s, a); }
struct L { int v; L(int x) : v(x) { ++live; ev("c", v); } L(const L& o) : v(o.v + 1) { ++live; ev("k", v); } L(L&& o) noexcept : v(o.v) { o.v = -1; ++live; ev("m", v); } L& operator=(const L& o) { v = o.v; ev("a", v); return *this; } ~L() { --live; ev("d", v); } int get() const& { return v; } int get() && { return v + 100; } };
static int id(int x) { ev("i", x); return x; }
'''
QUIET = '''struct L { int v; constexpr L(int x) : v(x) {} constexpr L(const L& o) : v(o.v + 1) {} constexpr L(L&& o) noexcept : v(o.v) { o.v = -1; } constexpr L& operator=(const L& o) { v = o.v; return *this; } constexpr ~L() { v = 0; } constexpr int get() const& { return v; } constexpr int get() && { return v + 100; } };
constexpr int id(int x) { return x; }
'''
COMMON = '''template<class A, class B> struct Pair { A a; B b; }; template<class A, class B> Pair(A, B) -> Pair<A, B>;
template<class A> struct Box { A x; constexpr Box(A y) : x(static_cast<A&&>(y)) {} constexpr A& ref() { return x; } template<class U> constexpr operator U() const { return static_cast<U>(x); } };
struct Agg { int a = 4; int b = a + 1; int c[2] = {b, 7}; };
struct Bits { int x : 5; unsigned y : 7; int z; };
struct Base { int n; constexpr Base(int k) : n(k) {} constexpr virtual int f(int k) const { return n + k; } constexpr virtual ~Base() {} constexpr int plain(int k) { return n * 2 + k; } };
struct Side { int s = 3; constexpr virtual int g(int k = 6) const { return s - k; } constexpr virtual ~Side() {} };
struct Der : Side, Base { using Base::Base; constexpr int f(int k) const override { return n - k; } constexpr int g(int k = 9) const override { return s + n + k; } };
template<class U> constexpr U thru(U u) { return u; }
template<class U> constexpr U&& fwd(U&& u) { return static_cast<U&&>(u); }
constexpr int sum() { return 0; } template<class A, class... As> constexpr int sum(A a, As... as) { return a + sum(as...) * 2; }
template<int N> struct Num { static constexpr int v = N; }; template<auto F> constexpr int call(int x) { return F(x); }
struct Vec { int x; constexpr Vec operator+(Vec o) const { return {x + o.x}; } constexpr bool operator==(const Vec&) const = default; constexpr int operator[](int i) const { return x * i; } constexpr int operator()(int i) const { return x - i; } constexpr const Vec* operator->() const { return this; } constexpr explicit operator bool() const { return x & 1; } };
constexpr int operator""_n(unsigned long long k) { return static_cast<int>(k) + 1; }
enum class Hue : short { r = 2, g, b };
'''


class Gen:
    def __init__(self, r, constant):
        self.r, self.constant, self.n = r, constant, 0
        self.in_argument = False

    def name(self, k='x'):
        self.n += 1
        return k + str(self.n)

    def leaf(self, names):
        r = self.r
        return r.choice(names + [str(r.randint(0, 9)), 'id(%d)' % r.randint(1, 9), '%d_n' % r.randint(1, 5), 'static_cast<int>(Hue::%s)' % r.choice('rgb')] + names)

    # The body of a lambda that is a template argument: it captures nothing, and names only its parameter `x`. (No static in it: in a
    # generic lambda clang 20 makes two variables of one, and constructs the other.)
    def argument(self, depth, x):
        kept = self.in_argument, self.pack, self.locals
        self.in_argument, self.pack, self.locals = True, None, [x]
        body = self.e(depth, [x], 'int')
        self.in_argument, self.pack, self.locals = kept
        return body

    # A number with others in it. `names`: the variables that can be named there. `T`: how "int" is written there.
    def e(self, depth, names, T):
        r = self.r
        if depth <= 0: return self.leaf(names)
        sub = lambda more=(): self.e(depth - 1, names + list(more), T)
        few = lambda more=(): self.e(r.choice([0, 0, 1]) if depth > 1 else 0, names + list(more), T)
        n = self.name; k = r.randint(1, 9)
        x, y, z = n(), n(), n()
        ways = [
            lambda: '[&] { return %s; }()' % sub(),
            lambda: '[&](auto %s) { return %s + %s; }(%s)' % (x, x, sub([x]), few()),
            lambda: '[=](%s %s) mutable { %s += %d; return %s; }(%s)' % (T, x, x, k, sub([x]), few()),
            lambda: '[%s = %s, &%s = %s](auto... %s) { return (%s + ... + %s) + %s; }(1, %s)' % (x, few(), y, r.choice(self.locals), z, z, x, y, few()),
            lambda: '[&]<class U%s>(U %s) -> U { return %s; }(%s)' % (x, x, sub([x]), few()) if False else '[&]<class U>(U %s) -> U { U %s = %s; return %s; }(%s)' % (x, y, sub([x]), y, few()),
            lambda: '[&] { auto [%s, %s] = Pair{%s, %s}; return %s; }()' % (x, y, few(), sub(), self.e(depth - 1, names + [x, y], T)),
            lambda: '[&] { auto&& [%s, %s] = Pair<%s, L>{%s, %s}; return [&] { return %s + %s.get(); }(); }()' % (x, y, T, few(), sub(), x, y),
            lambda: '[&] { %s %s[] = {%s, %s, %d}; auto& [%s, %s, %s] = %s; %s += 2; return %s; }()' % (T, x, few(), sub(), k, y, z, x + 'q', x, z, self.e(1, names + [y, z, x + '[1]'], T)),
            lambda: '[&] { %s %s = %d; for (%s %s : {%s, %s}) { %s += %s; } return %s; }()' % (T, x, k, r.choice(['auto', 'const auto&', T]), y, few(), sub(), x, few([y]), x),
            lambda: '[&] { %s %s = 0; for (const L& %s : {L(%s), L(%s)}) { if (%s.v == %d) continue; %s += %s; } return %s; }()' % (T, x, y, few(), few(), y, k, x, few([y + '.v']), x),
            lambda: '[&] { switch (%s %s = %s; %s & 3) { case 0: return %s; case 1: { L %s(%s); return %s.get(); } default: break; } return %s - 1; }()' % (T, x, sub(), x, few([x]), y, few([x]), y, x),
            lambda: '[&] { if (%s %s = %s; %s > %d) { return %s; } else if (auto %s = Vec{%s}) { return %s.x; } return %d; }()' % (T, x, few(), x, k, sub([x]), y, few([x]), y, k),
            lambda: '[&] { struct Loc { %s a; %s b = a + %d; L c{b}; constexpr int f(int q) const { return a * q + b + c.get(); } }; return Loc{%s}.f(%s); }()' % ('int', 'int', k, sub(), few()),
            lambda: '[&] { struct Loc { int& r; constexpr Loc(int& q) : r(q) { r += 1; } constexpr ~Loc() { r += %d; } }; int %s = %s; { Loc g(%s); %s = %s + %s; } return %s; }()' % (k, x, few(), x, x, x, sub([x]), x),
            lambda: 'Agg{.a = %s, .c = {%s}}.%s' % (sub(), few(), r.choice(['a', 'b', 'c[0]', 'c[1]'])),
            lambda: 'Agg{%s}.b' % sub(),
            lambda: '[&] { Bits %s{%s & 7, 5u, %s}; %s.y = %s; %s.x %s= 3; return %s.x + static_cast<int>(%s.y) + %s.z; }()' % (x, few(), sub(), x, few([x + '.z']), x, r.choice('+-^|'), x, x, x),
            lambda: '[&] { int Base::*%s = &Base::n; int (Base::*%s)(int) const = &Base::f; Der %s(%s); return %s.*%s + (%s.*%s)(%s); }()' % (x, y, z, sub(), z, x, z, y, few()),
            lambda: 'static_cast<const Base&>(Der(%s)).f(%s)' % (sub(), few()),
            lambda: '[&] { Der %s{%s}; Side& %s = %s; return %s.g() + static_cast<Der&>(%s).g(%s); }()' % (x, few(), y, x, y, y, sub()),
            lambda: '[&] { Base* %s = new Der(%s); int %s = %s->f(%s) + %s->plain(%s); delete %s; return %s; }()' % (x, few(), y, x, sub(), x, few(), x, y),
            lambda: '[&] { auto* %s = new L[2]{%s, %s}; int %s = %s[1].get() - %s->v; delete[] %s; return %s; }()' % (x, few(), sub(), y, x, x, x, y),
            lambda: 'thru<%s>(%s)' % (T, sub()), lambda: 'thru(L(%s)).get()' % sub(), lambda: 'fwd(L(%s)).get()' % sub(),
            lambda: 'sum(%s, %s, %s)' % (few(), sub(), few()),
            lambda: 'Box(%s).ref()' % sub(), lambda: 'Box(L(%s)).ref().get()' % sub(), lambda: 'static_cast<int>(Box<%s>(%s))' % (r.choice(['long long', 'short', T]), sub()),
            lambda: '(%s ? %s : %s)' % (few() + ' > %d' % k, sub(), few()),
            lambda: '(%s & 1 ? L(%s) : %s).get()' % (few(), sub(), few()),
            lambda: '(L(%s), %s)' % (few(), sub()),
            lambda: '(Vec{%s} + Vec{%s})%s' % (few(), sub(), r.choice(['.x', '[%d]' % k, '(%d)' % k, '->x', ' == Vec{%d}' % k])),
            lambda: 'Num<sizeof(%s) + %d>::v' % (few(), k),
            lambda: 'call<[](int %s) { return %s; }>(%s)' % (x, self.argument(depth - 1, x), few()),
            lambda: '[&] { %s %s = %s; auto %s = [&](auto& self, int %s) -> int { return %s <= 0 ? %s : self(self, %s - 1) + %s; }; return %s(%s, %d); }()' % (T, x, few(), y, z, z, few([x, z]), z, few([z]), y, y, r.randint(1, 3)),
            lambda: '[&](auto %s) { if constexpr (sizeof(%s) == 4) return %s; else return %s + 1; }(%s)' % (x, x, sub([x]), few(), r.choice(["'a'", few(), '5ll'])),
            lambda: '[&](auto %s) { if constexpr (requires { %s.get(); }) return %s.get() + %s; else return %s; }(%s)' % (x, x, x, few(), sub(), r.choice(['L(%s)' % few(), few()])),
            lambda: '[&] { const L& %s = %s; return %s; }()' % (x, r.choice(['L(%s)' % few(), few(), '(L(%s), L(%s))' % (few(), few())]), self.e(depth - 1, names + [x + '.v'], T)),
            lambda: '[&] { %s %s = %s; int %s = 0; do { if (%s-- < 0) break; %s += %s; } while (%s < 3); return %s; }()' % (T, x, few(), y, x, y, sub([y]), y + ' < 9 && ' + y, y),
            lambda: '[&]<int... I>(Num<I>...) { return (%s + ... + (I * %s)); }(Num<2>{}, Num<%d>{})' % (few(), sub(), k),
            lambda: '[...%s = %s] { return sum(%s...); }()' % (x, 'a', x) if self.pack else self.leaf(names),
            lambda: 'sum((%s + %s)...)' % (self.pack, sub()) if self.pack else self.leaf(names),
            lambda: 'sum([&] { return %s + %s; }()...)' % (self.pack, sub()) if self.pack else self.leaf(names),
            lambda: '[&] { union { int %s; unsigned %s; }; %s = %s; return %s; }()' % (x, y, x, sub(), x),
            lambda: '[&](this auto&& self, int %s) -> int { return %s > 2 ? self(%s - 3) : %s; }(%d)' % (x, x, x, sub([x]), k),
        ]
        run = [
            lambda: '({ %s %s = %s; %s; })' % (T, x, sub(), self.e(1, names + [x], T)),
            lambda: '({ L %s(%s); L(%s); }).get()' % (x, sub(), few([x + '.v'])),
            lambda: '[&] { try { L %s(%s); throw %s; } catch (int %s) { return %s; } }()' % (x, few(), sub(), y, few([y])),
            lambda: '[&] { try { throw L(%s); } catch (const L& %s) { return %s; } }()' % (sub(), x, self.e(depth - 1, names + [x + '.v'], T)),
            lambda: '[&] { try { try { throw Der(%s); } catch (Base& %s) { %s.n += %s; throw; } } catch (const Der& %s) { return %s.n + %s; } catch (...) { return -1; } }()' % (few(), x, x, sub(), y, y, few()),
            lambda: '[&] { static %s %s = %s; return %s++; }()' % (T, x, sub(), x) if not self.in_argument else self.leaf(names),
            lambda: '[&] { static L %s(%s); return ++%s.v; }()' % (x, sub(), x) if not self.in_argument else self.leaf(names),
            lambda: '[&] { int %s = 0; again: L %s(%s); if (++%s < 3) goto again; return %s.v; }()' % (x, y, sub([x]), x, y),
            lambda: '[&] { volatile int %s = %s; %s = %s + %s; return +%s; }()' % (x, few(), x, x, sub(), x),
            lambda: '[&]() noexcept(noexcept(%s)) { return %s; }()' % (few(), sub()),
        ]
        return '(' + r.choice(ways if self.constant or r.random() < .7 else run)() + ')'


def program(r):
    constant = r.random() < .35
    g = Gen(r, constant)
    g.pack = ''
    decls, calls = [], []
    cx = 'constexpr ' if constant else ''
    for i in range(r.randint(1, 3)):
        g.locals = ['p', 'q']
        kind = r.randrange(7)
        d = r.randint(2, 3)
        f = 'f%d' % i
        body = lambda T: '%s q = p + %d; %s w = %s; return w + q;' % (T, r.randint(1, 5), T, g.e(d, ['p', 'q'], T))
        given = r.randint(0, 9)
        if kind == 0:
            decls.append('%sint %s(int p) { %s }' % (cx, f, body('int'))); call = '%s(%d)' % (f, given)
        elif kind == 1:
            decls.append('template<class T> %sT %s(T p) { %s }' % (cx, f, body('T'))); call = '%s(%d)' % (f, given)
        elif kind == 2:
            decls.append('template<class T> struct S%d { T m; %sT go(T p) const { %s } };' % (i, cx, body('T').replace('return w + q', 'return w + q + m'))); call = 'S%d<int>{%d}.go(%d)' % (i, r.randint(0, 9), given)
        elif kind == 3:
            decls.append('template<class T> struct S%d { T m; template<class U> %sauto go(U p) { auto in = [&, this](auto p) { %s }; return in(p) + m; } };' % (i, cx, body('T'))); call = 'S%d<int>{%d}.go(%d)' % (i, r.randint(0, 9), given)
        elif kind == 4:
            g.locals = ['p', 'q']
            decls.append('struct S%d { int q; int m; %sS%d(int p) : q(p + 1), m(%s) {} };' % (i, cx, i, g.e(d, ['p', 'q'], 'int'))); call = 'S%d(%d).m' % (i, given)
        elif kind == 5:
            g.pack = 'a'
            decls.append('template<class... As> %sint %s(int p, As... a) { %s }' % (cx, f, body('int'))); g.pack = ''; call = '%s(%d, %d, %d)' % (f, given, r.randint(0, 9), r.randint(0, 9))
        else:
            decls.append('%sauto %s = [](auto p) { %s };' % ('constexpr ' if constant else 'static ', f, body('int'))); call = '%s(%d)' % (f, given)
        calls.append(call)
    text = PRE + (QUIET if constant else TRACED) + COMMON + '\n'.join(decls) + '\nint run() {\n'
    for i, c in enumerate(calls):
        text += '  printf("= %%d\\n", %s);\n' % c
        if constant: text += '  { constexpr int k = %s; printf("k %%d\\n", k); }\n' % c
        else: text += '  printf("= %%d\\n", %s);\n' % c
    if not constant: text += '  printf("live %d\\n", live);\n'
    return text + '  return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(program(random.Random(seed * 100003 + i)))
