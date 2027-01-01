# recursive_bases.py SEED COUNT: classes whose base is another instance of their own template, as a tuple written by recursion is
# ("struct Tuple<H, T...> : Tuple<T...>", "struct C<N> : C<N - 1>"): which part of the object each function, cast, pointer to a member,
# lambda and virtual call is on. In a constant and as the program runs.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
'''
TYPES = ['char', 'short', 'int', 'long long', 'unsigned']


class Gen:
    def __init__(self, r):
        self.r, self.k = r, 0

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    def case(self):
        r = self.r
        out, uses = [], []
        for _ in range(2):
            out.append(self.one(uses))
        return PRE + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n"); return 0;\n}\n'

    def one(self, uses):
        r = self.r
        c = self.id('C')
        by_pack = r.random() < .5
        count = r.randint(2, 5)
        ts = [r.choice(TYPES) for _ in range(count)]
        up = '%s<T...>' % c if by_pack else '%s<N - 1>' % c
        size = 'static_cast<int>(sizeof...(T)) + 1' if by_pack else 'N'
        # The class `n` steps up, by name.
        at = (lambda n: '%s<%s>' % (c, ', '.join(ts[n:]))) if by_pack else (lambda n: '%s<%d>' % (c, count - n))
        base = lambda const: r.choice(['static_cast<%s%s&>(*this).' % (const, up), 'this->%s::' % up, '%s::' % up, 'static_cast<%s%s*>(this)->' % (const, up)])
        # Members: in the class (`m`) and what ends the recursion (`e`).
        m, e, asks = [], [], []
        def add(f, one, end, *ask):
            m.append(one); e.append(end); asks.extend(ask)
        kinds = r.sample(['sum', 'nth', 'up', 'me', 'is', 'lambda', 'copy', 'member', 'virtual', 'down', 'friend', 'set', 'number', 'outer', 'local', 'index', 'call_up'], r.randint(4, 8))
        a, b = r.randint(2, 9), r.randint(2, 9)
        if 'sum' in kinds: add('sum', 'constexpr int sum() const { return mix(v * %d, %ssum()); }' % (a, base('const ')), 'constexpr int sum() const { return v; }', '%s.sum()')
        if 'nth' in kinds: add('nth', 'constexpr int nth(int k) const { if (k == 0) return v; return %snth(k - 1); }' % base('const '), 'constexpr int nth(int) const { return v; }', '%s.nth(1)', '%s.nth(0)')
        if 'up' in kinds: add('up', 'constexpr %s& up() { return *this; } constexpr const %s& up() const { return *this; }' % (up, up), 'constexpr %s& up() { return *this; } constexpr const %s& up() const { return *this; }' % (c + '<>' if by_pack else c + '<0>', c + '<>' if by_pack else c + '<0>'), '%s.up().v', '(%s.up().v += 3)')
        if 'me' in kinds: add('me', 'constexpr const %s* me() const { return this; }' % c, 'constexpr const %s* me() const { return this; }' % c, '%s.me()->v', '(%s.me() == &{0})')
        if 'is' in kinds: add('is', 'constexpr bool is(const %s& o) const { return this == &o; }' % c, 'constexpr bool is(const %s& o) const { return this == &o; }' % c, '%s.is(s)')
        if 'lambda' in kinds:
            cap = r.choice(['this', '*this', '&', '=, this', 'k = v'])
            add('lambda', 'constexpr int lam() const { return [%s] { return %s * %d; }(); }' % (cap, 'k' if cap[0] == 'k' else r.choice(['v', 'this->v']), b), 'constexpr int lam() const { return 1; }', '%s.lam()')
        if 'member' in kinds: add('member', 'constexpr int by(int %s::*p) const { return this->*p; } constexpr int own() const { return by(&%s::v) * %d + this->*&%s::v; }' % (c, c, a, c), 'constexpr int own() const { return v; }', '%s.own()')
        if 'virtual' in kinds: add('virtual', 'constexpr virtual int id() const { return v + %s; } constexpr int ask() const { return id() * 3; }' % size, 'constexpr virtual int id() const { return v; } constexpr int ask() const { return id() * 3; }', '%s.ask()', '%s.id()')
        if 'down' in kinds: add('down', 'template<class D> constexpr int down() const { return static_cast<const D&>(*this).v * 10 + static_cast<const D*>(this)->v + v; }', 'template<class D> constexpr int down() const { return static_cast<const D&>(*this).v; }', '%s.template down<decltype(s)>()')
        if 'friend' in kinds: add('friend', 'friend constexpr int fr(const %s& c) { return c.v * %d + 1; }' % (c, b), 'friend constexpr int fr(const %s& c) { return c.v; }' % c, 'fr(%s)')
        if 'set' in kinds: add('set', 'constexpr %s& set(int x) { v += x; %sset(x + 1); return *this; }' % (c, base('')), 'constexpr %s& set(int x) { v -= x; return *this; }' % c, '%s.set(2).v')
        if 'number' in kinds: add('number', 'constexpr explicit operator int() const { return v * %d; }' % b, 'constexpr explicit operator int() const { return v; }', 'static_cast<int>(%s)')
        if 'outer' in kinds: add('outer', 'constexpr int size() const { return %s; } constexpr int last() const { if (size() == 1) return v; return %slast(); }' % (size, base('const ')), 'constexpr int size() const { return 0; } constexpr int last() const { return v; }', '%s.last()', '%s.size()')
        if 'local' in kinds: add('local', 'struct It { const %s* t; constexpr int operator*() const { return t->v; } }; constexpr It it() const { return It{this}; }' % c, 'struct It { const %s* t; constexpr int operator*() const { return t->v; } }; constexpr It it() const { return It{this}; }' % c, '(*%s.it())')
        if 'index' in kinds: add('index', 'constexpr int& operator[](int k) { return k == 0 ? v : static_cast<%s&>(*this)[k - 1]; }' % up, 'constexpr int& operator[](int) { return v; }', '(%s[1] += 4)', '%s[2]')
        if 'call_up' in kinds: add('call_up', 'constexpr int with(const %s& o) const { return o.v * %d + v; } constexpr int two() const { return with(*this); }' % (up, a), 'constexpr int two() const { return v; }', '%s.two()')
        ctor = own = ''
        if 'copy' in kinds:
            ctor = 'constexpr %s() = default; constexpr %s(const %s& o) : %s(o), v(o.v + 1) {} constexpr %s& operator=(const %s& o) { %s::operator=(o); v = o.v + 2; return *this; } ' % (c, c, c, up, c, c, up)
        given = by_pack and 'copy' not in kinds and r.random() < .6
        if given: own = 'constexpr %s(H h, T... t) : %s(t...), v(static_cast<int>(h) * %d) {} ' % (c, up, a)
        value = r.choice(['%d * (%s)' % (r.randint(2, 9), size), size])
        where = r.random() < .5
        body = ('int v = %s; ' % value if not where else '') + ctor + own + ' '.join(m) + (' int v = %s;' % value if where else '')
        end = 'int v = %d; %s' % (r.randint(20, 90), ' '.join(e))
        if by_pack: s = 'template<class... T> struct %s;\ntemplate<> struct %s<> { %s };\ntemplate<class H, class... T> struct %s<H, T...> : %s { %s };' % (c, c, end, c, up, body)
        else: s = 'template<int N> struct %s : %s { %s };\ntemplate<> struct %s<0> { %s };' % (c, up, body, c, end)
        # Functions that find the part by deduction, or are given it.
        g = self.id('g')
        if by_pack: s += '\ntemplate<int I, class H, class... T> constexpr int& %s(%s<H, T...>& c) { if constexpr (I == 0) return c.v; else return %s<I - 1>(static_cast<%s&>(c)); }' % (g, c, g, up)
        else: s += '\ntemplate<int N> constexpr int& %s(%s<N>& c) { return c.v; }' % (g, c)
        whole = at(0)
        if r.random() < .4:
            d = self.id('D')
            s += '\nstruct %s : %s { using %s::%s; %s int v = 77; };' % (d, whole, whole, c, 'constexpr int id() const override { return v; }' if 'virtual' in kinds else '')
            whole = d
        f = self.id('f')
        s += '\nconstexpr int %s(bool b) {\n  %s s%s; int t = 1;\n' % (f, whole, '(%s)' % ', '.join(str(r.randint(1, 9)) for _ in ts) if given else '{}' if r.random() < .3 else '')
        names = ['s']
        for _ in range(r.randint(1, 3)):
            n, k = self.id('r'), r.randint(0, count)
            s += '  %s;\n' % r.choice(['%s& %s = s' % (at(k), n), 'auto& %s = static_cast<%s&>(s)' % (n, at(k)), '%s* p%s = &s; auto& %s = *p%s' % (at(k), n, n, n)])
            names.append(n)
            if k < count and r.random() < .3: s += '  t = mix(t, static_cast<%s&>(%s).v);\n' % (whole, n)
        for _ in range(r.randint(4, 9)):
            n = r.choice(names)
            q = r.random()
            if q < .1: s += '  t = mix(t, %s<%d>(s));\n' % (g, r.randint(0, count - 1) if by_pack else r.randint(1, count))
            elif q < .2: s += '  %s.v += %d;\n' % (n, r.randint(1, 5))
            elif q < .3: s += '  t = mix(t, %s.v);\n' % n
            elif q < .36: s += '  t = mix(t, s.%s::v);\n' % at(r.randint(0, count))
            elif q < .42: s += '  t = mix(t, s.*(&%s::v));\n' % at(r.randint(0, count))
            elif q < .5: s += '  { %s o; o.v += 5; %s& w = s; w = o; t = mix(t, w.v); }\n' % ((at(1), at(1)) if not given else (at(count), at(count)))
            elif q < .56: s += '  { auto o = %s; o.v += 2; t = mix(t, o.v + %s.v); }\n' % (n, n)
            else:
                ask = r.choice(asks) if asks else '%s.v'
                ask = ask.replace('{0}', n)
                s += '  t = mix(t, %s);\n' % (ask % n)
        s += '  return b ? t : t + 1;\n}'
        both = ['printf("%%d ", constant<(%s(true))>);' % f, 'printf("%%d ", %s(false));' % f]
        if r.random() < .5: both.reverse()
        uses += both
        return s


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('rb%d.%d' % (seed, i))).case())
