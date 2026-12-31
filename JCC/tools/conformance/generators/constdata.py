# constdata.py SEED COUNT: random constant data (classes with bases, bit-fields, unions, pointers into
# other objects, member pointers, virtual functions) as globals, static locals, members of class
# templates, lifetime-extended temporaries and template parameter objects; run() hashes what it reads
# from each.
import random, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

INTS = ['signed char', 'unsigned char', 'char', 'short', 'unsigned short', 'int', 'unsigned', 'long long',
        'unsigned long long', 'wchar_t', 'char16_t', 'char32_t', 'bool', 'long', 'char8_t', 'E', 'F']
PRE = '''typedef unsigned long long u64;
enum class E : short { a = -3, b, c = 100 }; enum F { f0, f1 = 5, f2 = 9 };
constexpr int fn0(int x) { return x + 1; } constexpr int fn1(int x) { return x * 3; } constexpr int fn2(int x) { return x ^ 90; }
using FP = int (*)(int);
int arr0[6] = {4, 8, 15, 16, 23, 42}; constexpr int carr[5] = {11, 22, 33, 44, 55}; int grid[3][4] = {{1, 2}, {3}, {4, 5, 6}};
u64 H = 1469598103934665603ull; void mix(u64 x) { H = (H ^ x) * 1099511628211ull; }
void mixs(const char* s) { if (!s) { mix(77); return; } while (*s) mix((unsigned char)*s++); mix(1); }
'''

