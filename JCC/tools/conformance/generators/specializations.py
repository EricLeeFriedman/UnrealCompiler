# specializations.py SEED N: which specialization is taken. Class and variable templates with several partial specializations that overlap
# (pointers, references, cv, arrays, function types, member pointers, template template parameters, values, packs, requires-clauses), with
# explicit ones, also of member templates and from another namespace; declared, used and then defined. By value: which one was taken for
# each argument, or -1 where none is the most specialized.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
struct C { int m; };
struct D : C { };
template <class...> struct L { };
template <class A, class B = int> struct P { };
template <int N, class T = int> struct V { };
template <class T> concept Small = sizeof(T) <= 4;
template <class T> concept Big = sizeof(T) > 4;
template <class T> concept Ptr = __is_pointer(T);
template <class T> concept SmallPtr = Ptr<T> && sizeof(T) > 0;
template <class T> concept Integral = __is_integral(T);
'''

# (pattern, the template parameters it names)
PATTERNS = [
    ('T*', 'class T'), ('const T*', 'class T'), ('T* const', 'class T'), ('T**', 'class T'), ('volatile T*', 'class T'), ('const volatile T*', 'class T'),
    ('T&', 'class T'), ('const T&', 'class T'), ('T&&', 'class T'), ('const T', 'class T'), ('volatile T', 'class T'), ('const volatile T', 'class T'),
    ('T[]', 'class T'), ('T[3]', 'class T'), ('const T[]', 'class T'), ('T[N]', 'class T, int N'), ('T[N][M]', 'class T, int N, int M'), ('const T[N]', 'class T, int N'),
    ('int[N]', 'int N'), ('T*[N]', 'class T, int N'), ('T(&)[N]', 'class T, int N'), ('T(*)[N]', 'class T, int N'),
    ('R()', 'class R'), ('R(A)', 'class R, class A'), ('R(A...)', 'class R, class... A'), ('R(int, A...)', 'class R, class... A'), ('R(A...) noexcept', 'class R, class... A'),
    ('R(A...) const', 'class R, class... A'), ('R(A...) &', 'class R, class... A'), ('R(A...) &&', 'class R, class... A'), ('R(A...) const noexcept', 'class R, class... A'),
    ('R(A, ...)', 'class R, class A'), ('R(*)(A...)', 'class R, class... A'), ('R(*)(A...) noexcept', 'class R, class... A'), ('R(&)(A)', 'class R, class A'),
    ('void(A*)', 'class A'), ('T(T)', 'class T'), ('T(*)(T, T)', 'class T'),
    ('T C::*', 'class T'), ('T K::*', 'class T, class K'), ('R (K::*)()', 'class R, class K'), ('R (K::*)(A...) const', 'class R, class K, class... A'), ('R (K::*)(A...)', 'class R, class K, class... A'),
    ('R (K::*)(A...) noexcept', 'class R, class K, class... A'), ('int K::*', 'class K'),
    ('TT<A>', 'template <class...> class TT, class A'), ('TT<A, B>', 'template <class...> class TT, class A, class B'), ('TT<As...>', 'template <class...> class TT, class... As'),
    ('TT<int, As...>', 'template <class...> class TT, class... As'), ('L<As...>', 'class... As'), ('L<A, As...>', 'class A, class... As'), ('L<A, A>', 'class A'), ('L<A, B>', 'class A, class B'),
    ('L<A*, As...>', 'class A, class... As'), ('L<As*...>', 'class... As'), ('L<L<A>, As...>', 'class A, class... As'), ('L<const As...>', 'class... As'), ('L<>', ''),
    ('P<A>', 'class A'), ('P<A, A>', 'class A'), ('P<A, B>', 'class A, class B'), ('P<A*, B>', 'class A, class B'), ('P<A, B*>', 'class A, class B'), ('P<P<A, B>, C_>', 'class A, class B, class C_'),
    ('V<N>', 'int N'), ('V<N, T>', 'int N, class T'), ('V<3, T>', 'class T'), ('V<N, T*>', 'int N, class T'),
    ('TT2<N, T>', 'template <int, class> class TT2, int N, class T'), ('int', ''), ('T', 'Small T'), ('T', 'Big T'), ('T', 'Ptr T'), ('T', 'SmallPtr T'), ('T', 'Integral T'),
    ('T*', 'Small T'), ('T*', 'Integral T'), ('T*', 'Big T'),
]

ARGUMENTS = [
    'int', 'char', 'long long', 'double', 'const int', 'volatile int', 'const volatile int', 'int*', 'const int*', 'int* const', 'int**', 'const int**', 'const int* const*', 'volatile int*',
    'const volatile int*', 'char*', 'double*', 'void*', 'int&', 'const int&', 'int&&', 'int*&', 'int[]', 'int[3]', 'int[4]', 'const int[3]', 'const int[]', 'int[3][4]', 'int*[3]', 'int(&)[3]',
    'int(*)[3]', 'int()', 'int(int)', 'void(int*)', 'int(int, char)', 'int(int) noexcept', 'int(char) const', 'int(int) &', 'int(int) &&', 'int() const noexcept', 'int(int, ...)',
    'int(*)(int)', 'int(*)(int) noexcept', 'int(&)(int)', 'int(*)(int, int)', 'char(*)(char, char)', 'int C::*', 'char C::*', 'int D::*', 'int (C::*)()', 'int (C::*)(int) const',
    'void (C::*)(char)', 'int (C::*)() noexcept', 'C', 'D', 'L<>', 'L<int>', 'L<int, int>', 'L<int, char>', 'L<int*, char>', 'L<int*, char*>', 'L<L<int>, char>', 'L<const int, const char>',
    'P<int>', 'P<int, int>', 'P<char, long long>', 'P<int*, int>', 'P<int, int*>', 'P<P<int>, int>', 'V<3>', 'V<4>', 'V<3, char>', 'V<5, int*>',
]


def template(r, i):
    chosen = r.sample(PATTERNS, r.randint(3, 7))
    seen, specs = set(), []
    for pattern, params in chosen:
        if (pattern, params) not in seen:
            seen.add((pattern, params))
            specs.append((pattern, params))
    explicit = r.sample(ARGUMENTS, r.choice([0, 0, 1, 2]))
    kind = r.choice(['class', 'class', 'class', 'var', 'member', 'member_var', 'outer', 'two'])
    out, k = [], 1
    late = r.random() < 0.2
    after = []
    if kind == 'var':
        out.append(f'template <class X> constexpr int S{i} = 0;')
        for p, ps in specs:
            out.append(f'template <{ps}> constexpr int S{i}<{p}> = {k};')
            k += 1
        for a in explicit:
            out.append(f'template <> constexpr int S{i}<{a}> = {k};')
            k += 1
        get = f'(requires {{ S{i}<X>; }} ? 0 : -1)'
        body = f'if constexpr (requires {{ S{i}<X>; }}) return S{i}<X>; else return -1;'
    elif kind == 'two':
        # two parameters: one specialization may say the same type of both
        out.append(f'template <class X, class Y = int> struct S{i} {{ static const int v = 0; }};')
        for p, ps in specs:
            second = r.choice(['int', 'Y2', 'Y2*', p if 'Y2' not in p else 'int'])
            more = ', '.join(x for x in (ps, 'class Y2' if second.startswith('Y2') else '') if x)
            if not more:
                second, more = 'Y2', 'class Y2'
            if second == p and '...' in p and p.endswith('...'):
                second = 'int'
            out.append(f'template <{more}> struct S{i}<{p}, {second}> {{ static const int v = {k}; }};')
            k += 1
        other = r.choice(['int', 'int', 'X', 'X*', 'char'])
        body = f'if constexpr (requires {{ S{i}<X, {other}>::v; }}) return S{i}<X, {other}>::v; else return -1;'
    else:
        head = f'struct S{i}'
        member = kind in ('member', 'member_var')
        if member:
            specs = [(p, ps) for p, ps in specs if ps]  # (one of no parameter is an explicit one, which has its own place)
        if kind == 'member_var':
            out.append(f'struct M{i} {{ template <class X> static constexpr int S = 0;')
            for p, ps in specs:
                out.append(f'    template <{ps}> static constexpr int S<{p}> = {k};')
                k += 1
            out.append('};')
            body = f'if constexpr (requires {{ M{i}::template S<X>; }}) return M{i}::S<X>; else return -1;'
        elif member:
            inside = r.random() < 0.5
            templated = r.random() < 0.5
            owner = f'M{i}<int>' if templated else f'M{i}'
            out.append(f'{"template <class Q> " if templated else ""}struct M{i} {{ template <class X> struct S {{ static const int v = 0; }};')
            rest = []
            for p, ps in specs:
                if inside:
                    out.append(f'    template <{ps}> struct S<{p}> {{ static const int v = {k}; }};')
                else:
                    rest.append(f'{"template <class Q> " if templated else ""}template <{ps}> struct M{i}{"<Q>" if templated else ""}::S<{p}> {{ static const int v = {k}; }};')
                k += 1
            out.append('};')
            out += rest
            for a in explicit:
                out.append(f'template <> {"template <> " if templated else ""}struct {owner}::S<{a}> {{ static const int v = {k}; }};')
                k += 1
            body = f'if constexpr (requires {{ {owner}::template S<X>::v; }}) return {owner}::template S<X>::v; else return -1;'
        else:
            space = kind == 'outer'
            name = f'N{i}::S{i}' if space else f'S{i}'
            if space:
                out.append(f'namespace N{i} {{')
            out.append(f'template <class X> {head} {{ static const int v = 0; static int w() {{ return 100; }} }};')
            if space:
                out.append('}')
            for n, (p, ps) in enumerate(specs):
                if late and n == len(specs) - 1:
                    after.append(f'template <{ps}> struct {name}<{p}>;')
                    after.append(f'template <{ps}> struct {name}<{p}> {{ static const int v = {k}; static int w() {{ return {100 + k}; }} }};')
                    out.append(after[0])
                    after = after[1:]
                else:
                    out.append(f'template <{ps}> struct {name}<{p}> {{ static const int v = {k}; static int w() {{ return {100 + k}; }} }};')
                k += 1
            for a in explicit:
                out.append(f'template <> struct {name}<{a}> {{ static const int v = {k}; static int w() {{ return {100 + k}; }} }};')
                k += 1
            body = f'if constexpr (requires {{ {name}<X>::v; }}) return {name}<X>::v * 1000 + {name}<X>::w(); else return -1;'
    out += after
    out.append(f'template <class X> int g{i}() {{ {body} }}')
    return '\n'.join(out), specs


def program(seed):
    r = random.Random(seed)
    text, body = [], []
    for i in range(r.randint(3, 6)):
        decl, specs = template(r, i)
        text.append(decl)
        asked = r.sample(ARGUMENTS, r.randint(16, 30))
        body.append(f'    printf("{i} {"%d " * len(asked)}\\n", {", ".join(f"g{i}<{a}>()" for a in asked)});')
    return PRE + '\n'.join(text) + '\nint run() {\n' + '\n'.join(body) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% s{seed}_{i}\n{program(seed * 100000 + i)}')
