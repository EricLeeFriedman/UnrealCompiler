# packed.py SEED COUNT: members of classes under "#pragma pack": read, written, added to, stepped, addressed, copied, bound by reference and in
# structured bindings, in arrays and in classes within classes, passed and returned by value. Each lies at an offset that its type does not
# ask for, and what we tell the optimizer of its alignment must be true.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef long long ll; typedef unsigned long long ull;
struct V2 { int x, y; int sum() const { return x * 3 + y; } };
'''

SCALARS = ['char', 'short', 'int', 'll', 'float', 'double', 'unsigned', 'ull', 'bool', 'int*']


def value(r, t):
    if t == 'bool': return r.choice(['true', 'false'])
    if t == 'int*': return '&global'
    if t in ('float', 'double'): return f'{r.randint(1, 60)}.5'
    return str(r.randint(1, 100))


def program(seed):
    r = random.Random(seed)
    out, body = [PRE, 'int global = 11; ull mix_h = 7; inline void mix(ull v) { mix_h = (mix_h ^ v) * 1099511628211ull; }\n'], []
    classes = []
    for c in range(r.randint(2, 4)):
        pack = r.choice([1, 1, 2, 4, 8])
        fields = []
        for i in range(r.randint(3, 7)):
            k = r.random()
            if k < .1 and c: fields.append((f'P{r.randrange(c)}', f'm{i}', 'class'))
            elif k < .18: fields.append(('V2', f'm{i}', 'pair'))
            elif k < .3: fields.append((r.choice(SCALARS[:8]), f'm{i}', 'array'))
            elif k < .38: fields.append((r.choice(['int', 'll', 'short', 'unsigned']), f'm{i}', 'bits'))
            else: fields.append((r.choice(SCALARS), f'm{i}', 'plain'))
        decl = []
        for t, n, kind in fields:
            if kind == 'array': decl.append(f'{t} {n}[3];')
            elif kind == 'bits': decl.append(f'{t} {n} : {r.randint(3, 15)};')
            else: decl.append(f'{t} {n};')
        lead = 'char lead; ' if r.random() < .7 else ''
        virt = ' virtual int vf() const { return 5; }' if r.random() < .15 else ''
        out.append(f'#pragma pack(push, {pack})\nstruct P{c} {{ {lead}{" ".join(decl)}{virt} }};\n#pragma pack(pop)\n')
        classes.append(fields)

    # What is done to one object "o" of class c, by any way of naming it.
    def acts(c, o, depth):
        lines = []
        for t, n, kind in classes[c]:
            at = f'{o}.{n}'
            if kind == 'class':
                if depth < 2: lines += acts(int(t[1:]), at, depth + 1)
                lines.append(f'{{ {t} copy = {at}; {at} = copy; }}')
            elif kind == 'pair':
                lines += [f'{at}.x = {r.randint(1, 50)}; {at}.y += {at}.x; mix({at}.sum()); {{ V2 v = {at}; mix(v.sum()); }} {{ auto& [x, y] = {at}; x += y; mix(x); }}',
                          f'{{ const V2& v = {at}; mix(v.x + v.y); int* q = &{at}.y; ++*q; mix(*q); }}']
            elif kind == 'array':
                i = r.randrange(3)
                lines += [f'for (int i = 0; i < 3; ++i) {at}[i] = ({t})(i * 7 + {r.randint(1, 9)});', f'{at}[{i}] += 2; mix((ull){at}[{i}]); for (auto v : {at}) mix((ull)v);',
                          f'{{ {t}* q = {at}; q[1] = q[2]; mix((ull)q[1]); {t}(&whole)[3] = {at}; mix((ull)whole[0]); }}']
            elif kind == 'bits':
                lines += [f'{at} = {r.randint(1, 3)}; {at} += 1; {at}++; mix((ull){at}); {at} <<= 1; mix((ull){at});']
            elif t == 'int*':
                lines += [f'{at} = &global; ++*{at}; mix(*{at}); mix({at} == &global);']
            elif t == 'bool':
                lines += [f'{at} = {value(r, t)}; {at} = !{at}; mix({at});']
            else:
                op = r.choice(['+=', '-=', '*='])
                lines += [f'{at} = {value(r, t)}; {at} {op} 3; ++{at}; {at}--; mix((ull){at});']
                lines.append(r.choice([f'{{ {t}& ref = {at}; ref += 2; mix((ull)ref); }}', f'{{ {t}* q = &{at}; *q += 5; mix((ull)*q); q[0] = q[0]; }}',
                                       f'mix((ull)({at} ? {at} : ({t})1));', f'{{ auto f = [&] {{ {at} += 1; return {at}; }}; mix((ull)f()); }}']))
        return lines

    for c in range(len(classes)):
        n = r.randint(2, 4)
        whole = [f'mix(sizeof(P{c}));']
        whole += [f'P{c} one[{n}] = {{}};', f'for (int k = 0; k < {n}; ++k) {{ P{c}& o = one[k];']
        whole += acts(c, 'o', 0) + ['}']
        whole += [f'P{c}* p = &one[{n - 1}];'] + acts(c, '(*p)', 0)[:8]
        whole += [f'P{c} copy = *p; *p = one[0]; one[1] = copy;'] + acts(c, 'copy', 0)[:6]
        out.append(f'void act{c}() {{\n  ' + '\n  '.join(whole) + '\n}\n')
        body.append(f'act{c}(); printf("%llu ", mix_h);')
    return f'%% s{seed}\n' + ''.join(out) + 'int run() { ' + ' '.join(body) + ' return (int)(mix_h >> 9); }\n'


first, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(first, first + count): print(program(s), end='')
