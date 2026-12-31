# nested_lambdas.py SEED COUNT: lambdas written in lambdas, up to four deep, that take "auto" parameters and packs, capture by copy, by
# reference and with initializers, are called at once or given back to be called later, and are called with arguments of several types: in
# functions, function templates, members and constants. What is copied, moved and ended is printed as it happens.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
// What happens is counted, not printed as it does: the order of the copies a closure holds is unspecified.
int events = 0;
constexpr void say(const char* t, int n) { if (!ce()) events += (t[0] == '-' ? 7919 : t[0] == '+' ? 104729 : t[0] == 'c' ? 1299709 : 15485863) * (n + 100); }
int since() { int was = events; events = 0; return was; }
struct S { int v; constexpr S(int x = 0) : v(x) { say("+", v); } constexpr S(const S& o) : v(o.v) { say("c", v); } constexpr S(S&& o) : v(o.v) { o.v += 50; say("m", v); }
  constexpr ~S() { say("-", v); } };
struct P { short a; long long b; };
constexpr int val(const S& s) { return s.v; } constexpr int val(int v) { return v; } constexpr int val(const P& p) { return p.a * 2 + static_cast<int>(p.b); }
constexpr int val(double d) { return static_cast<int>(d * 4); } constexpr int val(char c) { return c + 1; } constexpr int val(const char* t) { return t[0]; }
constexpr int mix(int a, int b) { return (a * 31 + b * 7 + 3) % 10007; }
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, val(t))), ...); return r; }
template<class T> inline constexpr int kind = 1; template<class T> inline constexpr int kind<const T> = 10 + kind<T>; template<class T> inline constexpr int kind<T&> = 100 + kind<T>;
template<class T> inline constexpr int kind<T&&> = 200 + kind<T>; template<> inline constexpr int kind<S> = 2; template<> inline constexpr int kind<short> = 3; template<> inline constexpr int kind<char> = 4;
template<> inline constexpr int kind<P> = 5; template<> inline constexpr int kind<double> = 6;
#define K(x) (kind<decltype(x)> * 1000 + kind<decltype((x))>)
inline int gi = 5;
'''


class Var:
    def __init__(self, name, pack=False, number=False, loose=False):
        self.name, self.pack, self.number = name, pack, number  # number: an int, whatever it is called with
        # (A pack no capture list names. One named in "decltype" alone is then not captured, and a constant that folds over it is
        # worked out as the program runs: a known gap.)
        self.loose = loose


class Gen:
    def __init__(self, r):
        self.r, self.k, self.lines, self.decls, self.statics = r, 0, [], [], False

    def name(self, p):
        self.k += 1
        return '%s%d' % (p, self.k)

    def value(self):
        r = self.r
        return r.choice(['S(%d)' % r.randint(1, 9), '%d' % r.randint(1, 99), "'%s'" % r.choice('abc'), 'P{%d, %d}' % (r.randint(1, 9), r.randint(1, 9)), '%d.5' % r.randint(1, 9), '"x%d"' % r.randint(1, 9)])

    # A number made of some of `vs`; `depth`: how many lambdas it may have in it.
    def number(self, vs, depth, this=False):
        r = self.r
        if not vs: return str(r.randint(1, 9))
        out = []
        for _ in range(r.randint(1, 3)):
            v = r.choice(vs)
            k = r.randrange(9)
            if depth > 0 and k < 4:
                out.append(self.at_once(vs, depth - 1, this))
            elif v.pack:
                ways = ['sum(%s...)', '(val(%s) + ... + 0)', 'static_cast<int>(sizeof...(%s))', '(K(%s) + ... + 0)']
                out.append(r.choice(ways[:3] if v.loose else ways) % v.name)
            elif k == 8 and this:
                out.append('m')
            elif k == 7:
                out.append('K(%s)' % v.name)
            else:
                out.append('val(%s)' % v.name)
        return out[0] if len(out) == 1 else 'sum(%s)' % ', '.join(out)

    # A capture list for a lambda that has `vs` around it: its text, and what the body can name. `stays`: it is called after what is around it ends.
    def captures(self, vs, stays, this):
        r = self.r
        inits, own = [], []
        for _ in range(r.choice([0, 0, 1, 1, 2])):
            v = r.choice(vs) if vs else None
            c = self.name('c')
            k = r.randrange(6)
            if v is None or k == 0:
                inits.append('%s = %s' % (c, self.value()))
                own.append(Var(c))
            elif k == 1:
                inits.append('%s = %s' % (c, self.number(vs, 1, this)))
                own.append(Var(c, number=True))
            elif v.pack:
                inits.append('%s...%s = %s' % ('&' if not stays and r.random() < .3 else '', c, v.name))
                own.append(Var(c, pack=True))
            elif k == 2 and not stays:
                inits.append('&%s = %s' % (c, v.name))
                own.append(Var(c, number=v.number))
            else:
                same = r.random() < .4
                inits.append('%s = %s' % (v.name if same else c, v.name))
                own.append(Var(v.name if same else c, number=v.number))
        # (A name twice in the list is an error.)
        seen, i2, o2 = set(), [], []
        for t, o in zip(inits, own):
            if o.name not in seen: seen.add(o.name); i2.append(t); o2.append(o)
        rest = [v for v in vs if v.name not in seen]
        loose = [Var(v.name, v.pack, v.number, v.pack) for v in rest]
        k = r.randrange(4)
        if k == 0 or (k == 1 and stays):
            items = ['='] + (['this'] if this else [])
            see = loose
        elif k == 1:
            items, see = ['&'] + (['this'] if this and r.random() < .3 else []), loose
        else:
            see = [Var(v.name, v.pack, v.number) for v in rest if r.random() < .6]
            items = [('&' if not stays and r.random() < .4 else '') + v.name + ('...' if v.pack else '') for v in see] + (['this'] if this else [])
        return ', '.join(items + i2), see + o2

    def params(self):
        r = self.r
        ps, vs, args = [], [], []
        for _ in range(r.choice([0, 1, 1, 2])):
            n, k = self.name('p'), r.randrange(5)
            if k < 3:
                ps.append('%s %s' % (['auto', 'const auto&', 'auto&&'][k], n)); args.append('any')
                vs.append(Var(n))
            elif k == 3:
                ps.append('int ' + n); args.append('int')
                vs.append(Var(n, number=True))
            else:
                ps.append('S ' + n); args.append('S')
                vs.append(Var(n))
        if r.random() < .2:
            n = self.name('p')
            ps.append('auto... ' + n); args.append('pack')
            vs.append(Var(n, pack=True))
        return ', '.join(ps), vs, args

    def given(self, args):
        r, out = self.r, []
        for a in args:
            if a == 'any': out.append(self.value())
            elif a == 'int': out.append(str(r.randint(1, 9)))
            elif a == 'S': out.append('S(%d)' % r.randint(1, 9))
            else: out += [self.value() for _ in range(r.randint(0, 3))]
        return ', '.join(out)

    def locals(self, vs, depth, this):
        r, out = self.r, ''
        vs = list(vs)
        for _ in range(r.choice([0, 0, 1, 2])):
            n, k = self.name('l'), r.randrange(4)
            one = [v for v in vs if not v.pack]
            if k == 0 and one:
                out += '%s %s = %s; ' % (r.choice(['auto', 'const auto', 'auto&']), n, r.choice(one).name)
                vs.append(Var(n))
            elif k == 1 and depth > 0:
                g, args = self.lam(vs, depth - 1, False, this)
                out += 'auto %s = %s; ' % (n, g)
                m = self.name('l')
                out += 'int %s = sum(%s(%s), %s(%s)); ' % (m, n, self.given(args), n, self.given(args))
                vs.append(Var(m, number=True))
            elif k == 2 and self.statics:
                out += 'static int %s = 0; %s += 3; ' % (n, n)
                # (Named by no capture list: it is not captured.)
                m = self.name('l')
                out += 'int %s = %s; ' % (m, n)
                vs.append(Var(m, number=True))
            else:
                out += 'int %s = %s; ' % (n, self.number(vs, 0, this))
                vs.append(Var(n, number=True))
        return out, vs

    # A lambda that gives a number.
    def lam(self, vs, depth, stays, this):
        caps, see = self.captures(vs, stays, this)
        ps, own, args = self.params()
        body, see = self.locals(see + own, depth, this)
        how = self.r.choice(['', '', ' mutable', ' -> int', ' mutable -> int'])
        return '[%s](%s)%s { %sreturn %s; }' % (caps, ps, how, body, self.number(see, depth, this)), args

    def at_once(self, vs, depth, this):
        l, args = self.lam(vs, depth, False, this)
        return '%s(%s)' % (l, self.given(args))

    # A lambda that gives a lambda, and so on `levels` times: its text, and the kinds of arguments of each call.
    def chain(self, vs, levels, this):
        if levels == 0:
            l, args = self.lam(vs, 2, True, this)
            return l, [args]
        caps, see = self.captures(vs, True, this)
        ps, own, args = self.params()
        body, see = self.locals(see + own, 1, this)
        inner, rest = self.chain(see, levels - 1, this)
        if self.r.random() < .3:
            g = self.name('g')
            # (Moved: whether "return g;" of a template moves it or makes it in place is for a compiler to choose.)
            inner, body = 'static_cast<decltype(%s)&&>(%s)' % (g, g), body + 'auto %s = %s; ' % (g, inner)
        return '[%s](%s)%s { %sreturn %s; }' % (caps, ps, self.r.choice(['', '', ' mutable']), body, inner), [args] + rest

    def function(self):
        r = self.r
        form = r.randrange(5)
        self.statics = form not in (3,)
        this = form == 2
        f = self.name('f')
        vs = [Var(self.name('a')) for _ in range(r.randint(1, 2))]
        if form in (1, 4): vs.append(Var(self.name('a'), pack=True))
        body, see = self.locals(vs, 1, this)
        l, calls = self.chain(see, r.randint(0, 3), this)
        h = self.name('h')
        uses = []
        for _ in range(r.randint(2, 3)):
            uses.append(h + ''.join('(%s)' % self.given(a) for a in calls))
        body += 'auto %s = %s; return sum(%s);' % (h, l, ', '.join(uses))
        if form in (0, 2):
            ps = ', '.join('%s %s' % (t, v.name) for v, t in zip(vs, ['S', 'int']))
            text = '%s(%s) { %s }' % (f, ps, body)
            args = ', '.join(['S(%d)' % r.randint(1, 9), '%d' % r.randint(1, 9)][:len(vs)])
        else:
            ts = [self.name('T') for _ in vs]
            text = 'template<%s> %sint %s(%s) { %s }' % (', '.join('class%s %s' % ('...' if v.pack else '', t) for v, t in zip(vs, ts)), 'constexpr ' if form == 3 else '', f,
                                                       ', '.join('%s%s %s' % (t, '...' if v.pack else '', v.name) for v, t in zip(vs, ts)), body)
            args = None
        if form == 0: self.decls.append('int ' + text)
        elif form == 2: self.decls.append('struct C%s { int m = 4; int %s };' % (f, text))
        else: self.decls.append(text)
        for _ in range(1 if form in (0, 2) else 2):
            a = args or ', '.join(self.value() for v in vs for _ in range(r.randint(0, 3) if v.pack else 1))
            self.lines.append('printf("%s %%d\\n", %s%s(%s)); printf("%%d\\n", since());' % (f, 'C%s{}.' % f if form == 2 else '', f, a))
            if form == 3: self.lines.append('{ constexpr int c = %s(%s); printf("%%d %%d\\n", c, since()); }' % (f, a))

    def program(self):
        for _ in range(self.r.randint(2, 4)): self.function()
        return PRE + '\n'.join(self.decls) + '\nint run() {\n  ' + '\n  '.join(self.lines) + '\n  return gi;\n}\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d\n%s' % (seed, i, Gen(random.Random(seed * 100003 + i)).program()))


main()
