# member_pointers.py SEED COUNT: pointers to members in classes of every inheritance (one base, several, virtual, known only later): converted to a
# derived class, back to a base, null or not, compared, kept in classes and arrays, given and returned, template arguments, constants, captured.
# Each function prints a number of its own, and the object it runs on.
import random, sys

PRE = '''extern "C" int printf(const char*, ...); template <class T> T&& val() noexcept; using size_t = decltype(sizeof 0);
inline int told(int a, int b) { printf("[%d %d]", a, b); return a * 7 + b; } struct Big { int a, b, c; }; struct Ends { int v; ~Ends() { printf("-%d ", v); } };
template <class T> T pass(T t) { return t; } template <class T> T two() { return nullptr; } template <class T> struct Keep { char c; T p; T q = nullptr; short s; }; template <class T, int N> struct Many { T a[N]; };
template <class C, class R, class... A> int kind(R (C::*)(A...)) { return 100 + sizeof...(A); } template <class C, class R, class... A> int kind(R (C::*)(A...) const) { return 200 + sizeof...(A); } template <class C, class M> int kind(M C::*) { return 1; }
template <auto P> struct At { template <class O> static decltype(auto) of(O& o) { return (o.*P); } template <class O> static int run(O& o, int n) { return (o.*P)(n); } static constexpr auto value = P; };
template <class O, class F, class... A> decltype(auto) invoke(O&& o, F f, A&&... a) { return (static_cast<O&&>(o).*f)(static_cast<A&&>(a)...); }
'''


class Class:
    pass


