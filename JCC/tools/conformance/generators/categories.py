# categories.py SEED COUNT: expressions of every value category, in a constant and as the program runs: members, elements, bases, casts, conditional
# operators, commas, assignments, pointers to members and functions that give references, of objects that are const, mutable, moved from, held by
# reference and temporary. Which overload each goes to, which copy or move is made of it and what is left in every object is told.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
template<class T> inline constexpr int kind = 1; template<class T> inline constexpr int kind<const T> = 10 + kind<T>; template<class T> inline constexpr int kind<T&> = 100 + kind<T>;
template<class T> inline constexpr int kind<T&&> = 200 + kind<T>; template<class T> inline constexpr int kind<T*> = 400 + kind<T>;
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
template<class T> constexpr T&& mv(T& t) { return static_cast<T&&>(t); } template<class T> constexpr const T& ct(T& t) { return t; } template<class T> constexpr T cp(const T& t) { return t; }
struct Q { int n; constexpr Q(int n) : n(n) {} constexpr Q(const Q& o) : n(o.n * 3 % 1009 + 1) {} constexpr Q(Q&& o) : n(o.n * 5 % 1009 + 2) { o.n = 77; }
  constexpr Q& operator=(const Q& o) { n = o.n * 7 % 1009 + 3; return *this; } constexpr Q& operator=(Q&& o) { n = o.n * 11 % 1009 + 4; o.n = 88; return *this; }
  constexpr int who() & { return 1 + n; } constexpr int who() const& { return 2 + n; } constexpr int who() && { return 3 + n; } constexpr int who() const&& { return 4 + n; }
  constexpr Q& self() & { return *this; } constexpr const Q& self() const& { return *this; } constexpr Q&& self() && { return static_cast<Q&&>(*this); } constexpr const Q&& self() const&& { return static_cast<const Q&&>(*this); } };
