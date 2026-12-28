# ctad.py SEED N: random class templates (constructors, constructor templates, constraints, explicit, defaults, packs, aggregates,
# bases, member types), deduction guides beside them, and declarations "K v(args);" in every form that deduce the arguments. Each
# statement mixes in the type deduced and the constructor called. What clang 20 (clang++ on PATH) refuses is left out.
import random, re, subprocess, sys
seed, count = int(sys.argv[1]), int(sys.argv[2])
CLANG = ['clang++', '--target=x86_64-pc-windows-msvc', '-std=c++20', '-w', '-fsyntax-only', '-ferror-limit=0', '-xc++', '-']
PRE = '''namespace std { template <class E> struct initializer_list { const E* a; const E* b; const E* begin() const { return a; } const E* end() const { return b; } unsigned long long size() const { return b - a; } }; }
static unsigned h = 0;
static void note(int x) { h = h * 131 + static_cast<unsigned>(x) + 1; }
struct A { int v = 1; A() {} A(int x) : v(x) {} operator double() const { return v; } };
struct D : A { D() {} using type = short; };
template <class T> struct W { T t; W() : t() {} W(T x) : t(x) {} using type = T; };
template <class T> struct DW : W<T> { using W<T>::W; };
template <class T> struct Id { static constexpr int v = 1; };
template <> struct Id<int> { static constexpr int v = 2; };
template <> struct Id<char> { static constexpr int v = 3; };
template <> struct Id<double> { static constexpr int v = 4; };
template <> struct Id<short> { static constexpr int v = 5; };
template <> struct Id<A> { static constexpr int v = 6; };
template <> struct Id<D> { static constexpr int v = 7; };
template <> struct Id<long long> { static constexpr int v = 8; };
template <> struct Id<bool> { static constexpr int v = 9; };
template <> struct Id<float> { static constexpr int v = 10; };
template <> struct Id<decltype(nullptr)> { static constexpr int v = 11; };
template <class T> struct Id<T*> { static constexpr int v = 20 + 3 * Id<T>::v; };
template <class T> struct Id<const T> { static constexpr int v = 21 + 5 * Id<T>::v; };
template <class T> struct Id<T&> { static constexpr int v = 22 + 7 * Id<T>::v; };
template <class T> struct Id<T&&> { static constexpr int v = 23 + 11 * Id<T>::v; };
template <class T, unsigned long long N> struct Id<T[N]> { static constexpr int v = 24 + 13 * Id<T>::v + N; };
template <class R, class... P> struct Id<R(P...)> { static constexpr int v = 25 + (Id<R>::v + ... + (3 * Id<P>::v)); };
template <template <class...> class C, class... T> struct Id<C<T...>> { static constexpr int v = 26 + (sizeof...(T) + ... + (17 * Id<T>::v)); };
template <template <class, int> class C, class T, int N> struct Id<C<T, N>> { static constexpr int v = 27 + 19 * Id<T>::v + N; };
template <class T> T& lv();
template <class T> concept Small = sizeof(T) <= 4;
int fn(int x) { return x; }
char fc(short, double) { return 1; }
'''
def kind(r, i):
    """one class template K<i>"""
    n = 'K%d' % i; L = []
    shape = r.choice(['T', 'T', 'TU', 'TU', 'TN', 'P', 'TPd', 'TUd'])
    head = {'T': 'template <class T>', 'TU': 'template <class T, class U>', 'TN': 'template <class T, int N>', 'P': 'template <class... T>', 'TPd': 'template <class T, class... U>',
            'TUd': 'template <class T, class U = %s>' % r.choice(['int', 'T*', 'W<T>'])}[shape]
    two = shape in ('TU', 'TUd'); pack = shape in ('P', 'TPd')
    if r.random() < .2:
        # an aggregate
        f = {'T': ['T a;', r.choice(['T b;', 'int b;', 'W<T> b;', 'T b[2];', 'T* b;'])], 'TU': ['T a;', 'U b;'], 'TN': ['T a[N];'], 'P': ['int a;'], 'TPd': ['T a;'], 'TUd': ['T a;', 'U b;']}[shape]
        L.append('%s struct %s { %s int k = 5; int id() const { return k; } };' % (head, n, ' '.join(f)))
    else:
        T = ['T', 'T', 'const T&', 'T&&', 'T&', 'T*', 'const T*', 'W<T>', 'const W<T>&', 'std::initializer_list<T>', 'T, T', 'T, int', 'const T&, const T&', 'int', 'typename W<T>::type', 'T (*)(int)', 'T, typename W<T>::type']
        if two: T += ['T, U', 'T, U', 'const T&, U&&', 'U, T', 'T*, U', 'W<T>, W<U>', 'T (*)(U)', 'T, U, int', 'U (*)(T), int'] * 2
        if shape == 'TN': T = ['T (&)[N]', 'const T (&)[N]', 'T (&&)[N]', 'T (&)[N], int', 'T, T (&)[N]', 'const T (&)[N], T']
        if pack: T = {'P': ['T...', 'const T&...', 'T&&...', 'W<T>...', 'int, T...', 'T*...'], 'TPd': ['T, U...', 'const T&, U&&...', 'T, W<U>...', 'T*, U...', 'T, int, U...', 'T']}[shape]
        r.shuffle(T); body = []; seen = set()
        for j, t in enumerate(T[:r.choice([1, 2, 2, 3, 4])]):
            q = r.random(); d = ''
            if ',' not in t and '...' not in t and '&' not in t and '(' not in t and r.random() < .15: d = ', int = 4'
            pre = 'explicit ' if q < .2 else ''; post = ' requires Small<T>' if .2 < q < .3 and shape != 'P' else ''
            body.append('%s%s(%s%s)%s { k = %d; }' % (pre, n, t, d, post, 10 + j))
        if r.random() < .35: body.append('template <class X> %s(X, %s) { k = 20; }' % (n, r.choice(['T', 'const T&', 'X', 'int', 'T*']) if shape != 'P' else 'int'))
        if r.random() < .2: body.append('template <class X> %s(X&&) { k = 21; }' % n)
        if r.random() < .3: body.append('%s() { k = 22; }' % n)
        if r.random() < .25: body.append('%s(const %s& o) { k = o.k + 100; }' % (n, n))
        r.shuffle(body)
        L.append('%s struct %s { int k = 0; %s int id() const { return k; } };' % (head, n, ' '.join(body)))
    G = {'T': [('class T', 'T, T', 'T'), ('class T', 'T*', 'T'), ('class T', 'T&&', 'T'), ('class T', 'W<T>', 'T'), ('class T', 'const T&', 'T*'), ('class T, class V', 'T, V', 'decltype(T() + V())'), ('', 'int', 'double'), ('', 'const char*', 'char'), ('class T, unsigned long long M', 'const T (&)[M]', 'T'), ('class T', 'T', 'W<T>'), ('Small T', 'T', 'short'), ('class... V', 'V...', 'int'), ('class R, class... V', 'R (*)(V...)', 'R')],
         'TU': [('class T', 'T', 'T, T'), ('class T, class U', 'T, U', 'U, T'), ('class T, class U', 'T*, U*', 'T, U'), ('class T', 'T, int', 'T, char'), ('', 'int, int', 'A, D'), ('class R, class P', 'R (*)(P)', 'P, R'), ('class T, class... V', 'T, V...', 'T, W<T>')],
         'TN': [('class T, class... V', 'T, V...', 'T, 1 + sizeof...(V)'), ('class T', 'T', 'T, 7'), ('class T, unsigned long long M', 'const T (&)[M]', 'const T, M')],
         'P': [('class... V', 'V...', 'V*...'), ('class V', 'V', 'V, V'), ('class V, class... X', 'V*, X...', 'X..., V'), ('', 'int', '')],
         'TPd': [('class... V', 'V...', 'int, V...'), ('class V', 'V, int', 'V, V'), ('class V, class... X', 'const V&, X...', 'X..., V')]}
    G['TUd'] = G['TU'] + [('class T', 'T*', 'T')]
    for g in r.sample(G[shape], r.choice([0, 0, 1, 1, 2])):
        rq = ' requires Small<T>' if 'class T' in g[0] and r.random() < .15 else ''
        L.append('%s%s%s%s(%s) -> %s<%s>;' % ('template <%s>%s ' % (g[0], rq) if g[0] else '', 'explicit ' if r.random() < .2 else '', '', n, g[1], n, g[2]))
    return n, L