class Gen:
    def __init__(self, seed):
        self.r, self.n, self.classes = random.Random(seed), 0, []

    def num(self):
        self.n += 1
        return self.n

    # How often "base" is in "c" by ways without a virtual base, and whether a virtual one leads to it: only a single plain way can be converted.
    def ways(self, c, base):
        if c is base: return 1, 0
        plain = virtual = 0
        for b, v in c.bases:
            a, w = self.ways(b, base)
            if v: virtual += a + w
            else: plain, virtual = plain + a, virtual + w
        return plain, virtual

    def polymorphic(self, c):
        return bool(c.virt) or any(self.polymorphic(b) for b, _ in c.bases)

    def reaches(self, c, base):
        return self.ways(c, base) == (1, 0)

    def all_bases(self, c):
        out = []
        for b, _ in c.bases:
            for x in [b] + self.all_bases(b):
                if x not in out: out.append(x)
        return out

    def make_class(self, i):
        r, c = self.r, Class()
        c.name, c.bases, c.data, c.funcs, c.virt = 'C%d' % i, [], [], [], []
        pool = list(self.classes)
        r.shuffle(pool)
        for b in pool[:r.choice([0, 1, 1, 1, 2, 2, 3]) if i else 0]:
            # (No direct base that is a base of another one too: it could not be named.)
            if any(b in self.all_bases(o) or o in self.all_bases(b) for o, _ in c.bases): continue
            c.bases.append((b, r.random() < .25))
        names = [x for b in self.all_bases(c) for x in b.virt]
        body = []
        for k in range(r.randint(1, 3)):
            t = r.choice(['int', 'int', 'short', 'char', 'long long', 'double'])
            m = 'm%d' % self.num()
            c.data.append((m, t))
            body.append('%s%s %s = %d;' % (r.choice(['', '', '', 'alignas(16) ']) if t == 'int' else '', t, m, r.randint(1, 99)))
        first = c.data[0][0]
        for k in range(r.randint(1, 3)):
            f, n, const = 'f%d' % self.num(), self.num(), r.random() < .3
            virtual = r.random() < .4
            kind = r.choice(['int', 'int', 'int', 'Big', 'Ends'])
            result = 'told(%d, a + (int)%s)' % (n, first)
            if kind != 'int': result = '%s{%s%s}' % (kind, result, ', a, %d' % n if kind == 'Big' else '')
            body.append('%s%s %s(int a)%s { %sreturn %s; }' % ('virtual ' if virtual else '', kind, f, ' const' if const else '', '' if const else '%s += 1; ' % first, result))
            (c.funcs if not virtual else c.virt).append((f, kind, const))
        # A virtual function of a base, again here. (Only of a base there is once, and not where two bases have one of their own: the last is then not decided.)
        seen = set()
        c.over = []
        for f, kind, const in names:
            if f in seen or r.random() < .6: continue
            seen.add(f)
            n = self.num()
            result = 'told(%d, a * 2 + (int)%s)' % (n, first)
            if kind != 'int': result = '%s{%s%s}' % (kind, result, ', a, %d' % n if kind == 'Big' else '')
            body.append('%s %s(int a)%s override { return %s; }' % (kind, f, ' const' if const else '', result))
            c.over.append(f)
        # (A virtual base's function that two classes write again needs a last one: written here.)
        for f, kind, const in names:
            if f in seen: continue
            seen.add(f)
            if self.writers(c, f) > 1:
                body.append('%s %s(int a)%s override { return %s; }' % (kind, f, ' const' if const else '', 'told(%d, a)' % self.num() if kind == 'int' else '%s{told(%d, a)}' % (kind, self.num())))
                c.over.append(f)
        c.body = ' '.join(body)
        c.text = 'struct %s%s { %s };' % (c.name, ' : ' + ', '.join(('virtual ' if v else '') + b.name for b, v in c.bases) if c.bases else '', c.body)
        self.classes.append(c)

    def writers(self, c, f):
        return sum(1 for b in self.all_bases(c) if f in b.over or any(f == x[0] for x in b.virt))

    def type_of(self, c, m):
        if m[0][0] == 'm': return '%s %s::*' % (m[1], c.name)
        return '%s (%s::*)(int)%s' % (m[1], c.name, ' const' if m[2] else '')

    def spell(self, c, m, name):
        if m[0][0] == 'm': return '%s %s::*%s' % (m[1], c.name, name)
        return '%s (%s::*%s)(int)%s' % (m[1], c.name, name, ' const' if m[2] else '')

    # A member of "c" or of a base it reaches in a single plain way; and the class it is of.
    def member(self, c):
        r = self.r
        owners = [c] + [b for b in self.all_bases(c) if self.reaches(c, b)]
        o = r.choice(owners)
        again = [(f, kind, const) for b in self.all_bases(o) for f, kind, const in b.virt if f in o.over]
        return o, r.choice(o.data + o.funcs + o.virt + o.virt + again)

    def use(self, object, m, p):
        r = self.r
        if m[0][0] == 'm':
            return r.choice(['printf("%%d ", (int)(%s.*%s)); %s.*%s = 5;' % (object, p, object, p), 'printf("%%d ", (int)((&%s)->*%s));' % (object, p), '{ auto& y = %s.*%s; y = y + 2; printf("%%d ", (int)y); }' % (object, p)])
        a = r.randint(1, 9)
        call = r.choice(['(%s.*%s)(%d)' % (object, p, a), '((&%s)->*%s)(%d)' % (object, p, a), 'invoke(%s, %s, %d)' % (object, p, a)])
        field = {'int': '', 'Big': r.choice(['.a', '.b', '.c']), 'Ends': '.v'}[m[1]]
        return 'printf("%%d ", %s%s);' % (call, field)

    def function(self, k):
        r = self.r
        c = r.choice(self.classes)
        o, m = self.member(c)
        t, name = self.type_of(c, m), m[0]
        derived = [d for d in self.classes if self.reaches(d, c) and self.reaches(d, o)]
        d = r.choice(derived)
        lines = ['%s d; %s& o = d;' % (d.name, c.name)]
        source = '&%s::%s' % (o.name, name)
        # (clang 20 reads a constant that came through two classes or more as if the last were not there.)
        near = o is c or any(b is o for b, _ in c.bases)
        lines.append('using P = %s; %s = %s;' % (t, r.choice(['P p', 'P p', 'static P p', 'const P p', 'constexpr P p'] if near else ['P p', 'static P p']), source))
        lines.append(self.use('o', m, 'p'))
        for _ in range(r.randint(2, 5)):
            way = r.randint(0, 13)
            v = 'q%d' % self.num()
            if way == 0:  # To a derived class, and called on its object.
                lines.append('%s = p; %s' % (self.spell(d, m, v), self.use('d', m, v)))
                lines.append('printf("%%d%%d ", %s == %s, static_cast<P>(%s) == p);' % (v, source, v))
            elif way == 1:  # To a base, and called through it on the whole object.
                # (A pointer to a function of a class without virtual functions, one line of bases, has no room for where its class is.)
                bases = [b for b in self.all_bases(c) if self.reaches(c, b) and (m[0][0] == 'm' or self.polymorphic(b) == self.polymorphic(c))]
                if not bases: continue
                b = r.choice(bases)
                lines.append('auto %s = static_cast<%s>(p); { %s& b = d; %s }' % (v, self.type_of(b, m), b.name, self.use('b', m, v)) if self.reaches(d, b) else 'auto %s = static_cast<%s>(p);' % (v, self.type_of(b, m)))
                lines.append('{ P back = %s; printf("%%d ", back == p); }' % v)
            elif way == 2:  # Null, converted.
                lines.append('{ P z = nullptr; %s = z; printf("%%d%%d%%d%%d ", z == nullptr, %s != nullptr, !%s, z == p); z = p; printf("%%d ", z ? 1 : 2); }' % (self.spell(d, m, v), v, v))
            elif way == 3:
                lines.append('Keep<P> %s{1, p}; { auto k = pass(%s); printf("%%d%%d%%d ", (int)sizeof k, k.p == p, k.q == nullptr); %s }' % (v, v, self.use('o', m, 'k.p')))
            elif way == 4:
                o2, m2 = self.member(c)
                if self.type_of(c, m2) != t: m2, o2 = m, o
                lines.append('Many<P, 3> %s{{p, nullptr, &%s::%s}}; for (P x : %s.a) { if (x) { %s } else printf("null "); }' % (v, o2.name, m2[0], v, self.use('o', m, 'x')))
            elif way == 5:
                lines.append('{ auto l = [w = p, &o](auto& x) { %s return w == %s; }; printf("%%d ", l(d)); }' % (self.use('x', m, 'w'), source))
            elif way == 6:
                lines.append('printf("%%d ", kind(p)); { P z = pass<P>(%s); %s }' % (source, self.use('o', m, 'z')))
            elif way == 7 and m[0][0] == 'm' and near:
                lines.append('At<static_cast<P>(%s)>::of(o) = 3; printf("%%d ", (int)At<static_cast<P>(%s)>::of(o));' % (source, source))
            elif way == 7 and m[1] == 'int' and near:
                lines.append('printf("%%d ", At<static_cast<P>(%s)>::run(o, 4));' % source)
            elif way == 8:
                lines.append('printf("%d ", (int)sizeof(P));')
            elif way == 9:
                lines.append('{ static const P t[] = {%s, nullptr, %s}; int i = pass(2); printf("%%d%%d ", t[i] == t[0], t[i - 1] == t[0]); %s }' % (source, source, self.use('o', m, 't[i]')))
            elif way == 10:
                lines.append('{ P z = pass(%d) > 4 ? %s : nullptr; if (z) { %s } else printf("no "); }' % (r.randint(1, 9), source, self.use('o', m, 'z')))
            elif way == 11 and m not in o.virt and m[0] not in o.over and o is c:  # (Two pointers to a virtual function do not compare in a constant.)
                lines.append('{ constexpr P z = %s; constexpr bool same = z == static_cast<P>(%s) && z != nullptr; printf("%%d ", same); %s }' % (source, source, self.use('o', m, 'z')))
            elif way == 12:
                lines.append('{ struct L { P p; int n; int go(%s& o) { %s return n; } } l = {p, 8}; printf("%%d ", l.go(o)); }' % (c.name, self.use('o', m, 'p')))
            elif way == 13:
                lines.append('G%d.p = p; { auto& g = G%d; %s } G%d = {}; printf("%%d ", G%d.p == nullptr);' % (k, k, self.use('o', m, 'g.p'), k, k))
        return 'struct { int n; %s; } G%d;\nvoid t%d() {\n    %s\n    printf("\\n"); }' % (self.spell(c, m, 'p'), k, k, '\n    '.join(lines))

    def program(self):
        r = self.r
        for i in range(r.randint(4, 8)): self.make_class(i)
        out = [PRE]
        # Some classes are named before they are known: a pointer to a member of one holds everything.
        early = [c for c in self.classes if r.random() < .25]
        for c in early:
            out.append('struct %s; using ED%s = int %s::*; using EF%s = int (%s::*)(int); struct Early%s { ED%s d; char x; EF%s f; }; extern Early%s early%s; inline int size%s(Early%s e) { return (e.d == nullptr) * 2 + (e.f == nullptr); }' %
                       ((c.name,) * 12))
        out += [c.text for c in self.classes]
        calls = []
        for c in early:
            data = [(o, m) for o in [c] + [b for b in self.all_bases(c) if self.reaches(c, b)] for m in o.data if m[1] == 'int']
            funcs = [(o, m) for o in [c] + [b for b in self.all_bases(c) if self.reaches(c, b)] for m in o.funcs + o.virt if m[1] == 'int' and not m[2]]
            d = '&%s::%s' % (lambda x: (x[0].name, x[1][0]))(r.choice(data)) if data and r.random() < .8 else 'nullptr'
            f = '&%s::%s' % (lambda x: (x[0].name, x[1][0]))(r.choice(funcs)) if funcs and r.random() < .8 else '0'
            out.append('Early%s early%s{%s, 1, %s};' % (c.name, c.name, d, f))
            calls.append('{ %s o; Early%s e = early%s; printf("%%d %%d %%d ", (int)sizeof e, size%s(e), size%s({})); if (e.d) printf("%%d ", o.*e.d); if (e.f) printf("%%d ", (o.*e.f)(3)); printf("\\n"); }' % ((c.name,) * 5))
        # Tables of a namespace: known while compiling.
        for k in range(r.randint(1, 4)):
            c = r.choice(self.classes)
            o, m = self.member(c)
            o2, m2 = self.member(c)
            if self.type_of(c, m2) != self.type_of(c, m): o2, m2 = o, m
            t, one, two = self.type_of(c, m), '&%s::%s' % (o.name, m[0]), '&%s::%s' % (o2.name, m2[0])
            if r.random() < .3: one, two = '(%s)' % one, 'static_cast<%s>(%s)' % (t, two)
            out.append('using T%d = %s; %sstruct { const char* name; T%d p; int n; } table%d[] = {{"a", %s, 1}, {"b", %s, 2}, {"c", two<T%d>(), 3}, {"d"}, {"e", %s}}; %sT%d only%d = %s; T%d none%d;' %
                       (k, t, r.choice(['', 'static ', 'const ', 'static const ']), k, k, one, r.choice(['nullptr', '0', '{}']), k, two, r.choice(['', 'inline ', 'static ']), k, k, one, k, k))
            calls.append('{ %s o; for (auto& x : table%d) { printf("%%s%%d ", x.name, x.n); T%d p = x.p; if (p) { %s } } T%d p = only%d; %s printf("%%d\\n", none%d == nullptr); }' % (c.name, k, k, self.use('o', m, 'p'), k, k, self.use('o', m, 'p'), k))
        count = r.randint(6, 10)
        out += [self.function(k) for k in range(count)]
        out.append('int run() { %s\n    %s return 0; }' % ('\n    '.join(calls), ' '.join('printf("%d: "); t%d();' % (k, k) for k in range(count))))
        return '\n'.join(out)


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count): print('%%%% s%d' % (seed + i)), print(Gen(seed + i).program())
