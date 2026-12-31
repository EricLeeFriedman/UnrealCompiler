# arith.py SEED N: random statements over numbers of every type (locals, globals, volatile ones, references, elements, bit-fields, members
# through pointers to members): compound assignments between types, increments, conditional and comma lvalues, switches and jumps. run()
# hashes every value. Values are kept small, so that no signed operation overflows and every conversion is of a value that fits.
import random, sys
PRE = '''typedef unsigned long long u64; typedef long long i64; typedef unsigned char u8; typedef signed char i8; typedef unsigned short u16; typedef unsigned u32;
static u64 h = 1469598103934665603ull; static void mix(u64 x) { h = (h ^ x) * 1099511628211ull; h ^= h >> 29; }
static void mixd(double d) { mix((u64)(i64)(d * 64)); }
enum E : short { e0 = -3, e1, e2 = 90 }; enum F { f0, f1 = 5, f2 = 77 }; enum class K : u8 { k0, k1 = 200 };
struct B { int s3 : 3; unsigned u5 : 5; bool b1 : 1; i64 l37 : 37; u64 w40 : 40; char c7 : 7; F f7 : 8; short sh; E e; unsigned u31 : 31; signed char i8m; u16 u16m : 16; int i32m : 32; };
struct P { char pad; int i; double d; short a[3]; B b; float f; }; struct Q { long long q; int k; }; struct R : Q, P { int r; };
'''
INT = ['bool', 'char', 'i8', 'u8', 'short', 'u16', 'int', 'u32', 'long', 'unsigned long', 'i64', 'u64', 'wchar_t', 'char16_t', 'char32_t', 'char8_t']
FLT = ['float', 'double', 'long double']
def case(r):
    glob, decl, lv = [], [], []   # lv: (text, kind, type) with kind i(nteger), b(ool), f(loat)
    def init(k): return r.choice(['true', 'false']) if k == 'b' else str(r.randint(0, 90)) if k == 'i' else f'{r.randint(-60, 60)}.{r.choice(["5", "25", "0"])}f'
    for n in range(r.randint(5, 9)):
        t = r.choice(INT + FLT); k = 'b' if t == 'bool' else 'f' if t in FLT else 'i'; v = r.random()
        if v < .2: glob.append(f'static {t} v{n} = {init(k)};')
        elif v < .3: glob.append(f'{r.choice(["thread_local ", "static volatile ", "volatile "])}{t} v{n} = {init(k)};')
        elif v < .4: decl.append(f'volatile {t} v{n} = {init(k)};')
        elif v < .55: decl.append(f'{t} o{n} = {init(k)}; {t}& v{n} = o{n};')
        elif v < .7: decl.append(f'{t} a{n}[3] = {{{init(k)}, {init(k)}}}; {t}* p{n} = a{n} + 1;'); lv += [(f'a{n}[{r.randint(0, 2)}]', k, t), (f'p{n}[{r.choice(["-1", "0", "1"])}]', k, t)]; lv.append((f'(*p{n})', k, t)); continue
        else: decl.append(f'{t} v{n} = {init(k)};')
        lv.append((f'v{n}', k, t))
    st = r.choice(['', 'static ', 'volatile ']); decl.append(f'{st}R r{{}}; {st}R* rp = &r; int {st if "vol" in st else ""}P::*pi = &P::i; {st if "vol" in st else ""}double R::*pd = &R::d; int {st if "vol" in st else ""}R::*pr = &R::k;')
    if 'vol' in st: decl[-1] = 'volatile R r{}; volatile R* rp = &r; int P::*pi = &P::i; double R::*pd = &R::d; int R::*pr = &R::k;'
    o = lambda: r.choice(['r.', 'rp->', '(*rp).'])
    for m, k in r.sample([('b.s3', 'i'), ('b.u5', 'i'), ('b.b1', 'b'), ('b.l37', 'i'), ('b.w40', 'i'), ('b.c7', 'i'), ('b.sh', 'i'), ('b.u31', 'i'), ('b.i8m', 'i'), ('b.u16m', 'i'), ('b.i32m', 'i'), ('i', 'i'), ('d', 'f'), ('f', 'f'), ('a[1]', 'i'), ('q', 'i'), ('k', 'i'), ('r', 'i')], 9): lv.append((o() + m, k, ''))
    lv += [(f'(r.*pi)', 'i', 'int'), (f'(rp->*pd)', 'f', 'double'), ('(rp->*pr)', 'i', 'int')]
    used = set()
    def pick(kinds='ibf'): return r.choice([x for x in lv if x[1] in kinds])
    def iv(d):   # an integer expression of small value
        c = r.random()
        if d <= 0 or c < .25: x = pick('ib'); return x[0] if x[1] == 'b' else f'({x[0]} % {r.choice([7, 50, 100])})'
        if c < .33: return r.choice(['1', '-3', '7u', "'a'", 'e1', 'f1', '5ll', '9ull', 'true', "L'b'", "u8'c'", '(int)K::k1', 'r.b.e', 'r.b.f7'])
        if c < .5: return f'(({iv(d-1)} {r.choice("+-")} {iv(d-1)}) % 1000)'
        if c < .57: return f'(({iv(d-1)} % 100) * ({iv(d-1)} % 100) % 1000)'
        if c < .64: return f'({iv(d-1)} {r.choice("/%")} (({iv(d-1)} & 15) + 1))'
        if c < .7: return f'({iv(d-1)} {r.choice("&|^")} {iv(d-1)}) % 500'.join('()')
        if c < .76: return f'({iv(d-1)} {r.choice(["<", ">", "<=", ">=", "==", "!="])} {ev(d-1)})'
        if c < .8: return f'({iv(d-1)} {r.choice(["&&", "||"])} {ev(d-1)})'
        if c < .86: return f'(({ev(d-1)}) ? {iv(d-1)} : {iv(d-1)})'
        if c < .9: return f'((u32)({iv(d-1)}) {r.choice(["<<", ">>"])} ({iv(d-1)} & {r.choice([7, 15, 31])}) & 1023)'
        if c < .93: return f'((({iv(d-1)}) >> ({iv(d-1)} & 7)) % 100)'
        if c < .96: return f'({r.choice(["short", "i8", "char", "u8", "int", "i64", "u16", "bool", "E"])})({iv(d-1)})'
        return f'({r.choice(["!", "~", "-", "+"])}({iv(d-1)}) % 300)'
    def fv(d):
        c = r.random()
        if d <= 0 or c < .3: return pick('f')[0]
        if c < .4: return r.choice(['1.5', '-2.25f', '.125', '3.0L'])
        if c < .65: return f'({fv(d-1)} {r.choice("+-")} {ev(d-1)})'
        if c < .75: return f'({fv(d-1)} * .5)'
        if c < .82: return f'({fv(d-1)} / (({iv(d-1)} & 3) + 1.0))'
        if c < .9: return f'(({ev(d-1)}) ? {fv(d-1)} : {iv(d-1)})'
        if c < .95: return f'({r.choice(FLT)})({ev(d-1)})'
        return f'-({fv(d-1)})'
    def ev(d): return iv(d) if r.random() < .65 else fv(d)
    def val(k, d): return iv(d) if k == 'i' else fv(d) if k == 'f' and r.random() < .7 else ev(d)
    def keep(x): return f'if (!({x[0]} < 1000 && {x[0]} > -1000)) {x[0]} = {r.randint(1, 60)};' if x[1] == 'f' else '' if x[1] == 'b' else f'{x[0]} = {x[0]} % 100;'
    def stmt(d):
        c = r.random(); x = pick(); a, k, t = x
        if c < .3:
            op = r.choice(['+', '-', '*', '/', '%', '&', '|', '^', '<<', '>>'] if k == 'i' else ['&', '|', '^'] if k == 'b' else ['+', '-', '*', '/'])
            if op in '+-': e = ev(2)
            elif op in ('<<', '>>'): e = f'({iv(1)} & 7)'; pre = f'{a} = {a} & 63; ' ; return f'{pre}{a} {op}= {e}; mix((u64)(i64){a}); {keep(x)}'
            elif op in '/%': e = f'(({iv(1)} & 7) + {"1.5" if op == "/" and r.random() < .3 else "1"})'
            elif op == '*': e = f'({iv(1)} % 9)' if r.random() < .7 else '1.5'
            else: e = iv(2)
            return f'{a} {op}= {e}; {"mixd" if k == "f" else "mix"}({a if k == "f" else "(u64)(i64)" + a}); {keep(x)}'
        if c < .45: return f'{a} = {val(k, 2)}; {keep(x)}'
        if c < .55 and k != 'b':
            y = pick('i'); e = r.choice(['++{}', '--{}', '{}++', '{}--']).format(a); 
            if y[0].split('[')[0].strip('*(').lstrip('apv') == a.split('[')[0].strip('*(').lstrip('apv') or 'r' in y[0] and 'r' in a: return f'mixd({e}); {keep(x)}'
            return f'{y[0]} = {e if k == "i" else "(int)(" + e + ")"}; {keep(x)} {keep(y)}'
        if c < .62 and t: 
            z = [y for y in lv if y[2] == t and 'volatile' not in ' '.join(glob + decl)]
            if len(z) > 1: p, q = r.sample(z, 2); return f'({ev(1)} ? {p[0]} : {q[0]}) = {val(k, 1)}; {keep(p)} {keep(q)}'
        if c < .7: return f'mix((u64)(i64)({iv(3)}));'
        if c < .76: return f'mixd({fv(3)});'
        if c < .82 and d: return f'if ({ev(2)}) {{ {stmt(d-1)} }} else {{ {stmt(d-1)} }}'
        if c < .88 and d:
            v = f'n{r.randint(0, 10**6)}'; return f'for (int {v} = 0; {v} < {r.randint(1, 4)}; ++{v}) {{ {stmt(d-1)} if ({ev(1)}) {r.choice(["break", "continue"])}; {stmt(d-1)} }}'
        if c < .96 and d:
            labels = r.sample(range(-3, 9), 5); out = [f'case {l}{" ... " + str(l) if r.random() < .1 else ""}: {stmt(d-1)}{" break;" if r.random() < .6 else ""}' for l in labels]
            if r.random() < .7: out.insert(r.randint(0, 5), f'default: {stmt(d-1)}' + (' break;' if r.random() < .5 else ''))
            return f'switch (({r.choice(["int", "i64", "char", "short", "i8"])})({iv(2)} % 9)) {{ ' + ' '.join(out) + ' }'
        return f'mix((u64)(i64)({a} = {val(k, 1)})); {keep(x)}'
    body = ' '.join(stmt(2) + '\n ' for _ in range(r.randint(8, 16)))
    ends = ' '.join(('mixd(%s);' if k == 'f' else 'mix((u64)(i64)%s);') % a for a, k, t in lv)
    return PRE + '\n'.join(glob) + '\nstatic int work() { ' + '\n '.join(decl) + '\n ' + body + '\n ' + ends + ' return 0; }\nint run() { work(); work(); return (int)(h >> 11); }\n'
seed = int(sys.argv[1])
for i in range(int(sys.argv[2])):
    print(f'%% {seed}_{i}'); print(case(random.Random(seed * 100003 + i)))