ARGS = ['1', "'c'", '2.5', 'i', 'ci', 'c', 'd', 'a', 'dd', 'A()', 'D()', '&i', '&ci', '&a', 'nullptr', '"xy"', 'arr', 'carr', 'w', 'wc', 'dw', 'W<short>()', 'W(1)', 'fn', '&fc', 's', '3ll', 'true', 'static_cast<int&&>(i)', 'static_cast<A&&>(a)', 'ri', 'pw', '1.5f']
def stmt(r, ks, j):
    n = r.choice(ks); q = r.random()
    m = r.choice([1, 1, 1, 2, 2, 2, 3, 0])
    a = [r.choice(ARGS) for _ in range(m)]
    if m == 2 and r.random() < .3: a[1] = a[0]
    s = ', '.join(a); v = 'v%d' % j
    F = ['%s %s(%s);' % (n, v, s) if m else '%s %s;' % (n, v), '%s %s{%s};' % (n, v, s), '%s %s = {%s};' % (n, v, s), 'auto %s = %s(%s);' % (v, n, s), 'auto %s = %s{%s};' % (v, n, s),
         'const %s %s(%s);' % (n, v, s) if m else 'const %s %s{};' % (n, v), '%s %s({%s});' % (n, v, s), '%s %s{{%s}};' % (n, v, s)]
    if m == 1: F += ['%s %s = %s;' % (n, v, s)] * 2
    if r.random() < .15: F = ['%s %s(%s(%s));' % (n, v, r.choice(ks), s), '%s %s{%s{%s}};' % (n, v, r.choice(ks), s), 'auto* %s_ = new %s(%s); auto& %s = *%s_;' % (v, n, s, v, v)]
    return '{ %s note(Id<decltype(%s)>::v); note(%s.id()); }' % (r.choice(F), v, v)
