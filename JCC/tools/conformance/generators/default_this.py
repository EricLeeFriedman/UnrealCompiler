# default_this.py SEED N: default member initializers and default arguments that name "this", lambdas, calls and members
# declared later, with constructors that leave out some, aggregates, templates and local classes
import random, sys

seed = int(sys.argv[1])
N = int(sys.argv[2])


def init(R, before, k):
    b = R.choice(before) if before else str(k)
    return R.choice([f'{k}', f'{b} + {k}', f'this->{b} * 3 + {k}' if before else f'{k}', f'later({k})', f'later({b})',
                     f'[this] {{ return {b} + later({k}); }}()', f'[] {{ return {k}; }}()', f'[&] {{ return {b} * 2; }}()',
                     f'static_cast<int>(sizeof(this->m_last)) + {k}', f'(this->m_last = {k}, {k + 1})', f'take(this) + {k}',
                     f'stat + {k}', f'[self = this, n = {b}] {{ return self->later(n); }}()', f'[*this] {{ return later({k}); }}()' if False else f'{b}',
                     f'({b} > 3 ? {b} - 1 : later({b}))', f'Pair{{{b}, later({k})}}.sum()'])


def gen(R):
    o = ['extern "C" int printf(const char*, ...);', 'static int count = 0;', 'static int next() { return ++count; }',
         'struct Pair { int a, b; int sum() const { return a * 5 + b; } };', 'template <class T> int take(T* p) { return static_cast<int>(sizeof(*p)) / 4; }']
    template = R.random() < 0.4
    o.append(('template <class T> ' if template else '') + 'struct X {')
    names = []
    o.append('    int m_last = 9;')
    for i in range(R.randrange(3, 8)):
        n = f'm{i}'
        t = R.choice(['int', 'int', 'long', 'short', 'auto_'])
        if t == 'auto_':
            o.append(f'    int {n} = next() * 100 + {init(R, names, i + 1)};')
        else:
            v = init(R, names, i + 1)
            o.append(f'    {t} {n} = {v};' if t != 'int' or R.random() < 0.7 else f'    {t} {n}{{{v}}};')
        names.append(n)
    o.append('    static inline int stat = 4;')
    o.append('    int later(int v) const { return v * 2 + m_last; }')
    params = R.choice([True, False])
    ctors = R.choice(['none', 'default', 'some'])
    if ctors == 'default':
        o.append('    X() {}')
    elif ctors == 'some':
        a = R.choice(names)
        o.append(f'    X() = default;')
        o.append(f'    explicit X(int v) : {a}(static_cast<decltype({a})>(v)) {{}}')
        b = R.choice(names)
        o.append(f'    X(int v, int w) : {b}(static_cast<decltype({b})>(v * w)) {{ m_last += w; }}')
    o.append('    int args(int a, int b = next(), int c = [] { static int s = 10; return ++s; }(), int d = stat + later_s(2)) const { return a + b * 3 + c * 5 + d * 7; }')
    o.append('    static int later_s(int v) { return v + stat; }')
    o.append('    int total() const {')
    o.append('        int s = m_last;')
    for n in names:
        o.append(f'        s = s * 13 + static_cast<int>({n});')
    o.append('        return s;\n    }\n};')
    o.append('int run() {')
    o.append('    int sum = 0;')
    x = 'X<int>' if template else 'X'
    makes = [f'{x} a;', f'{x} b{{}};', f'{x}* c = new {x}; ']
    uses = ['a', 'b', '(*c)']
    if ctors == 'some':
        makes += [f'{x} d(5);', f'{x} e(2, 3);']
        uses += ['d', 'e']
    if ctors == 'none':
        makes.append(f'{x} f{{3}};')
        uses.append('f')
    for m, u in zip(makes, uses):
        o.append('    ' + m)
        o.append(f'    sum = sum * 7 + {u}.total(); printf("%d ", sum);')
        o.append(f'    sum += {u}.args(1); sum += {u}.args(2, 3); printf("%d ", sum);')
    o.append(f'    {x} arr[3] = {{}};')
    o.append('    for (auto& y : arr) sum = sum * 3 + y.total();')
    o.append('    delete c;')
    o.append('    printf("%d %d ", sum, count);')
    o.append('    return sum;\n}')
    return o


for case in range(N):
    print(f'%% this{seed}_{case}')
    print('\n'.join(gen(random.Random(seed * 1000 + case))))
