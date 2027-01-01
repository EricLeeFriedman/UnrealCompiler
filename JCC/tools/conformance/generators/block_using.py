# block_using.py SEED N: using-directives and using-declarations in blocks, lambdas, local classes and templates, and which
# declaration each name then means
import random, sys

seed = int(sys.argv[1])
N = int(sys.argv[2])


def gen(R):
    o = ['extern "C" int printf(const char*, ...);']
    spaces = ['A', 'B', 'C']
    have = {}
    for i, n in enumerate(spaces):
        have[n] = R.sample(['f', 'g', 'v', 'S', 'E'], R.randrange(3, 6))
        o.append(f'namespace {n} {{')
        for x in have[n]:
            k = (i + 1) * 10
            if x == 'f':
                o.append(f'    int f({R.choice(["int", "double", "long", "char"])}) {{ return {k + 1}; }}')
            if x == 'g':
                o.append(f'    template <class T> int g(T) {{ return {k + 2}; }}')
            if x == 'v':
                o.append(f'    constexpr int v = {k + 3};')
            if x == 'S':
                o.append(f'    struct S {{ int id = {k + 4}; friend int h(S) {{ return {k + 5}; }} }};')
            if x == 'E':
                o.append(f'    enum E {{ e0, e1 = {k + 6} }};')
        o.append('}')
    if R.random() < 0.6:
        o.append(f'namespace B {{ namespace D {{ using namespace A; constexpr int w = 7; }} }}')
    if R.random() < 0.5:
        o.append('int f(float) { return 1; }\nconstexpr int v = 2;\nstruct S { int id = 3; };')

    def uses(depth):
        lines = []
        which = R.choice(spaces)
        x = R.choice(have[which])
        kind = R.choice(['directive', 'declaration', 'declaration', 'qualified', 'alias'])
        call = {'f': R.choice(["f(1)", "f(1.0)", "f('a')", "f(2L)"]), 'g': 'g(1)', 'v': 'v', 'S': 'S{}.id', 'E': 'static_cast<int>(e1)'}[x]
        if kind == 'directive':
            lines.append(f'using namespace {which};')
        elif kind == 'declaration':
            lines.append(f'using {which}::{x};' if x != 'E' else f'using {which}::e1;')
        elif kind == 'alias':
            lines.append(f'namespace Q{depth} = {which};')
            call = f'Q{depth}::{call}' if x != 'E' else f'static_cast<int>(Q{depth}::e1)'
        else:
            call = f'{which}::{call}' if x != 'E' else f'static_cast<int>({which}::e1)'
        lines.append(f'sum = sum * 31 + {call};')
        if x == 'S' and R.random() < 0.5:
            lines.append(f'sum += h({which}::S{{}});')
        return lines

    def block(depth):
        lines = []
        for _ in range(R.randrange(1, 4)):
            r = R.random()
            if r < 0.45 or depth >= 3:
                lines += ['{'] + ['    ' + l for l in uses(depth)] + ['}']
            elif r < 0.6:
                lines += ['{'] + ['    ' + l for l in block(depth + 1)] + ['}']
            elif r < 0.75:
                lines += ['{', '    [&] {'] + ['        ' + l for l in uses(depth) + block(depth + 1)] + ['    }();', '}']
            elif r < 0.85:
                lines += ['{', '    [&](auto q) {'] + ['        ' + l for l in uses(depth) + block(depth + 1)] + ['        sum += q;', f'    }}({depth});', '}']
            elif r < 0.95:
                lines += ['{', f'    struct L{depth} {{ int go() {{ int sum = 1;'] + ['        ' + l for l in uses(depth)] + ['        return sum; } };', f'    sum += L{depth}{{}}.go();', '}']
            else:
                lines += ['{'] + ['    ' + l for l in uses(depth)] + ['    {'] + ['        ' + l for l in block(depth + 1)] + ['    }', '}']
        return lines

    template = R.random() < 0.5
    o.append(('template <class T>\n' if template else '') + 'int work() {\n    int sum = 0;')
    for _ in range(3):
        o += ['    ' + l for l in block(0)]
        o.append('    printf("%d ", sum);')
    o.append('    return sum;\n}')
    o.append('int run() { return work<int>(); }' if template else 'int run() { return work(); }')
    return o


for case in range(N):
    print(f'%% using{seed}_{case}')
    print('\n'.join(gen(random.Random(seed * 1000 + case))))
