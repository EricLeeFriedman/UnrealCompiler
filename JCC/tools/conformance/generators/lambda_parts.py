# lambda_parts.py SEED COUNT: objects of classes that have lambdas as members and as bases, one, two or a pack, made by braces, constructors and
# copies, called by themselves, by operator() and by the base's name, held by other lambdas: in a constant and as the program runs.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
struct P { char c; long long v; }; struct Z {}; struct K { short a[3]; };
template<class F> struct Mem { F f; int n = 4; constexpr int operator()(int x) const { return f(x) + n; } }; template<class F> Mem(F, int = 0) -> Mem<F>;
template<class F> struct Tail { char c; F f; constexpr Tail(F f, char c) : c(c), f(f) {} constexpr int operator()(int x) const { return f(x) - c; } };
template<class F> struct Base : F { int n = 3; }; template<class F> Base(F, int = 0) -> Base<F>;
template<class F> struct Named : F { int n; constexpr Named(const F& f, int n) : F(f), n(n) {}
  constexpr int operator()(int x) const { return F::operator()(x) * 2 + n; } };
template<class F> struct Arr { F f[2]; constexpr int operator()(int x) const { return f[0](x) - f[1](x + 1) * 3; } };
struct A1 { int k; }; struct A2 { short k; }; struct A3 { int k; };
template<class... F> struct Over : F... { using F::operator()...; }; template<class... F> Over(F...) -> Over<F...>;
template<class... F> struct Pack : F... { int n; constexpr Pack(int n, F... f) : F(f)..., n(n) {} using F::operator()...; constexpr int operator()(char* p) const { return p ? 1 : n; } };
template<class F, class... R> struct Chain : F, Chain<R...> { using F::operator(); using Chain<R...>::operator(); constexpr Chain(F f, R... r) : F(f), Chain<R...>(r...) {} };
template<class F> struct Chain<F> : F { using F::operator(); constexpr Chain(F f) : F(f) {} };
template<class F> struct Ends { F f; int n; constexpr ~Ends() { f(n); } }; template<class F> Ends(F, int) -> Ends<F>;
template<class F> constexpr int call(const F& f, int x) { return f(x) + 1; } template<class F> constexpr int callv(F f, int x) { return f(x) + 2; }
template<class F> constexpr F pass(F f) { return f; }
'''


class Gen:
    def __init__(self, r):
        self.r, self.k = r, 0

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    # A lambda from an int to an int: it may name the callables `fs` and the numbers. `arg`: the class of what it takes.
    def lam(self, fs, arg=None):
        r = self.r
        caps, terms = [], []
        for v, t in r.sample([('i', 'i'), ('j', 'j * 3'), ('p', '(int)p.v + p.c'), ('z', '(int)sizeof(z)'), ('a', 'a[1] + a[2]'), ('k', 'k.a[0] - k.a[2]'), ('q', '*q'), ('d', '(int)(d * 4)')],
                             r.choice([0, 1, 1, 2, 3])):
            # (`i`, `a` and `p` are written to after: by reference that is seen.)
            caps.append(('&' if r.random() < .3 else '') + v)
            terms.append(t)
        if fs and r.random() < .5:
            f = r.choice(fs)
            caps.append(('&' if r.random() < .4 else '') + f)
            terms.append('%s(x %% 7)' % f)
        if r.random() < .25:
            c = self.id('c')
            caps.append('%s = %s' % (c, r.choice(['i + 1', '(char)j', 'p.v', 'k', '&i', 'a[0]'])))
            t = caps[-1].split('= ')[1]
            terms.append({'k': c + '.a[1]', '&i': '*' + c}.get(t, '(int)' + c))
        r.shuffle(caps)
        x = 'x'
        head = 'int x'
        if arg: head, x = '%s o' % arg, 'o.k'
        elif r.random() < .2: head = 'auto x'
        body = ' + '.join(['%s * %d' % (x, r.randint(1, 9))] + terms) if terms or r.random() < .8 else x
        if arg: body = body.replace('(x %', '(o.k %')
        return '[%s](%s) { return static_cast<int>(%s); }' % (', '.join(caps), head, body)

    def callable(self, fs):
        r = self.r
        n = self.id('f')
        c = r.randint(0, 9)
        l = self.lam(fs)
        if c == 0: return n, 'auto %s = %s;' % (n, l)
        if c == 1: return n, 'Mem %s{%s%s};' % (n, l, r.choice(['', ', %d' % r.randint(1, 9)]))
        if c == 2: return n, 'Tail %s(%s, %d);' % (n, l, r.randint(1, 60))
        if c == 3: return n, 'Base %s{%s%s};' % (n, l, r.choice(['', ', %d' % r.randint(1, 9)]))
        if c == 4: return n, 'Named %s(%s, %d);' % (n, l, r.randint(1, 60))
        if c == 5:
            m = self.id('l')
            return n, 'auto %s = %s; Arr<decltype(%s)> %s{{%s, %s}};' % (m, l, m, n, m, m)
        args = [l] + [self.lam(fs, a) for a in r.sample(['A1', 'A2', 'A3'], r.randint(1, 2))]
        r.shuffle(args)
        if c <= 7: return n, 'Over %s{%s};' % (n, ', '.join(args))
        if c == 8: return n, 'Pack %s(%d, %s);' % (n, r.randint(1, 60), ', '.join(args))
        return n, 'Chain %s(%s);' % (n, ', '.join(args))

    def case(self):
        r = self.r
        out, uses = [], []
        for _ in range(3):
            fn = self.id('g')
            s = '  int t = 0, i = %d, j = %d, u = 6; P p{\'%s\', %d}; Z z; int a[3] = {1, 2, 3}; K k{4, 5, 6}; int* q = &u; double d = 2.5;\n' % (r.randint(1, 9), r.randint(1, 9), r.choice('abc'), r.randint(1, 99))
            fs = []
            for _ in range(r.randint(2, 5)):
                n, made = self.callable(fs)
                s += '  %s\n' % made
                fs.append(n)
                for _ in range(r.randint(1, 3)):
                    f, c, x = r.choice(fs), r.randint(0, 10), r.randint(0, 9)
                    if c < 3: s += '  t = sum(t, %s(%d));\n' % (f, x)
                    elif c == 3: s += '  t = sum(t, call(%s, %d));\n' % (f, x)
                    elif c == 4: s += '  t = sum(t, callv(%s, %d));\n' % (f, x)
                    elif c == 5: s += '  t = sum(t, %s.operator()(%d));\n' % (f, x)
                    elif c == 6: s += '  t = sum(t, sizeof(%s), pass(%s)(%d));\n' % (f, f, x)
                    elif c == 7:
                        m = self.id('m')
                        s += '  %s %s = %s;\n' % (r.choice(['auto', 'const auto', 'auto&']), m, f)
                        s += '  i += 1; t = sum(t, %s(%d));\n' % (m, x)
                    elif c == 8: s += '  %s\n' % r.choice(['i += 2;', 'a[1] ^= 5;', 'p.v -= 3;', 'u *= 2;', 'k.a[0] = 9;', 'd += 0.5;'])
                    elif c == 9: s += '  { Ends e{[&t, %s](int x) { t = sum(t, %s(x)); }, %d}; t += 1; }\n' % (f, f, x)
                    else: s += '  if (b) t = sum(t, (b ? %s : %s)(%d));\n' % (f, f, x)
            out.append('%sconstexpr int %s(%s b) {\n%s  return t;\n}' % (('template<class B> ', fn, 'B', s) if r.random() < .4 else ('', fn, 'bool', s)))
            both = ['printf("%%d ", constant<(%s(true))>);' % fn, 'printf("%%d ", %s(true));' % fn]
            if r.random() < .5: both.reverse()
            uses += both
        return PRE + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n");\n  return 0;\n}\nint main() { return run(); }\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('lp%d.%d' % (seed, i))).case())