class G:
    def __init__(s, r): s.r = r; s.types = []; s.n = 0; s.out = []; s.globals = []
    def name(s, p): s.n += 1; return f'{p}{s.n}'
    # a type is a dict: kind, name
    def make_struct(s, depth=0):
        r = s.r; name = s.name('T')
        kind = r.choice(['struct'] * 6 + ['union'])
        bases = []
        cands = [t for t in s.types if t['kind'] == 'struct']
        if kind == 'struct' and cands and r.random() < .45:
            bases = r.sample(cands, min(len(cands), r.choice([1, 1, 2])))
        empty = None
        if kind == 'struct' and r.random() < .12:
            empty = s.name('Em'); s.out.append(f'struct {empty} {{ constexpr int tag() const {{ return {s.n}; }} }};')
        virt = kind == 'struct' and r.random() < .2
        fields = []
        for i in range(r.randint(1, 5) if not (bases or empty) else r.randint(0, 3)):
            f = s.name('m'); x = r.randrange(14)
            if x == 0 and s.types: fields.append(('class', f, r.choice(s.types)))
            elif x == 1: t = r.choice(INTS); fields.append(('bits', f, t, r.randint(1, {'bool': 1, 'signed char': 8, 'unsigned char': 8, 'char': 8, 'char8_t': 8, 'short': 16, 'unsigned short': 16, 'wchar_t': 16, 'char16_t': 16, 'E': 16, 'F': 4}.get(t, 32))))
            elif x == 2: fields.append(('arr', f, r.choice(INTS), r.randint(1, 5)))
            elif x == 3: fields.append(('iptr', f))
            elif x == 4: fields.append(('str', f))
            elif x == 5: fields.append(('chars', f, r.randint(3, 9)))
            elif x == 6: fields.append(('float', f, r.choice(['float', 'double'])))
            elif x == 7: fields.append(('fp', f))
            elif x == 8 and s.types:
                t = r.choice(s.types)
                if t['kind'] == 'struct' and t['fields']: fields.append(('carr', f, t, r.randint(1, 3)))
                else: fields.append(('class', f, t))
            elif x == 9:
                t = r.choice(s.types) if s.types else None
                ints = [y for y in t['fields'] if y[0] == 'int'] if t and t['kind'] == 'struct' else []
                if ints: fields.append(('mptr', f, t, r.choice(ints)))
                else: fields.append(('int', f, r.choice(INTS)))
            elif x == 10 and s.globals: fields.append(('tptr', f, r.choice(s.globals)[1]))
            elif x == 11 and kind == 'struct' and fields: fields.append(('anon', f, [('int', s.name('a'), r.choice(INTS)) for _ in range(r.randint(2, 3))]))
            else: fields.append(('int', f, r.choice(INTS)))
        if not fields and not bases: fields.append(('int', s.name('m'), 'int'))
        if kind == 'union': virt = False
        t = {'kind': kind, 'name': name, 'bases': bases, 'fields': fields, 'virt': virt, 'empty': empty}
        decl = [f'{kind} {name}']
        bl = ([empty] if empty else []) + [b['name'] for b in bases]
        if bl: decl.append(' : ' + ', '.join(bl))
        body = []
        for f in fields:
            k = f[0]
            if k == 'int': body.append(f'{f[2]} {f[1]};')
            elif k == 'bits': body.append(f'{f[2]} {f[1]} : {f[3]};')
            elif k == 'arr': body.append(f'{f[2]} {f[1]}[{f[3]}];')
            elif k == 'class': body.append(f'{f[2]["name"]} {f[1]};')
            elif k == 'carr': body.append(f'{f[2]["name"]} {f[1]}[{f[3]}];')
            elif k == 'iptr': body.append(f'const int* {f[1]};')
            elif k == 'str': body.append(f'const char* {f[1]};')
            elif k == 'chars': body.append(f'char {f[1]}[{f[2]}];')
            elif k == 'float': body.append(f'{f[2]} {f[1]};')
            elif k == 'fp': body.append(f'FP {f[1]};')
            elif k == 'mptr': body.append(f'{f[3][2]} {f[2]["name"]}::* {f[1]};')
            elif k == 'tptr': body.append(f'const {f[2]["name"]}* {f[1]};')
            elif k == 'anon': body.append('union { ' + ' '.join(f'{a[2]} {a[1]};' for a in f[2]) + ' };')
        if virt: body.append(f'constexpr virtual int vf() const {{ return {s.n}; }}')
        decl.append(' { ' + ' '.join(body) + ' };')
        s.out.append(''.join(decl))
        s.types.append(t)
        return t
    def has_virtual(s, t):
        return t['virt'] or any(s.has_virtual(b) for b in t['bases'])
    def lit(s, t):
        r = s.r
        if t == 'bool': return r.choice(['true', 'false'])
        if t == 'E': return r.choice(['E::a', 'E::b', 'E::c', 'E{}', 'E(7)'])
        if t == 'F': return r.choice(['f0', 'f1', 'f2', 'F(3)'])
        v = r.choice(['0', '1', '-1', '127', '-128', '255', '32767', '65535', '2147483647', '-2147483647-1', '4294967295u', '0x123456789abcdefll', '0xffffffffffffffffull', "'a'", "'\\xff'", str(r.randint(-999, 999)), 'fn1(4)', 'carr[2]', 'sizeof(int)'])
        return f'({t})({v})'
    def init(s, t, designate=False):
        r = s.r
        if t['kind'] == 'union':
            f = r.choice(t['fields'])
            if r.random() < .08: return '{}'
            return f'{{.{f[1]} = {s.finit(f)}}}'
        parts = []
        if t['empty']: parts.append('{}')
        parts += [s.init(b) for b in t['bases']]
        # an aggregate with virtual functions is none: give it no braces
        fs = [s.finit(f) for f in t['fields']]
        if r.random() < .15 and fs: fs = fs[:r.randint(0, len(fs) - 1)]
        return '{' + ', '.join(parts + fs) + '}'
    def finit(s, f):
        r = s.r; k = f[0]
        if k in ('int', 'bits'): return s.lit(f[2])
        if k == 'arr': return '{' + ', '.join(s.lit(f[2]) for _ in range(r.randint(0, f[3]))) + '}'
        if k == 'class': return s.value(f[2])
        if k == 'carr': return '{' + ', '.join(s.value(f[2]) for _ in range(r.randint(0, f[3]))) + '}'
        if k == 'iptr':
            opts = ['nullptr', f'&arr0[{r.randrange(6)}]', f'carr + {r.randrange(5)}', f'&grid[{r.randrange(3)}][{r.randrange(4)}]', 'grid[1]', '&arr0[5] - 2']
            for gname, gt, scalar in s.globals:
                if gt['kind'] != 'struct': continue
                for g in gt['fields']:
                    if g[0] == 'int' and g[2] == 'int': opts += [f'&{gname}.{g[1]}'] * 3
                    if g[0] == 'arr' and g[2] == 'int': opts += [f'{gname}.{g[1]} + {r.randrange(g[3])}'] * 3
                    if g[0] == 'class' and g[2]['kind'] == 'struct':
                        for h in g[2]['fields']:
                            if h[0] == 'int' and h[2] == 'int': opts += [f'&{gname}.{g[1]}.{h[1]}'] * 3
            return r.choice(opts)
        if k == 'str': return r.choice(['nullptr', '""', '"abc"', '"abc" + 1', '"hello, world" + 5', '"\\xff\\x01z"', '&"qrs"[2]'])
        if k == 'chars': return r.choice(['{}', '"ab"', "{'x', 0, 'y'}", "{'q'}", '""'])
        if k == 'float': return r.choice(['0.0', '-0.0', '1.5', '0.1', '1e300' if f[2] == 'double' else '1e30f', '__builtin_inf()', '-__builtin_nan("")', '3', '16777217', '(float)0.1'])
        if k == 'fp': return r.choice(['nullptr', 'fn0', '&fn1', 'fn2', '[](int q) { return q - 7; }'])
        if k == 'mptr': return r.choice(['nullptr', f'&{f[2]["name"]}::{f[3][1]}'])
        if k == 'tptr':
            names = [g for g in s.globals if g[1] is f[2]]
            return r.choice(['nullptr'] + [f'&{g[0]}' for g in names] * 3)
        if k == 'anon':
            a = f[2][0]
            return '{' + s.lit(a[2]) + '}'
    def value(s, t):
        if s.has_virtual(t): return f'{t["name"]}{{}}'
        return s.init(t)
    # statements reading everything of object e
    def read(s, t, e, depth=0, written=None):
        out = []
        for b in t['bases']: out += s.read(b, f'static_cast<const {b["name"]}&>({e})', depth + 1)
        if t['empty']: out.append(f'mix(({e}).tag()); mix(sizeof({e}));')
        if t['virt']: out.append(f'mix(({e}).vf());')
        out.append(f'mix(sizeof({e})); mix(alignof(decltype({e})));')
        if t['kind'] == 'union':
            return out
        for f in t['fields']:
            x = f'({e}).{f[1]}'
            out += s.read_field(f, x, depth)
        return out
    def read_field(s, f, x, depth):
        k = f[0]
        if k in ('int', 'bits'): return [f'mix((u64){x});']
        if k == 'arr' or k == 'chars': return [f'for (auto q : {x}) mix((u64)q);']
        if k == 'class': return s.read(f[2], x, depth + 1) if depth < 3 else []
        if k == 'carr': return [l for i in range(f[3]) for l in s.read(f[2], f'{x}[{i}]', depth + 2)] if depth < 3 else []
        if k == 'iptr': return [f'mix({x} == nullptr); if ({x}) mix((u64)({x} == &arr0[0]));'] + [f'mix({x} == arr0 + {i} ? {i} : {x} == carr + {i % 5} ? {i % 5 + 10} : {x} == &grid[1][{i % 4}] ? {i + 20} : 99);' for i in range(6)]
        if k == 'str': return [f'mixs({x});']
        if k == 'float': return [f'mix(__builtin_bit_cast({"unsigned" if f[2] == "float" else "u64"}, {x}));']
        if k == 'fp': return [f'mix({x} ? (u64){x}(13) : 1000);']
        if k == 'mptr':
            return [f'mix({x} == nullptr); if ({x}) {{ {f[2]["name"]} z{{}}; z.{f[3][1]} = ({f[3][2]})1; mix((u64)(z.*({x}))); }}']
        if k == 'tptr': return [f'mix({x} == nullptr); if ({x}) mix(sizeof(*{x}));']
        if k == 'anon': return [f'mix((u64){x.rsplit(".", 1)[0]}.{f[2][0][1]});']
        return []
    def pointee_reads(s):
        out = []
        for gname, gt, scalar in s.globals:
            if gt['kind'] != 'struct': continue
            for f in gt['fields']:
                if f[0] == 'iptr': out.append(f'if ({gname}.{f[1]}) mix((u64)*{gname}.{f[1]});')
        return out

