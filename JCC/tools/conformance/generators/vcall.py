# vcall.py SEED COUNT: random signatures with __vectorcall and plain conventions (homogeneous float, double and vector
# aggregates, small and odd-sized structs, scalars, members, function pointers, results) as two-file cases.
import random, sys

PRE = '''typedef unsigned long long u64;
typedef float V4 __attribute__((__vector_size__(16)));
typedef long long V8 __attribute__((__vector_size__(32)));
extern "C" int printf(const char*, ...);
inline u64 mix(u64 h, u64 v) { return h * 1000003u + v; }
'''
SC = ['char', 'short', 'int', 'long long', 'float', 'double', 'bool', 'V4', 'V8']


def val(t, n):
    if t == 'V4':
        return f'V4{{{n % 50}.0f, {n % 7}.0f, 3, {n % 11}.0f}}'
    if t == 'V8':
        return f'V8{{{n}, {n + 1}, 3, {n * 7}}}'
    if t == 'bool':
        return 'true' if n % 2 else 'false'
    return f'({t}){n % 120}'


def hashv(t, x):
    if t in ('V4', 'V8'):
        return ' '.join(f'h = mix(h, (u64){x}[{j}]);' for j in range(4))
    return f'h = mix(h, (u64){x});'


def prog(seed):
    r = random.Random(seed)
    types, L = {}, []
    for i in range(6):
        n = f'S{i}'
        k = r.random()
        if k < .45:
            base = r.choice(['float', 'double', 'V4', 'V8'])
            mems = [(base, f'm{j}', 0) for j in range(r.randint(1, 5))]
            if r.random() < .25:
                mems = [(base, 'a', r.randint(1, 4))]
        elif k < .6 and i:
            inner = r.choice(list(types))
            mems = [(inner, f'm{j}', 0) for j in range(r.randint(1, 3))]
        else:
            mems = [(r.choice(SC[:7]), f'm{j}', 0) for j in range(r.randint(0, 5))]
        types[n] = mems
        base = ''
        L.append(f'struct {n}{base} {{ ' + ' '.join(f'{t} {m}{f"[{a}]" if a else ""};' for t, m, a in mems) + ' };')

    def leaves(t, x):
        if t not in types:
            yield t, x
            return
        for mt, m, a in types[t]:
            for y in ([f'{x}.{m}[{j}]' for j in range(a)] if a else [f'{x}.{m}']):
                yield from leaves(mt, y)
    for t in types:
        L.append(f'inline void fill({t}& x, int s) {{ (void)x; (void)s; ' + ' '.join(f'{y} = {val(lt, "s+%d" % j) if lt in ("x",) else val(lt, j * 7 + 3)};' for j, (lt, y) in enumerate(leaves(t, "x"))) + ' }')
        L.append(f'inline u64 sum(const {t}& x) {{ (void)x; u64 h = 5; ' + ' '.join(hashv(lt, y) for lt, y in leaves(t, "x")) + ' return h; }')
    A, B, decls = [], [], []
    everything = SC + list(types) * 3
    for f in range(8):
        ps = [r.choice(everything) for _ in range(r.randint(1, 9))]
        ret = r.choice(everything + ['u64'])
        cc = r.choice(['__vectorcall ', '__vectorcall ', ''])
        member = r.random() < .25
        sig = ', '.join(f'{t} p{j}' for j, t in enumerate(ps))
        head = f'{ret} {cc}f{f}({sig})'
        body = 'u64 h = 9; ' + ('h = mix(h, k); ' if member else '')
        for j, t in enumerate(ps):
            body += (f'h = mix(h, sum(p{j})); ' if t in types else hashv(t, f'p{j}') + ' ')
        body += f'printf("f{f} %llu\\n", h); '
        if ret == 'u64':
            body += 'return h;'
        elif ret in types:
            body += f'{ret} r; fill(r, (int)h); return r;'
        else:
            body += f'return {val(ret, f + 13)};'
        args = []
        setup = ''
        for j, t in enumerate(ps):
            if t in types:
                setup += f'{t} a{j}; fill(a{j}, {j}); '
                args.append(f'a{j}')
            else:
                args.append(val(t, j * 5 + f + 1))
        args = ', '.join(args)

        def show(call):
            if ret == 'u64':
                return f'printf("r{f} %llu\\n", {call}); '
            if ret in types:
                return f'{{ {ret} r = {call}; printf("r{f} %llu\\n", sum(r)); }} '
            return f'{{ {ret} r = {call}; u64 h = 1; {hashv(ret, "r")} printf("r{f} %llu\\n", h); }} '
        if member:
            decls.append(f'struct C{f} {{ int k = {f + 3}; {head}; }};')
            A.append(f'{ret} {cc}C{f}::f{f}({sig}) {{ {body} }}')
            B.append(f'  {{ {setup}C{f} c; {show(f"c.f{f}({args})")}auto m = &C{f}::f{f}; {show(f"(c.*m)({args})")}}}')
        else:
            decls.append(head + ';')
            A.append(f'{head} {{ {body} }}')
            B.append(f'  {{ {setup}{show(f"f{f}({args})")}auto p = &f{f}; {show(f"p({args})")}}}')
    com = PRE + '\n'.join(L + decls) + '\n'
    return f'%% s{seed}\n{com}%%A\n' + '\n'.join(A) + '\n%%B\nint main() {\n' + '\n'.join(B) + '\n  return 0;\n}\n'


seed, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(seed, seed + count):
    print(prog(s), end='')
