# array_pointers.py SEED COUNT: arrays of arrays, and pointers and references into them: to rows, planes, elements and whole arrays, moved, subtracted,
# compared, indexed from either side and below zero, cast to the element's type, given to functions, templates and lambdas that take "T (&)[N][M]",
# "T (*)[M]" or "T*", kept in classes, of numbers, classes and pointers; in a constant where one may be, and as the program runs.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
using U8 = unsigned char; using I64 = long long;
struct V { int a; short b; constexpr V(int n = 0) : a(n), b(short(n * 3)) {} constexpr operator int() const { return a + b; } };
struct Big { char c; double d; constexpr Big(int n = 0) : c(char(n)), d(n * .5) {} constexpr operator int() const { return c * 2 + int(d); } };
template <class T, int N> constexpr int count(T (&)[N]) { return N; } template <class T, int N, int M> constexpr int cells(const T (&a)[N][M]) { int s = N * 100 + M; for (auto& row : a) for (auto& x : row) s = s * 7 % 10007 + int(x); return s; }
template <class T, int M> constexpr int row2(T (*p)[M], int i) { return M * 1000 + int(p[i][M - 1]); } template <class T> constexpr int flat(const T* p, int n) { int s = 1; for (int i = 0; i < n; ++i) s = (s * 5 + int(*p++)) % 10007; return s; }
template <class T> constexpr int kind(T) { return sizeof(T); } template <class T> constexpr int kind(T*) { return 1000 + sizeof(T); } template <class T, int N> constexpr int kind(T (*)[N]) { return 2000 + N * 10 + sizeof(T); } template <class T> constexpr int deep(T&) { return __is_array(T) ? 1 + sizeof(T) : 0; }
'''


class Gen:
    def __init__(self, seed): self.r = random.Random(seed)

    def body(self, constant):
        r = self.r
        out, self.k = [], 0
        t = r.choice(['int', 'int', 'short', 'U8', 'V', 'V', 'Big', 'I64', 'double'])
        dims = [r.randint(2, 4) for _ in range(r.choice([2, 2, 3, 3]))]
        name = 'a'
        total = 1
        for d in dims: total *= d
        ext = ''.join(f'[{d}]' for d in dims)
        out.append(f'{t} a{ext} = {{}};')
        idx = ['i', 'j', 'k'][:len(dims)]
        loops = ' '.join(f'for (int {i} = 0; {i} < {d}; ++{i})' for i, d in zip(idx, dims))
        out.append(f'{loops} a{"".join(f"[{i}]" for i in idx)} = {t}({" + ".join(f"{i} * {r.randint(1, 9)}" for i in idx)} + {r.randint(1, 20)});')
        ptrs = []  # (name, number of dims below, type's text, range it may move in: index and length)

        def below(n): return ''.join(f'[{d}]' for d in dims[n:])
        for v in range(r.randint(2, 4)):
            level = r.randint(1, len(dims))  # the pointer's target has the dims from `level` on
            at = [r.randrange(d) for d in dims[:level - 1]]
            pos = r.randrange(dims[level - 1])
            row = 'a' + ''.join(f'[{x}]' for x in at)
            c = r.choice(['', '', 'const '])
            forms = [f'{row} + {pos}', f'&{row}[{pos}]', f'{pos} + {row}', f'&{pos}[{row}]', f'&*({row} + {pos})']
            if level == len(dims): decl = r.choice([f'{c}{t}* p{v}', f'{c}auto* p{v}' if 1 else ''])
            else: decl = r.choice([f'{c}{t} (*p{v}){below(level)}', f'auto p{v}'])
            out.append(f'{decl} = {r.choice(forms)};')
            ptrs.append([f'p{v}', level, pos, c or 'auto p' in decl and ''])
        q = []
        for s in range(r.randint(8, 14)):
            p = r.choice(ptrs)
            n, level, pos = p[0], p[1], p[2]
            size = dims[level - 1]
            x = r.random()
            if x < .3:
                to = r.randrange(size)
                step = to - pos
                how = [f'{n} += {step};', f'{n} = {n} + {step};', f'{n} = &{n}[{step}];', f'{n} -= {-step};']
                if step == 1: how += [f'++{n};', f'{n}++;'] * 2
                if step == -1: how += [f'--{n};', f'{n}--;'] * 2
                out.append(r.choice(how))
                p[2] = to
                continue
            rest = [r.randrange(d) for d in dims[level:]]
            off = r.randrange(size) - pos
            e = f'{n}[{off}]' if r.random() < .5 else f'(*({n} + {off}))' if r.random() < .6 else f'{off}[{n}]' if off >= 0 else f'({off})[{n}]'
            for d in rest: e = f'{e}[{d}]' if r.random() < .7 else f'*({e} + {d})' if False else f'(*({e} + {d}))' if r.random() < .6 else f'{d}[{e}]'
            uses = [f'int({e})', f'int({e})', f'int({n} - {"a" + "".join("[0]" for _ in range(level - 1))} )' if False else f'int({n}[{off}]{"".join("[0]" for _ in dims[level:])})',
                    f'int(sizeof *{n})', f'int(sizeof({n}[0]{"[0]" * (len(dims) - level)}))', f'kind({n})', f'deep({n}[0])', f'int(&{n}[{off}] - {n})', f'({n} + {off} {r.choice(["<", ">", "==", "!=", "<=", ">="])} {n})']
            if level < len(dims): uses += [f'count({n}[{off}])', f'int((*({n} + {off}))[{rest[0]}]{"".join("[0]" for _ in dims[level + 1:])})', f'int(sizeof(*{n}) / sizeof(**{n}))', f'kind(*{n})', f'kind(&{n}[0][1])']
            if level == len(dims) - 1: uses += [f'row2({n}, {off})', f'flat({n}[{off}], {dims[-1]})', f'flat(*({n} + {off}) + 1, {dims[-1] - 1})']
            if len(dims) == 2: uses += ['cells(a)', 'row2(a, 1)']
            else: uses += [f'cells(a[{r.randrange(dims[0])}])', f'row2(a[{r.randrange(dims[0])}], 1)', f'row2(&a[1][0], 0)']
            if not constant: uses += [f'flat(reinterpret_cast<const {t}*>(a), {total})', f'flat(&a{"[0]" * len(dims)}, {total})', f'int(reinterpret_cast<const char*>({n} + {off}) - reinterpret_cast<const char*>(a))']
            out.append(f's = (s * 31 + unsigned({r.choice(uses)})) % 1000003;')
            if r.random() < .22 and not p[3]: out.append(f'const_cast<{t}&>({e}) = {t}({r.randint(1, 60)});')
            if r.random() < .12:
                out.append(f'{{ auto& whole = {n}[{off}]; s += sizeof(whole) + __is_array(decltype({n}[0])) + __is_array(__remove_reference_t(decltype(whole))); auto g = [&whole, copy = a]() {{ return int(sizeof whole) + int(copy[1]{"[1]" * (len(dims) - 1)}) ; }}; s += g(); }}')
            if r.random() < .1:
                out.append(f'for (auto& row{s} : {n}[{off}]) s = s * 3 % 100003 + deep(row{s});' if level < len(dims) else f'for (auto& x{s} : a) s = s * 3 % 100003 + deep(x{s});')
        return out


def program(seed):
    g = Gen(seed)
    fns, calls = [], []
    for k in range(6):
        constant = k % 2 == 0
        body = '\n    '.join(g.body(constant))
        fns.append(f'{"constexpr " if constant else ""}unsigned go{k}() {{\n    unsigned s = 1;\n    {body}\n    return s;\n}}')
        calls.append(f'printf("{k} %u\\n", go{k}());')
        if constant: calls.append(f'{{ constexpr unsigned c = go{k}(); printf("c{k} %u\\n", c); }}')
    return f'%% s{seed}\n{PRE}' + '\n'.join(fns) + '\nint run() {\n    ' + '\n    '.join(calls) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