constexpr int take(Q& q) { return q.n + 11; } constexpr int take(const Q& q) { return q.n + 12; } constexpr int take(Q&& q) { return q.n + 13; } constexpr int take(const Q&& q) { return q.n + 14; }
template<class T> constexpr int fwd(T&& t) { return take(static_cast<T&&>(t)) + kind<T> * 1000; } constexpr int val(Q q) { return q.n; }
constexpr int num(int& q) { return q + 21; } constexpr int num(const int& q) { return q + 22; } constexpr int num(int&& q) { return q + 23; } constexpr int num(const int&& q) { return q + 24; }
struct D : Q { Q e; constexpr D(int n) : Q(n), e(n + 1) {} };
struct H { Q q; const Q c; mutable Q m; Q a[2]; D d; Q& r; const Q& k; Q* p; constexpr H(Q& r, int n) : q(n), c(n + 1), m(n + 2), a{n + 3, n + 4}, d(n + 5), r(r), k(r), p(&r) {} constexpr H(const H& o) : q(o.q), c(o.c), m(o.m), a{o.a[0], o.a[1]}, d(o.d), r(o.r), k(o.k), p(o.p) {} };
constexpr H make(Q& r, int n) { return H(r, n); }
'''


class Gen:
    def __init__(self, r):
        self.r, self.k = r, 0

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    # An object H: 'l' an lvalue, 'c' a const one, 'x' an xvalue, 'p' a temporary.
    def h(self, cat, d):
        r = self.r
        if cat == 'l': return r.choice(['h', 'h', '(*ph)', 'hr'] + (['(b ? h : h2)', '(t, h)', '(b, h2)'] if d else []))
        if cat == 'c': return r.choice(['ch', 'ct(h)', '(*cph)', 'static_cast<const H&>(h)', '(b ? ct(h) : ch)', 'chr'])
        if cat == 'x': return r.choice(['mv(h)', 'static_cast<H&&>(h2)', '(b ? mv(h) : mv(h2))', '(t, mv(h))'])
        return r.choice(['make(z, 5)', 'H(z, 9)', 'H(h)'])

    # An expression of type Q: 'l', 'c' or 'x' as above, 'd' a const xvalue, 'p' a prvalue.
    def q(self, cat, d=2):
        r = self.r
        if d == 0: return {'l': 'z', 'c': 'cz', 'x': 'mv(z)', 'd': 'mv(cz)', 'p': 'Q(6)'}[cat]
        n = d - 1
        if cat == 'l':
            return r.choice(['z', '%s.q' % self.h('l', n), '%s.a[%d]' % (self.h('l', n), r.randint(0, 1)), '%s.m' % self.h(r.choice('lc'), n), '%s.d.e' % self.h('l', n), '%s.r' % self.h(r.choice('lcxp'), n), '(*%s.p)' % self.h(r.choice('lcxp'), n),
                             '(%s = %s)' % (self.q('l', n), self.q(r.choice('lcxdp'), n)), '%s.self()' % self.q('l', n), '(b ? %s : %s)' % (self.q('l', n), self.q('l', n)), '(%s, %s)' % (self.q(r.choice('lcxdp'), n), self.q('l', n)),
                             '(%s.*mq)' % self.h('l', n), '%s->q' % r.choice(['ph', '(&h)', '(&h2)']), 'static_cast<Q&>(%s.d)' % self.h('l', n), '(*&%s)' % self.par(self.q('l', n)), 'ref(%s)' % self.q('l', n),
                             'zs[%d]' % r.randint(0, 2), '(*(zs + 1))', 'const_cast<Q&>(%s)' % self.q('c', n).replace('cz', 'ct(z)')])
        if cat == 'c':
            return r.choice(['cz', '%s.q' % self.h('c', n), '%s.c' % self.h(r.choice('lc'), n), '%s.a[%d]' % (self.h('c', n), r.randint(0, 1)), '%s.k' % self.h(r.choice('lcxp'), n), 'ct(%s)' % self.q('l', n), '%s.self()' % self.q('c', n),
                             '(b ? %s : %s)' % (self.q('l', n), self.q('c', n)), '(b ? %s : %s)' % (self.q('c', n), self.q('l', n)), '(t, %s)' % self.q('c', n), '%s.d.e' % self.h('c', n), 'cph->q', '(%s.*mq)' % self.h('c', n), 'static_cast<const Q&>(%s)' % self.q(r.choice('lcxp'), n),
                             'czs[%d]' % r.randint(0, 1)])
        if cat == 'x':
            return r.choice(['mv(%s)' % self.q('l', n), 'static_cast<Q&&>(%s)' % self.q(r.choice('lxp'), n), '%s.q' % self.h(r.choice('xp'), n), '%s.a[%d]' % (self.h(r.choice('xp'), n), r.randint(0, 1)), '%s.d.e' % self.h(r.choice('xp'), n),
                             '%s.self()' % self.q(r.choice('xp'), n), '(b ? %s : %s)' % (self.q('x', n), self.q('x', n)), '(t, %s)' % self.q('x', n), '(%s.*mq)' % self.h('x', n), 'mv(%s.a)[1]' % self.h('l', n), '%s.m' % self.h('x', n), 'static_cast<Q&&>(%s.d)' % self.h('l', n)])
        if cat == 'd':
            return r.choice(['mv(%s)' % self.q('c', n), '%s.c' % self.h(r.choice('xp'), n), 'static_cast<const Q&&>(%s)' % self.q(r.choice('lcxd'), n), '%s.self()' % self.q('d', n), '(b ? %s : %s)' % (self.q('x', n), self.q('d', n)), 'mv(%s).q' % self.h('c', n)])
        return r.choice(['Q(%d)' % r.randint(1, 99), 'Q{%s}' % self.q(r.choice('lcxd'), n), 'Q(%s)' % self.q(r.choice('lcxdp'), n), 'cp(%s)' % self.q(r.choice('lcx'), n), '(b ? %s : %s)' % (self.q('p', n), self.q(r.choice('lcxd'), n)), '(b ? %s : %s)' % (self.q(r.choice('lcxd'), n), self.q('p', n)),
                         '(t, %s)' % self.q('p', n), 'static_cast<Q>(%s)' % self.q(r.choice('lcxd'), n), '(b ? %s : %s)' % (self.q('l', n), self.q('x', n)), 'static_cast<Q>(%s.d)' % self.h('l', n)])

    def par(self, e):
        return '(%s)' % e

    def e(self):
        return self.q(self.r.choice('lcxdp'), self.r.choice([1, 2, 2, 3]))

    def stmt(self, d=0):
        r = self.r
        v = self.id('v')
        e = self.e()
        c = r.randint(0, 17)
        if c < 3: return 't = sum(t, take(%s));' % e
        if c < 4: return 't = sum(t, fwd(%s));' % e
        if c < 5: return 't = sum(t, (%s).who());' % e
        if c < 6: return 't = sum(t, val(%s));' % e
        if c < 7: return 't = sum(t, kind<decltype((%s))>);' % e
        if c < 8: return 't = sum(t, num((%s).n));' % e
        if c < 9: return 'Q %s = %s; t = sum(t, %s.n);' % (v, e, v)
        if c < 10: return '%s = %s;' % (self.q('l'), e)
        if c < 11: return 'auto&& %s = %s; t = sum(t, take(%s), kind<decltype(%s)>);' % (v, e, v, v)
        if c < 12: return 'const auto& %s = %s; t = sum(t, %s.n);' % (v, e, v)
        if c < 13: return 'auto %s = %s; %s.n += 5; t = sum(t, %s.n);' % (v, e, v, v)
        if c < 14: return 'Q %s[2] = {%s, %s}; t = sum(t, %s[0].n, %s[1].n);' % (v, e, self.e(), v, v)
        if c < 15: return 'struct { Q a, b; } %s = {%s, %s}; auto [%sa, %sb] = %s; t = sum(t, %sa.n, take(%sb));' % (v, e, self.e(), v, v, r.choice([v, 'mv(%s)' % v]), v, v)
        if c < 16: return '(%s).n %s %d;' % (self.q('l'), r.choice(['=', '+=', '^=']), r.randint(1, 50))
        if d < 2:
            if c == 16: return 'for (Q %s = %s; %s.n %% 4 != 0; ++%s.n) { %s }' % (v, e, v, v, self.stmt(d + 1))
            return 'if (Q %s = %s; %s.n & 1) { %s } else { %s }' % (v, e, v, self.stmt(d + 1), self.stmt(d + 1))
        return 't = sum(t, z.n);'

    def case(self):
        r = self.r
        out, uses = [], []
        for _ in range(3):
            f = self.id('f')
            tmpl = r.random() < .4
            s = '  int t = 0; Q z(3), y(4); const Q cz(5); Q zs[3] = {1, 2, 3}; const Q czs[2] = {7, 8}; H h(%s, 10), h2(y, 20); const H ch(z, 30); H* ph = &h; const H* cph = &ch; H& hr = h2; const H& chr = h; Q H::*mq = &H::q;\n' % r.choice(['z', 'y'])
            for _ in range(r.randint(3, 8)): s += '  %s\n' % self.stmt()
            out.append('%sconstexpr int %s(%s b) {\n%s  return sum(t, z.n, y.n, h.q.n, h.c.n, h.m.n, h.a[0].n, h.a[1].n, h.d.n, h.d.e.n, h2.q.n, h2.a[1].n, h2.m.n, ch.m.n, zs[0].n, zs[1].n, zs[2].n);\n}' % ('template<class T> ' if tmpl else '', f, 'T' if tmpl else 'bool', s))
            for b in r.sample(['true', 'false'], r.choice([1, 2])):
                both = ['printf("%%d ", constant<(%s(%s))>);' % (f, b), 'printf("%%d ", %s(%s));' % (f, b)]
                if r.random() < .5: both.reverse()
                uses += both[:r.choice([1, 2, 2])]
        return PRE.replace('constexpr H make', 'constexpr Q& ref(Q& q) { return q; }\nconstexpr H make') + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n"); return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('ct%d.%d' % (seed, i))).case())