def deref(g, t, e, depth=0):
    out = []
    if t['kind'] != 'struct': return out
    for f in t['fields']:
        x = f'({e}).{f[1]}'
        if f[0] == 'iptr': out.append(f'{{ const int* p = {x}; if (p ) mix((u64)*p); }}')
        if f[0] == 'class' and depth < 2: out += deref(g, f[2], x, depth + 1)
    return out

def build(seed):
    r = random.Random(seed); g = G(r); items = []; reads = []
    def flush():
        items.extend(g.out); g.out.clear()
    for i in range(r.randint(1, 3)): g.make_struct()
    for i in range(r.randint(4, 8)):
        if r.random() < .4: g.make_struct()
        t = r.choice(g.types[-4:]); n = g.name('g'); how = r.randrange(9); v = g.value(t); T = t['name']; flush()
        if how == 0: items.append(f'constexpr {T} {n} = {v};'); acc = n
        elif how == 1: items.append(f'{T} {n} = {v};'); acc = n
        elif how == 2: items.append(f'constinit {T} {n} = {v};'); acc = n
        elif how == 3: items.append(f'constexpr {T} {n}[3] = {{{v}, {g.value(t)}}};'); acc = f'{n}[{r.randrange(3)}]'
        elif how == 4: items.append(f'const {T}& {n} = {T}{v[len(T):] if v.startswith(T) else v};'); acc = n
        elif how == 5:
            items.append(f'template <class Q> struct W{n} {{ static constexpr Q v = {v}; static inline Q u = v; }};'); items.append(f'const {T}* {n} = &W{n}<{T}>::{r.choice("vu")};'); acc = f'(*{n})'
        elif how == 6:
            items.append(f'constexpr {T} mk{n}(int k) {{ {T} a = {v}; {T} b = a; if (k > 1) a = b; return a; }}'); items.append(f'constexpr {T} {n} = mk{n}(2);'); acc = n
        elif how == 7:
            items.append(f'const {T}& get{n}() {{ static const {T} s = {v}; return s; }}'); acc = f'get{n}()'
        else:
            items.append(f'constexpr {T} src{n} = {v};'); items.append(f'template <{T} V> const {T}* at{n}() {{ return &V; }}'); acc = f'(*at{n}<src{n}>())'
        reads += g.read(t, acc) + deref(g, t, acc)
        if how in (0, 1, 2): g.globals.append((n, t, False))
    return '\n'.join(items) + '\nint run() {\n  ' + '\n  '.join(reads) + '\n  return (int)((H ^ (H >> 32)) & 0x7fffffff);\n}'

def one(seed):
    # drops, one at a time, what clang refuses
    for t in range(60):
        p = build(seed + t * 1000003)
        if subprocess.run(["clang++", "-std=c++20", "-fsyntax-only", "-w", "--target=x86_64-pc-windows-msvc", "-xc++", "-"], input=(PRE + p).encode(), capture_output=True).returncode == 0: return p

if __name__ == '__main__':
    if sys.argv[1] == 'why':
        p = build(int(sys.argv[2])); print(subprocess.run(["clang++", "-std=c++20", "-fsyntax-only", "-w", "--target=x86_64-pc-windows-msvc", "-xc++", "-"], input=PRE + p, text=True, capture_output=True).stderr[:1500]); sys.exit()
    base, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    with ThreadPoolExecutor(4) as ex:
        n = 0
        for i, p in enumerate(ex.map(one, [base * 1000 + i for i in range(count)])):
            if p: print(f'%% s{base * 1000 + i}\n{p}'); n += 1
    print(n, 'cases', file=sys.stderr)
