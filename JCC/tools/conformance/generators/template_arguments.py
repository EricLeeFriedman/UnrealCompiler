# template_arguments.py SEED N: function templates given as arguments. Overload sets of templates and functions (by value, pointer, reference to
# const, packs, defaults, constraints, noexcept, a result deduced, static and other members) given to parameters of function pointer, function
# reference and member pointer types, to deduced parameters, to a class that takes them as std::function does, to casts and to pointers
# initialized and assigned. "&g", "g", "&g<int>" and "g<int>". By value: which function was called, or -1 where the use is not valid.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> struct id { using type = T; };
template <class T> concept Small = sizeof(T) <= 4;
template <class T> concept Ptr = __is_pointer(T);
struct S { int v; };
template <class R, class... A> int call(R (*p)(A...)) { return (int)p(A{}...); }
template <class R, class... A> int call(R (*p)(A...) noexcept) { return 500 + (int)p(A{}...); }
template <class Z, class P> struct D { using type = P; };
template <class T> struct Fn;
template <class R, class... A> struct Fn<R(A...)> { R (*p)(A...); Fn(R (*q)(A...)) : p(q) { } int operator()() const { return (int)p(A{}...); } };
'''

TYPES = ['int', 'char', 'long long', 'int*', 'char*', 'const int*', 'const int&', 'S', 'double']
PARAMS = ['T', 'T*', 'const T*', 'const T&', 'T, T', 'T, int', 'int, T', 'T, U', 'T, U*', 'T...', 'int, T...', '']
RESULTS = ['int', 'int', 'int', 'long', 'auto']


def function(r, name, k, member=''):
    kind = r.choice(['template', 'template', 'template', 'template', 'plain'])
    ret = r.choice(RESULTS)
    ne = ' noexcept' if r.random() < 0.15 else ''
    if kind == 'plain':
        params = ', '.join(r.sample([t for t in TYPES], r.randint(1, 2)))
        return f'{member}{ret} {name}({params}){ne} {{ return {k}; }}'
    shape = r.choice(PARAMS)
    head, params = [], []
    if 'T...' in shape:
        head.append('class... T')
    elif 'T' in shape or not shape:
        head.append(r.choice(['class T', 'class T', 'class T', 'Small T', 'Ptr T', 'class T = int']))
    if 'U' in shape:
        head.append(r.choice(['class U', 'class U', 'class U = T', 'class U = int']))
    elif r.random() < 0.15 and 'T...' not in shape:
        head.append(r.choice(['class U = int', 'int N = 3', 'class... U']))
    if r.random() < 0.08 and 'T...' not in shape:
        head.insert(0, 'class R')
        ret = 'R'
    req = ' requires (sizeof(T) > 1)' if shape and 'T...' not in shape and r.random() < 0.1 else ''
    return f'{member}template <{", ".join(head)}> {ret} {name}({shape}){ne}{req} {{ return {k}; }}'


def target(r):
    n = r.choice([0, 1, 1, 1, 2, 2, 3])
    args = [r.choice(TYPES) for _ in range(n)]
    return r.choice(['int', 'int', 'int', 'long']), ', '.join(args), r.choice(['', '', '', '', ' noexcept'])


def use(r, i, names, members, templated):
    name = r.choice(names)
    explicit = r.choice(['', '', '', '<int>', '<char>', '<int*>', '<int, int>', '<int, char>', '<>'])
    if name not in templated:
        explicit = ''
    amp = r.choice(['', '', '&'])
    g = f'{amp}{name}{explicit}'
    dep = f'{amp}{name}{explicit}'
    ret, args, ne = target(r)
    P = f'{ret} (*)({args}){ne}'
    kind = r.choice(['param', 'param', 'param', 'ref', 'init', 'cast', 'assign', 'deduced', 'deduced2', 'fn', 'member', 'second', 'brace'])
    if kind == 'member':
        s = r.choice(members)
        explicit = r.choice(['', '', '', '<int>', '<char>', '<int*>', '<int, int>', '<>'])
        g = f'&M::{s}{explicit if s in templated else ""}'
        cv = r.choice(['', '', ' const'])
        decl = f'template <class Z> int m{i}(Z, {ret} (M::*p)({args}){cv}) {{ M m{{}}; return (int)[&]<class... A>({ret} (M::*q)(A...){cv}) {{ return (m.*q)(A{{}}...); }}(p); }}'
        expr = f'm{i}(Z{{}}, {g})'
    elif kind == 'param':
        decl = f'template <class Z> int m{i}(Z, {ret} (*p)({args}){ne}) {{ return call(p); }}'
        expr = f'm{i}(Z{{}}, {dep})'
    elif kind == 'ref':
        if amp:
            g = dep = f'{name}{explicit}'
        decl = f'template <class Z> int m{i}(Z, {ret} (&p)({args}){ne}) {{ return call(&p); }}'
        expr = f'm{i}(Z{{}}, {dep})'
    elif kind == 'init':
        decl = ''
        expr = 'call(p)'
        return decl, expr, f'typename D<Z, {P}>::type p = {dep};', (P, dep)
    elif kind == 'cast':
        decl = ''
        expr = f'call(static_cast<typename D<Z, {P}>::type>({dep}))'
    elif kind == 'assign':
        return '', 'call(p)', f'typename D<Z, {P}>::type p = nullptr; p = {dep};', (P, dep)
    elif kind == 'deduced':
        decl = f'template <class Z, class A> int m{i}(Z, int (*p)(A)) {{ return call(p) + sizeof(A) * 1000; }}'
        expr = f'm{i}(Z{{}}, {dep})'
    elif kind == 'deduced2':
        shape = r.choice(['R (*p)(A, A)', 'R (*p)(A*)', 'R (*p)(const A&)', 'R (*p)(A, int)', 'R (*p)()', 'R (&p)(A)', 'R (*p)(A) noexcept'])
        head = 'class R, class A' if 'A' in shape.replace('A)', 'A)') else 'class R'
        decl = f'template <class Z, {head}> int m{i}(Z, {shape}) {{ return call(&{"p" if "&p" in shape else "*p"}) + sizeof(R) * 1000; }}'
        if '&p' in shape and amp:
            dep = f'{name}{explicit}'
        expr = f'm{i}(Z{{}}, {dep})'
    elif kind == 'fn':
        decl = f'template <class Z> int m{i}(Z, Fn<{ret}({args})> f) {{ return f(); }}'
        expr = f'm{i}(Z{{}}, {dep})'
    elif kind == 'second':
        # another argument says what the template's parameter is
        arg = r.choice(['int', 'char', 'int*', 'S'])
        shape = r.choice(['int (*p)(A)', 'int (*p)(A, A)', 'int (*p)(A*)', 'long (*p)(A)'])
        order = r.random() < 0.5
        params = f'{shape}, A a' if order else f'A a, {shape}'
        decl = f'template <class Z, class A> int m{i}(Z, {params}) {{ return call(p); }}'
        expr = f'm{i}(Z{{}}, {dep}, typename id<{arg}>::type{{}})' if order else f'm{i}(Z{{}}, typename id<{arg}>::type{{}}, {dep})'
    else:
        decl = f'template <class Z> struct m{i} {{ typename id<{P}>::type p; }};'
        return decl, 'call(x.p)', f'm{i}<Z> x{{{dep}}};', (P, dep)
    return decl, expr, None, None


def program(seed):
    r = random.Random(seed)
    text, names, k = [], [], 1
    for n in range(r.randint(2, 4)):
        name = f'g{n}'
        names.append(name)
        for _ in range(r.choice([1, 2, 2, 3])):
            text.append(function(r, name, k))
            k += 1
    members = ['h0', 'h1']
    inside = []
    for name in members:
        for _ in range(r.choice([1, 2, 2])):
            inside.append('    ' + function(r, name, k))
            k += 1
    text.append('struct M {\n' + '\n'.join(inside) + '\n};')
    body = []
    for i in range(r.randint(10, 24)):
        decl, expr, statement, guard = use(r, i, names, members, {n for n in names + members if any(f' {n}(' in t and 'template <' in t for t in '\n'.join(text).split('\n'))})
        if decl:
            text.append(decl)
        if statement is None:
            text.append(f'template <class Z> int u{i}() {{ if constexpr (requires {{ {expr}; }}) return {expr}; else return -1; }}')
        else:
            # (valid where a cast of the same to the same type is)
            to, given = guard
            text.append(f'template <class Z> int u{i}() {{ if constexpr (requires {{ static_cast<typename D<Z, {to}>::type>({given}); }}) {{ {statement} return {expr}; }} else return -1; }}')
        body.append(f'    printf("{i} %d\\n", u{i}<int>());')
    return PRE + '\n'.join(text) + '\nint run() {\n' + '\n'.join(body) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% t{seed}_{i}\n{program(seed * 100000 + i)}')
