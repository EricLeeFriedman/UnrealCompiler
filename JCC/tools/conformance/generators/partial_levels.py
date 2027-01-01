# partial_levels.py SEED N: member templates of class templates (classes, variables, functions), specialized partly at both
# levels, for one instance of the outer class or for all, with members defined outside
import random, sys

seed = int(sys.argv[1])
N = int(sys.argv[2])
TYPES = ['int', 'char', 'long', 'short', 'int*', 'char*', 'int const', 'int&']
# (a pattern of U and V, with "T" the outer class's parameter)
PATTERNS = ['U, U', 'U*, V', 'U, V*', 'U, T', 'T, V', 'U*, U', 'U const, V', 'U&, V', 'U*, V*', 'U, int', 'char, V', 'U*, T', 'T*, V']


def gen(R):
    o = ['extern "C" int printf(const char*, ...);']
    pats = R.sample(PATTERNS, R.randrange(2, 5))
    names = lambda p: ', '.join('class ' + n for n in ('U', 'V') if n in p.replace('const', '').replace('char', ''))
    outer = R.choice(['T', 'T*', None])
    o.append('template <class T> struct Outer {')
    o.append('    template <class U, class V> struct Inner { static int id() { return 1; } int get() const; };')
    o.append('    template <class U, class V> static constexpr int var = 1;')
    o.append('    template <class U, class V> int call(U const&, V const&) const { return Inner<U, V>::id() * 100 + var<U, V>; }')
    outside = []
    for k, p in enumerate(pats, 2):
        head = names(p)
        if R.random() < 0.5:
            o.append(f'    template <{head}> struct Inner<{p}> {{ static int id() {{ return {k}; }} int get() const {{ return {k + 10}; }} }};')
        else:
            o.append(f'    template <{head}> struct Inner<{p}> {{ static int id(); int get() const; }};')
            outside.append(f'template <class T> template <{head}> int Outer<T>::Inner<{p}>::id() {{ return {k}; }}')
            outside.append(f'template <class T> template <{head}> int Outer<T>::Inner<{p}>::get() const {{ return {k + 10} + static_cast<int>(sizeof(T)); }}')
        if R.random() < 0.6:
            o.append(f'    template <{head}> static constexpr int var<{p}> = {k};')
    o.append('};')
    o.append('template <class T> template <class U, class V> int Outer<T>::Inner<U, V>::get() const { return 11; }')
    o += outside
    if R.random() < 0.6:
        t = R.choice(['int', 'char', 'long'])
        p = R.choice([p for p in PATTERNS if 'T' not in p])
        o.append(f'template <> template <{names(p)}> struct Outer<{t}>::Inner<{p}> {{ static int id() {{ return 40; }} int get() const {{ return 41; }} }};')
    if outer == 'T*':
        o.append('template <class T> struct Outer<T*> { template <class U, class V> struct Inner { static int id() { return 50; } int get() const { return 51; } };')
        o.append('    template <class U, class V> static constexpr int var = 52;')
        o.append('    template <class U, class V> int call(U const&, V const&) const { return Inner<U, V>::id() * 100 + var<U, V>; } };')
    o.append('static int one(int v) { return v; }')
    o.append('int run() {')
    o.append('    int sum = 0;')
    for i in range(14):
        t = R.choice(['int', 'char', 'long'] + (['int*'] if outer == 'T*' else []))
        u, v = R.choice(TYPES), R.choice(TYPES)
        if R.random() < 0.4:
            v = u
        if R.random() < 0.3:
            v = t
        what = R.choice([f'Outer<{t}>::Inner<{u}, {v}>::id()', f'Outer<{t}>::template var<{u}, {v}>',
                         f'Outer<{t}>::Inner<{u}, {v}>{{}}.get()'])
        o.append(f'    sum = sum * 7 + one({what}); printf("%d ", sum);')
    o.append('    int i = 1; char c = 2; int* p = &i; const int ci = 3;')
    for _ in range(4):
        t = R.choice(['int', 'char', 'long'])
        a, b = R.choice(['i', 'c', 'p', 'ci', '&c']), R.choice(['i', 'c', 'p', 'ci', '&c'])
        o.append(f'    sum = sum * 3 + Outer<{t}>{{}}.call({a}, {b}); printf("%d ", sum);')
    o.append('    return sum;')
    o.append('}')
    return o


for case in range(N):
    print(f'%% partial{seed}_{case}')
    print('\n'.join(gen(random.Random(seed * 1000 + case))))