def text_of(heads, stmts): return PRE + '\n'.join(heads) + '\nint run() {\n    h = 0; int i = 3; const int ci = 4; char c = 5; double d = 6; short s = 7; A a; D dd; int arr[3] = {}; const char carr[2] = {}; W<int> w; const W<char> wc; DW<double> dw; int& ri = i; W<int>* pw = &w;\n' + '\n'.join(stmts) + '\n    return static_cast<int>(h % 100000007);\n}\n'
for case in range(count):
    r = random.Random(seed * 1000003 + case); heads = []; ks = []
    for i in range(3):
        for attempt in range(30):
            n, L = kind(r, i); p = subprocess.run(CLANG, input=text_of(heads + L, []), capture_output=True, text=True)
            if p.returncode == 0: heads += L; ks.append(n); break
    stmts = [stmt(r, ks, j) for j in range(70)]
    for round_ in range(8):
        t = text_of(heads, stmts); p = subprocess.run(CLANG, input=t, capture_output=True, text=True)
        if p.returncode == 0: break
        lines = t.split('\n'); bad = {int(x) - 1 for x in re.findall(r'<stdin>:(\d+):\d+: (?:error|note: in inst)', p.stderr)}
        base = lines.index('int run() {') + 2
        keep = [s for k, s in enumerate(stmts) if base + k not in bad]
        if len(keep) == len(stmts): break
        stmts = keep
    if p.returncode == 0 and len(stmts) > 3: print('%%%% s%d_%d (%d)\n%s' % (seed, case, len(stmts), t), end='')
