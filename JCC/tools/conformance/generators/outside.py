# outside.py SEED COUNT: members defined outside of their classes: functions, templates, constructors, operators, conversion functions,
# static variables, nested classes and enumerations of class templates, of the templates nested in them, of partial specializations, and
# single members specialized; the template parameters renamed, with constraints and default arguments, while names of the class mean something
# else outside of it. Every function tells which it is, of which types, and what it was given.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<class T> inline constexpr int kind = 1; template<class T> inline constexpr int kind<const T> = 10 + kind<T>; template<class T> inline constexpr int kind<T&> = 100 + kind<T>;
template<class T> inline constexpr int kind<T&&> = 200 + kind<T>; template<class T> inline constexpr int kind<T*> = 400 + kind<T>; template<> inline constexpr int kind<char> = 2;
template<> inline constexpr int kind<short> = 3; template<> inline constexpr int kind<double> = 4; template<> inline constexpr int kind<long long> = 5;
template<class T> concept Small = sizeof(T) <= 2; template<class T> concept Whole = requires(T t) { t % 2; }; template<class T, int N> concept Fits = sizeof(T) >= N;
constexpr int mix(int a, int b) { return (a * 31 + b * 7 + 3) % 100003; }
template<class T, int N> struct Base { T at[N]; int held = 3; static constexpr int based = N + 20; int from(int x) const { return x * 2 + N; } template<class A> int each(A) const { return kind<A> + N; } using Kept = T*; };
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
// What the classes have too, and mean by it something else.
struct Num { operator int() const { return 9999; } }; using Ref = Num; enum Color { Red = 9000, Green }; constexpr int size = 8888; inline int help(int) { return 7777; } template<class T> inline int tool(T) { return 6666; } struct In { int v = 5555; };
'''


class Gen:
    def __init__(self, r):
        self.r, self.k, self.out, self.after, self.uses = r, 0, [], [], []

    def id(self):
        self.k += 1
        return self.k

    # The class template `c` (its name for a user, "C1"): its parameters are a type and, perhaps, a number.
    def cls(self):
        r = self.r
        c = 'C%d' % self.id()
        has_n = r.random() < .6
        con = r.choice(['', '', '', 'Whole ', 'Fits<1> ']) if r.random() < .5 else ''
        heads = lambda t, n: 'template<%s%s%s>' % (con or r.choice(['class ', 'typename ']), t, ', int %s' % n if has_n else '')
        spec = r.choice([None, None, 'ptr' if not con else None, 'two' if has_n else None])
        # What it is in: nothing, a namespace or a class template, which have names of their own.
        self.where = r.choice(['', '', 'namespace', 'class'])
        self.w = '%s%d' % ('Z' if self.where == 'namespace' else 'O', self.id())
        own = ' constexpr int size = 7000; inline int help(int) { return 7001; } struct In { int v = 7002; }; '
        if self.where == 'namespace': self.out.append('namespace %s {%s}' % (self.w, own))
        self.inner, self.outer = [], []
        self.one(c, heads, has_n, None, con)
        if spec: self.one(c, heads, has_n, spec, con)
        # (Or a whole specialization, whose members outside have no head of their own.)
        if self.where != 'class' and r.random() < .4: self.one(c, heads, has_n, 'full', con)
        if self.where == 'class':
            self.out.append('template<class W> struct %s {%s%s };' % (self.w, own.replace(' constexpr', ' static constexpr').replace('inline', 'static') + 'using Wide = W;', '\n'.join(self.inner)))
            self.out += self.outer

    # The primary template, or a partial specialization of it.
    def one(self, c, heads, has_n, spec, con):
        r = self.r
        two, full_ = spec in ('two', 'full'), spec == 'full'
        whole = r.choice(['unsigned', 'signed char', 'wchar_t'])
        def head(t, n):
            if full_: return 'template<>'
            return ('template<%s%s>' % (con or 'class ', t)) if two else ('template<class %s%s>' % (t, ', int %s' % n if has_n else '')) if spec == 'ptr' else heads(t, n)
        def named(t, n):
            if full_: t = whole
            return '%s<%s%s>' % (c, t + ('*' if spec == 'ptr' else ''), (', 2' if two else ', ' + n) if has_n else '')
        ns = '2' if two else 'N'
        n_in = '2' if full_ and has_n else ns if has_n else '3'
        body, outs = [], []
        body.append('using Num = %s; using Ref = Num&; T%s* unused = nullptr; int v = 1; enum Color { Red = %d, Green };' % (r.choice(['T', 'long long', 'short', 'T*' if False else 'char']), '', r.randint(1, 50)))
        order = []
        t2, n2 = r.choice([('U', 'M'), ('T', 'N'), ('Tx', 'size_'), ('Num_', 'N')])
        H, Q = '' if full_ else head(t2, n2), named(t2, n2)
        if full_: t2 = whole; body.insert(0, 'using T = %s;' % whole)
        QT = Q
        if self.where == 'namespace': QT = Q = self.w + '::' + Q
        if self.where == 'class':
            ow = r.choice(['W', 'V', 'Wx'])
            H, QT, Q = 'template<class %s> %s' % (ow, H), '%s<%s>::template %s' % (self.w, ow, Q), '%s<%s>::%s' % (self.w, ow, Q)
        num = '2' if two and has_n else n2 if has_n else '3'
        me = lambda: '%d' % self.id()
        what = lambda extra: 'sum(%s)' % ', '.join([me(), 'kind<%s>' % t2, num] + (['kind<Wide>', 'kind<%s>' % ow] if self.where == 'class' and r.random() < .5 else []) + extra)
        calls = []
        names = r.sample([x for x in range(21) if not full_ or x not in (5,)], r.randint(4, 9))
        late = ['help(v)', 'size', 'Green', 'static_cast<int>(sizeof(Num))', 'tool(v)', 'In{}.v', 'kind<Ref>', 'this->v']
        body.append('int help(int x) const { return x + 1; } static constexpr int size = %d; template<class X> int tool(X x) const { return static_cast<int>(x) + 2; } struct In { int v = 4; };' % r.randint(2, 9)) if r.random() < .5 else order.append('late')
        def some(static=False):
            k = r.sample([x for x in late if not static or x in ('size', 'Green', 'static_cast<int>(sizeof(Num))', 'In{}.v', 'kind<Ref>')], r.randint(1, 3))
            return k
        for i in names:
            f = 'f%d' % self.id()
            if i == 0:
                q = r.choice(['', ' const', ' &', ' const &', ' noexcept'])
                body.append('int %s(Num x, int y = size)%s;' % (f, q))
                outs.append('%s int %s::%s(Num a, int b)%s { return %s; }' % (H, Q, f, q, what(['a', 'b'] + some())))
                calls.append('o.%s(3)' % f); calls.append('o.%s(3, 4)' % f)
            elif i == 1:
                body.append('static Num %s(Ref x);' % f)
                outs.append('%s typename %s::Num %s::%s(Ref a) { a = static_cast<Num>(a + 1); return static_cast<Num>(%s %% 100); }' % (H, QT, Q, f, what(['a'] + some(True))))
                calls.append('[&] { typename @::Num z = 5; return static_cast<int>(@::%s(z)) + z; }()' % f)
            elif i == 2:
                body.append('auto %s(Ref x) -> Num;' % f)
                outs.append('%s auto %s::%s(Ref a) -> Num { return static_cast<Num>(%s %% 90); }' % (H, Q, f, what(['a'] + some())))
                calls.append('[&] { typename @::Num z = 5; return static_cast<int>(o.%s(z)); }()' % f)
            elif i == 3:
                # A member template, its own parameters renamed too, overloaded by its constraint.
                w = r.choice(['Small', 'Whole', 'Fits<4>'])
                body.append('template<class A> int %s(A a, Num n); template<%s A> int %s(A a, Num n);' % (f, w, f))
                a = r.choice(['A', 'B', 'Ref_'])
                two_ = ['%s template<class %s> int %s::%s(%s x, Num n) { return %s; }' % (H, a, Q, f, a, what(['x', 'n', 'kind<%s>' % a] + some())),
                        '%s template<%s %s> int %s::%s(%s x, Num n) { return %s; }' % (H, w, a, Q, f, a, what(['x', 'n', 'kind<%s>' % a] + some()))]
                r.shuffle(two_); outs += two_
                calls += ['o.%s(5, 6)' % f, "o.%s('a', 6)" % f, 'o.%s(5.5, 6)' % f]
            elif i == 4:
                # A template by a type, a number or a pack.
                body.append('template<class A> int %s(); template<int K> int %s(); template<class... A> int %s(A... a);' % (f, f, f + 'p'))
                outs += ['%s template<class X> int %s::%s() { return %s; }' % (H, Q, f, what(['kind<X>'] + some())), '%s template<int X> int %s::%s() { return %s; }' % (H, Q, f, what(['X'] + some())),
                         '%s template<class... X> int %s::%sp(X... x) { return %s + (static_cast<int>(x) + ... + 0) + static_cast<int>(sizeof...(X)); }' % (H, Q, f, what(some()))]
                calls += ['o.template %s<short>()' % f, 'o.template %s<7>()' % f, "o.%sp(1, 'b')" % f, 'o.%sp()' % f]
            elif i == 5:
                g = r.choice(['', ' const'])
                body.append('int %s() requires Small<T>; int %s() requires (!Small<T>);' % (f, f))
                outs += ['%s int %s::%s() requires Small<%s> { return %s; }' % (H, Q, f, t2, what(some())), '%s int %s::%s() requires (!Small<%s>) { return %s; }' % (H, Q, f, t2, what(some()))]
                calls.append('o.%s()' % f)
            elif i == 6:
                s = 's%d' % self.id()
                body.append('static int %s; static const Num %sa[]; static T* %sp;' % (s, s, s))
                outs += ['%s int %s::%s = %s;' % (H, Q, s, what(some(True))), '%s const typename %s::Num %s::%sa[] = {1, 2, static_cast<Num>(size)};' % (H, QT, Q, s),
                         '%s %s* %s::%sp = nullptr;' % (H, t2, Q, s)]
                calls += ['@::%s' % s, 'static_cast<int>(sizeof(@::%sa) / sizeof(@::%sa[0])) + static_cast<int>(@::%sa[2])' % (s, s, s), '(@::%sp == nullptr)' % s]
            elif i == 7:
                # A class of it, whose members are outside too.
                k = 'K%d' % self.id()
                body.append('struct %s; int %s();' % (k, f))
                outs += ['%s struct %s::%s { Num n; int g(Ref r); static int s; %s(Num x); struct Deep; };' % (H, Q, k, k), '%s %s::%s::%s(Num x) : n(x) { }' % (H, Q, k, k),
                         '%s int %s::%s::g(Ref r) { return %s; }' % (H, Q, k, what(['r', 'n', 's'] + some(True))), '%s int %s::%s::s = size + 1;' % (H, Q, k),
                         '%s struct %s::%s::Deep { int d = %s; int h() const; };' % (H, Q, k, what(some(True))), '%s int %s::%s::Deep::h() const { return d + size; }' % (H, Q, k),
                         '%s int %s::%s() { Num z = 3; %s o(4); typename %s::Deep d; return %s + o.g(z) + d.h(); }' % (H, Q, f, k, k, what([]))]
                calls.append('o.%s()' % f)
            elif i == 8:
                # A template in it, with a partial specialization outside.
                k = 'M%d' % self.id()
                body.append('template<class A, int J = size> struct %s; int %s();' % (k, f))
                outs += ['%s template<class A, int L> struct %s::%s { int g(A a, Num n) const; template<class B> static int t(B b); };' % (H, Q, k),
                         '%s template<class B> struct %s::%s<B*, 4> { int g(B* a, Num n) const; };' % (H, Q, k),
                         '%s template<class Y, int J> int %s::%s<Y, J>::g(Y a, Num n) const { return %s; }' % (H, Q, k, what(['J', 'kind<Y>', 'n'] + some(True))),
                         '%s template<class Y> int %s::%s<Y*, 4>::g(Y* a, Num n) const { return %s; }' % (H, Q, k, what(['kind<Y>', 'n'] + some(True))),
                         '%s template<class Y, int J> template<class B> int %s::%s<Y, J>::t(B b) { return %s; }' % (H, Q, k, what(['J', 'kind<Y>', 'kind<B>', 'b'] + some(True))),
                         '%s int %s::%s() { short z = 3; return %s<short>().g(z, 1) + %s<short*, 4>().g(&z, 1) + %s<short*, 5>().g(&z, 2) + %s<int, 2>::t(z); }' % (H, Q, f, k, k, k, k)]
                calls.append('o.%s()' % f)
            elif i == 9:
                body.append('%s(Num x, char); template<class A> %s(A* p, Num n);' % (c, c))
                outs += ['%s %s::%s(Num x, char) : v(%s %% 1000) { }' % (H, Q, c, what(['x', 'size'])), '%s template<class Z> %s::%s(Z* p, Num n) : %s(n, \'a\') { v += kind<Z>; }' % (H, Q, c, c)]
                calls += ["@(3, 'c').v", '@(static_cast<short*>(nullptr), 2).v']
            elif i == 10:
                body.append('operator Num*(); explicit operator bool() const; template<class A> requires Whole<A> operator A() const;')
                outs += ['%s %s::operator Num*() { static Num z = static_cast<Num>(%s %% 100); return &z; }' % (H, Q, what(some())), '%s %s::operator bool() const { return %s %% 2; }' % (H, Q, what([])),
                         '%s template<class A> requires Whole<A> %s::operator A() const { return static_cast<A>(%s %% 80); }' % (H, Q, what(['kind<A>']))]
                calls += ['static_cast<int>(*static_cast<typename @::Num*>(o))', 'static_cast<bool>(o)', '[&] { short z = o; return z; }()']
            elif i == 11:
                body.append('int operator[](Num i) const; %s& operator+=(const %s& o); template<class A> int operator()(A a, int d = Green) const;' % (c, c))
                outs += ['%s int %s::operator[](Num i) const { return %s; }' % (H, Q, what(['i'] + ['size'])), '%s typename %s::Self& %s::operator+=(const %s& o) { v += o.v + %s %% 100; return *this; }' % (H, QT, Q, c, what([])),
                         '%s template<class A> int %s::operator()(A a, int d) const { return %s; }' % (H, Q, what(['a', 'd', 'kind<A>']))]
                calls += ['o[3]', '(o += o).v', "o('a')", 'o(2.5, 6)']
            elif i == 12:
                e = 'E%d' % self.id()
                body.append('enum class %s : short; %s %s(%s e);' % (e, e, f, e))
                outs += ['%s enum class %s::%s : short { A = size, B = %s, C };' % (H, Q, e, num), '%s typename %s::%s %s::%s(%s e) { return e == %s::B ? %s::A : %s::C; }' % (H, QT, e, Q, f, e, e, e, e)]
                calls += ['static_cast<int>(o.%s(@::%s::B))' % (f, e), 'static_cast<int>(o.%s(@::%s::A)) + static_cast<int>(sizeof(typename @::%s))' % (f, e, e)]
            elif i == 13:
                s = 'w%d' % self.id()
                body.append('template<class A> static int %s; template<int I> static const Num %sn;' % (s, s))
                outs += ['%s template<class A> int %s::%s = %s;' % (H, Q, s, what(['kind<A>'] + some(True))), '%s template<class A> int %s::%s<A*> = %s;' % (H, Q, s, what(['kind<A>'] + some(True))),
                         '%s template<int I> const typename %s::Num %s::%sn = static_cast<Num>(I + size);' % (H, QT, Q, s)]
                calls += ['@::template %s<short>' % s, '@::template %s<short*>' % s, 'static_cast<int>(@::template %sn<3>)' % s]
            elif i == 14:
                # A result that is deduced from the body outside, and one computed from members.
                body.append('auto %s(int x); decltype(auto) %sr(); auto %st(int x) -> decltype(size + x);' % (f, f, f))
                outs += ['%s auto %s::%s(int x) { if constexpr (sizeof(%s) > 2) return static_cast<Num>(x %% 100); else return %s; }' % (H, Q, f, t2, what(['x'] + some())),
                         '%s decltype(auto) %s::%sr() { return (v); }' % (H, Q, f), '%s auto %s::%st(int x) -> decltype(size + x) { return %s; }' % (H, Q, f, what(['x']))]
                calls += ['static_cast<int>(o.%s(6)) + kind<decltype(o.%s(6))>' % (f, f), '(o.%sr() = 8)' % f, 'o.%st(4)' % f]
            elif i == 16:
                # What a class it derives from has.
                base = 'Base<%s, %s>' % ('T', n_in)
                b2 = 'Base<%s, %s>' % (t2, num)
                k = 'B%d' % self.id()
                body.append('struct %s; int %s();' % (k, f))
                outs += ['%s struct %s::%s : Base<%s, %s> { using Up = Base<%s, %s>; using Up::held; int own = size; int f(); template<class A> int g(A a); static typename Up::Kept k(Num n); };' % (H, Q, k, t2, num, t2, num),
                         '%s int %s::%s::f() { return %s; }' % (H, Q, k, what(['held', 'own', 'this->from(own)', 'Up::based', 'this->template each<Num>(1)', 'size'])),
                         '%s template<class B> int %s::%s::g(B b) { typename Up::Kept p = nullptr; return %s; }' % (H, Q, k, what(['kind<decltype(p)>', 'Up::from(b)', 'held', 'own'])),
                         '%s auto %s::%s::k(Num n) -> typename Up::Kept { static %s z[2]; return z + (static_cast<int>(n) %% 2); }' % (H, Q, k, t2),
                         '%s int %s::%s() { %s o; return %s + o.f() + o.g(3) + static_cast<int>(%s::k(1) - %s::k(2)); }' % (H, Q, f, k, what([]), k, k)]
                calls.append('o.%s()' % f)
            elif i == 17:
                # Whether it may throw, and for what it is there, by names of the class.
                body.append('int %s(Num x) noexcept(size > 4); template<class A> int %s(A a) noexcept(sizeof(A) == size) requires (sizeof(A) > sizeof(Num)); template<class A> int %s(A a) requires (sizeof(A) <= sizeof(Num));' % (f, f + 'q', f + 'q'))
                outs += ['%s int %s::%s(Num x) noexcept(size > 4) { return %s; }' % (H, Q, f, what(['x', 'noexcept(this->%s(x))' % f, 'size'])),
                         '%s template<class B> int %s::%sq(B x) requires (sizeof(B) <= sizeof(Num)) { return %s; }' % (H, Q, f, what(['x', 'kind<B>'])),
                         '%s template<class B> int %s::%sq(B x) noexcept(sizeof(B) == size) requires (sizeof(B) > sizeof(Num)) { return %s; }' % (H, Q, f, what(['x', 'kind<B>']))]
                calls += ['o.%s(4) + noexcept(o.%s(4))' % (f, f), "o.%sq('a')" % f, 'o.%sq(8LL)' % f]
            elif i == 18:
                # Default arguments of templates and of functions, written in the class or outside of it.
                body.append('template<class A = Num, int I = size> int %s(A a = {}, int b = help_(I)); static constexpr int help_(int x) { return x * 3; } int %so(int a, Num b, int c = size);' % (f, f))
                outs += ['%s template<class Y, int I> int %s::%s(Y a, int b) { return %s; }' % (H, Q, f, what(['kind<Y>', 'I', 'a', 'b'])),
                         '%s int %s::%so(int a, Num b, int c) { return %s; }' % (H, Q, f, what(['a', 'b', 'c'] + some()))]
                calls += ['o.%s()' % f, 'o.template %s<short, 6>(2)' % f, 'o.%so(1, 2)' % f]
            elif i == 19:
                # Lambdas, local classes and static variables in a body outside.
                body.append('int %s(Num x); template<class A> int %sl(A a);' % (f, f))
                outs += ['%s int %s::%s(Num x) { static int runs = size; struct In2 { Num n; int g() { return n + size; } }; auto l = [&](auto y) { runs += y; return sum(kind<decltype(y)>, runs, x, v, size); }; return %s; }' % (H, Q, f, what(['l(x)', 'l(3)', 'In2{x}.g()'])),
                         '%s template<class B> int %s::%sl(B b) { enum { size = 4 }; using Num = B; Num z = b; return [=, this]<class R>(R r) { return %s; }(z); }' % (H, Q, f, what(['size', 'kind<R>', 'kind<Num>', 'v', 'z']))]
                calls += ['o.%s(2)' % f, 'o.%s(3)' % f, "o.%sl('c')" % f]
            elif i == 20:
                # Comparisons and a friend; what is deleted for others.
                body.append('bool operator==(const %s& o) const; bool operator<(Num n) const; friend int %s(const %s& o, Num n) { return o.v + n + size; } template<class A> int %sd(A) = delete; int %sd(Num n);' % (c, f, c, f, f))
                outs += ['%s bool %s::operator==(const %s& o) const { return v == o.v && size > 3; }' % (H, Q, c), '%s bool %s::operator<(Num n) const { return v < static_cast<int>(n) + size; }' % (H, Q),
                         '%s int %s::%sd(Num n) { return %s; }' % (H, Q, f, what(['n']))]
                calls += ['(o == o) * 2 + (o != o)', 'o.operator<(3)', '%s(o, 5)' % f, '[&] { typename @::Num n = 3; return o.%sd(n); }()' % f]
            else:
                # Two that differ by what the class calls its parameters.
                body.append('int %s(T* p, Num n); int %s(const T* p, Num n); template<class A> int %s(A (&a)[%s], T t);' % (f, f, f, n_in))
                outs += ['%s int %s::%s(%s* p, Num n) { return %s; }' % (H, Q, f, t2, what(['n'] + some())), '%s int %s::%s(const %s* p, Num n) { return %s; }' % (H, Q, f, t2, what(['n'] + some())),
                         '%s template<class A> int %s::%s(A (&a)[%s], %s t) { return %s; }' % (H, Q, f, num, t2, what(['a[0]', 'kind<A>'] + some()))]
                calls += ['o.%s(o.unused, 3)' % f, 'o.%s(static_cast<decltype(+*o.unused) const*>(nullptr) == nullptr ? static_cast<const typename @::Arg*>(nullptr) : nullptr, 3)' % f]
        body.append('using Arg = T; using Self = %s;' % c)
        if order: body.append('int help(int x) const { return x + 1; } template<class X> int tool(X x) const { return static_cast<int>(x) + 2; } struct In { int v = 4; };')
        if order: body.insert(0, 'static constexpr int size = %d;' % r.randint(2, 9))
        text = '%s struct %s { %s(); %s };' % (head('T', 'N'), named('T', 'N') if spec else c, c, '\n  '.join(body))
        outs.append('%s %s::%s() = default;' % (H, Q, c))
        # (In any order, but a class before its members, and what a member gives before a use of its deduced type.)
        if self.where == 'class':
            self.inner.append(text)
            self.outer += outs
        else:
            self.out.append('namespace %s { %s }' % (self.w, text) if self.where else text)
            self.out += outs
        for _ in range(1 if full_ else r.randint(1, 2)):
            t = whole if full_ else r.choice(['int', 'char', 'short', 'long long'] + ([] if con else ['double'])) + ('*' if spec == 'ptr' else '')
            full = '%s<%s%s>' % (c, t, ', %d' % (2 if two else r.choice([1, 3, 4])) if has_n else '')
            if self.where: full = '%s::%s' % (self.w + ('<%s>' % r.choice(['int', 'char', 'short*']) if self.where == 'class' else ''), full)
            if spec is None and (con or r.random() < .3):
                # One member for one class.
                fs = [x for x in outs if ' requires' not in x and '::f' in x and 'template<' not in x[x.index('>') + 1:x.index('{')] and '(Num a, int b)' in x]
                if fs:
                    y = fs[0]; name = y[y.index('::f') + 2:y.index('(Num a')]; q = y[y.index('int b)') + 6:y.index('{')]
                    self.after.append('template<> int %s::%s(Num a, int b)%s { return sum(%s, a, b, size, v); }' % (full, name, q, me()))
            uses = []
            for x in calls: uses.append('printf("%%d ", static_cast<int>(%s));' % x.replace('typename @', full).replace('@', full))
            self.uses.append('{ %s o; %s printf("\\n"); }' % (full, ' '.join(uses)))

    def case(self):
        for _ in range(self.r.randint(1, 3)): self.cls()
        seen, after = set(), []
        for a in self.after:
            key = a[:a.index('(')]
            if key not in seen: seen.add(key); after.append(a)
        return PRE + '\n'.join(self.out + after) + '\nint run() { %s\n  return 5; }\n' % '\n  '.join(self.uses)


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random(seed * 100003 + i)).case())


main()
