# layout.py SEED COUNT [NTYPES]: random classes (bases, virtual bases, bit-fields, alignas, #pragma pack, unions,
# vectors, member pointers) passed between two halves by value, by reference, as results and through "...", as
# two-file cases: the callee half "%%A", the caller half "%%B". The halves print every size, offset and value.
import random, sys

PRE = '''typedef unsigned long long u64;
typedef float V4 __attribute__((__vector_size__(16)));
typedef __builtin_va_list va_list;
extern "C" int printf(const char*, ...);
inline u64 mix(u64 h, u64 v) { return h * 1000003u + v; }
'''
SCALARS = ['char', 'signed char', 'short', 'int', 'unsigned', 'long', 'long long', 'float', 'double', 'bool', 'wchar_t', 'char16_t', 'void*', 'E1', 'E8']
BITS = {'char': 8, 'unsigned char': 8, 'short': 16, 'int': 32, 'unsigned': 32, 'long': 32, 'long long': 64, 'bool': 1, 'E1': 8, 'unsigned short': 16}


class T:
    pass


def gen_type(r, i, prev, mp):
    t = T()
    t.n = f'T{i}'
    mem, fill, total, offs = [], [], [], []
    bases, anc = [], {}
    if prev and r.random() < .55:
        for b in r.sample(prev, min(len(prev), r.randint(1, 3))):
            if b.final:
                continue
            v = r.random() < .2
            a = dict(b.anc)
            a[b.n] = v
            if any(k in anc and not (anc[k] and a[k]) for k in a):
                continue
            anc.update({k: anc.get(k, True) and a[k] for k in a})
            bases.append((b, v))
    t.al = max([8] + [b.al for b, v in bases])
    t.pod = not bases
    for b, v in bases:
        fill.append(f'fill(({b.n}&)t, s + {len(fill) + 3});')
        total.append(f'h = mix(h, sum((const {b.n}&)t));')
        offs.append(f'h = mix(h, (char*)({b.n}*)&t - (char*)&t);')
    nm = r.choice([0, 0, 1, 2, 2, 3, 4, 5]) if bases else r.choice([0, 1, 1, 2, 2, 3, 4, 5])
    for k in range(nm):
        m = f'm{i}_{k}'
        c = r.random()
        al = f'alignas({r.choice([32, 64])}) ' if r.random() < .03 else ''
        if c < .33:
            ty = r.choice(SCALARS)
            arr = r.choice([0, 0, 0, 1, 3])
            mem.append(f'{al}{ty} {m}{f"[{arr}]" if arr else ""};')
            for x in ([f'{m}[{j}]' for j in range(arr)] if arr else [m]):
                fill.append(f't.{x} = ({ty})(s * {r.randint(3, 99)} + {len(fill)});')
                total.append(f'h = mix(h, (u64)t.{x});')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
        elif c < .55:
            ty = r.choice(list(BITS))
            w = r.randint(1, BITS[ty])
            if ty == 'bool':
                w = 1
            if r.random() < .12:
                mem.append(f'{ty} : 0;')
            if r.random() < .1:
                mem.append(f'{ty} : {w};')
            mem.append(f'{ty} {m} : {w};')
            fill.append(f't.{m} = ({ty})(s * {r.randint(3, 99999)} + {len(fill)});')
            total.append(f'h = mix(h, (u64)t.{m});')
        elif c < .68 and prev:
            u = r.choice(prev)
            t.al = max(t.al, u.al)
            t.pod = t.pod and u.pod
            if al and u.al > 32:
                al = 'alignas(64) '
            nua = '[[msvc::no_unique_address]] ' if r.random() < .2 else ''
            arr = r.choice([0, 0, 0, 2])
            mem.append(f'{nua}{al}{u.n} {m}{f"[{arr}]" if arr else ""};')
            for x in ([f'{m}[{j}]' for j in range(arr)] if arr else [m]):
                fill.append(f'fill(t.{x}, s + {len(fill)});')
                total.append(f'h = mix(h, sum(t.{x}));')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
        elif c < .74:
            a, b = r.choice(['int', 'float', 'short', 'char']), r.choice(['long long', 'double', 'int'])
            if r.random() < .5:
                mem.append(f'union {{ {a} {m}; {b} {m}b; }};')
                fill.append(f't.{m} = 0; t.{m}b = ({b})(s * 7 + 1);')
                total.append(f'h = mix(h, (u64)t.{m}b);')
                offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
            else:
                mem.append(f'union U{k} {{ {a} a; {b} b; char c[{r.randint(1, 20)}]; }} {m};')
                fill.append(f'for (auto& c : t.{m}.c) c = 0; t.{m}.a = ({a})(s + 5);')
                total.append(f'for (auto c : t.{m}.c) h = mix(h, (unsigned char)c);')
                offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t + sizeof(t.{m}) * 1000);')
        elif c < .79:
            t.al = max(t.al, 16)
            mem.append(f'V4 {m};')
            fill.append(f't.{m} = V4{{(float)s, 2, 3, (float)(s % 13)}};')
            total.append(f'for (int j = 0; j < 4; ++j) h = mix(h, (u64)t.{m}[j]);')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
        elif c < .82:
            mem.append(f'{al}int {"SU::*" if r.random() < .5 else "(SU::*"} {m}{"" if False else ""};' if False else (f'{al}int SU::* {m};' if r.random() < .5 else f'{al}int (SU::* {m})(int);'))
            fill.append(f't.{m} = nullptr;')
            total.append(f'h = mix(h, t.{m} == nullptr);')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t + sizeof(t.{m}) * 1000);')
        elif c < .92 and mp:
            cls = r.choice(mp)
            if r.random() < .5:
                mem.append(f'{al}int {cls}::* {m};')
                fill.append(f't.{m} = (s & 1) ? &{cls}::x : nullptr;')
                total.append(f'h = mix(h, t.{m} ? gmp_{cls}.*t.{m} : 7);')
            else:
                mem.append(f'{al}int ({cls}::* {m})(int);')
                fill.append(f't.{m} = (s & 1) ? &{cls}::{r.choice(["f", "g"])} : nullptr;')
                total.append(f'h = mix(h, t.{m} ? (gmp_{cls}.*t.{m})(3) : 7);')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t + sizeof(t.{m}) * 1000);')
        else:
            mem.append(f'long long {m};')
            fill.append(f't.{m} = s * 1234567891011ll;')
            total.append(f'h = mix(h, (u64)t.{m});')
    special = [f'{t.n}() {{}}'] if False else []
    c = r.random()
    t.copyable = True
    if c < .1:
        special = [f'{t.n}() = default;', f'{t.n}(const {t.n}&) = default;', f'~{t.n}() {{}}']
    elif c < .15:
        special = [f'{t.n}() = default;', f'{t.n}({t.n}&&) = default;', f'{t.n}(const {t.n}&) = default;', f'{t.n}& operator=(const {t.n}&) = default;']
    elif c < .18:
        special = [f'{t.n}() = default;', f'{t.n}(const {t.n}&) = default;', f'{t.n}& operator=(const {t.n}&) {{ return *this; }}']
    virt = r.random() < .15
    if virt:
        special.append(f'virtual int v{i}() {{ return {i + 100}; }}')
        total.append(f'h = mix(h, const_cast<{t.n}&>(t).v{i}());')
    if r.random() < .06:
        special.append(f'{t.n}(int) {{}}')
        if not any(x.startswith(f'{t.n}()') for x in special):
            special.append(f'{t.n}() = default;')
    head = 'union' if False else 'struct'
    if any('alignas(64)' in x for x in mem):
        t.al = max(t.al, 64)
    if any('alignas(32)' in x for x in mem):
        t.al = max(t.al, 32)
    al = ''
    if r.random() < .08:
        t.al = max(t.al, r.choice([8, 16, 32, 64]))
        al = f'alignas({t.al}) '
    t.pod = t.pod and not special and not virt
    pack = r.choice([1, 2, 4, 8, 16]) if r.random() < .18 and t.al < 16 else 0
    bl = ', '.join(('virtual ' if v else '') + b.n for b, v in bases)
    t.final = False
    body = f'{head} {al}{t.n}{" : " + bl if bl else ""} {{ {" ".join(mem)} {" ".join(special)} }};'
    if pack:
        body = f'#pragma pack(push, {pack})\n{body}\n#pragma pack(pop)'
    t.anc = anc
    offs.insert(0, f'h = mix(h, sizeof({t.n})); h = mix(h, alignof({t.n}));')
    t.code = (f'{body}\n'
              f'inline void fill({t.n}& t, unsigned s) {{ (void)t; (void)s; {" ".join(fill)} }}\n'
              f'inline u64 sum(const {t.n}& t) {{ (void)t; u64 h = {i + 1}; {" ".join(total)} return h; }}\n'
              f'inline u64 offs({t.n}& t) {{ (void)t; u64 h = 1; {" ".join(offs)} return h; }}\n')
    return t


def prog(seed, ntypes):
    r = random.Random(seed)
    common = [PRE, 'enum E1 : unsigned char { e1 };', 'enum E8 : long long { e8 };']
    common += ['struct S1 { int x = 1; int y = 2; int f(int a) { return a + x; } int g(int a) { return a * 2; } };',
               'struct S2a { int p = 3; }; struct S2b { int x = 4; int f(int a) { return a + x + 10; } int g(int a) { return a * 3; } };',
               'struct SM : S2a, S2b { int y = 5; };',
               'struct SV : virtual S2b { int x = 6; int f(int a) { return a + 100; } int g(int a) { return a + 200; } };',
               'struct SU;']
    su = True
    mp = ['S1', 'SM', 'SV']
    common += [f'inline {c} gmp_{c};' for c in mp]
    types = []
    for i in range(ntypes):
        t = gen_type(r, i, types, mp)
        types.append(t)
        common.append(t.code)
    # (SU stays undefined: one defined after a pointer to its members is used is a known difference.)
    pick = r.sample(types, min(5, len(types)))
    decls, A, B = [], [], []
    for k, t in enumerate(pick):
        n = t.n
        sig = [f'{n} val{k}(int a, {n} x, double d, {n} y, int b)', f'u64 ref{k}(const {n}& x, {n}* p)',
               f'u64 many{k}({n} a, int b, {n} c, float d, {n} e, {n} f, char g, {n} h)', f'{n} make{k}(unsigned s)',
               f'u64 va{k}(int count, ...)', f'u64 lay{k}()', f'void out{k}({n}& r, unsigned s)']
        decls += [s + ';' for s in sig]
        vb = r.choice(['', 'virtual '])
        qv = r.choice(['', 'virtual '])
        decls.append(f'struct H{k} {{ int q = {k + 2}; {n} get(int a, {n} x) const; static {n} sget({n} x, int a); virtual {n} vget({n} x, double d); {n} operator+(const {n}& o) const; }};')
        decls.append(f'u64 call{k}(H{k}& h, {n} x);')
        decls.append(f'struct P{k} {{ int pa = 1; virtual {n} p({n} x) {{ return x; }} }}; struct Q{k} {{ int qa = 2; virtual u64 qf(int a) {{ return a; }} }};')
        decls.append(f'struct R{k} : {vb}P{k}, {qv}Q{k} {{ int ra = {k + 3}; {n} p({n} x) override; u64 qf(int a) override; }};')
        decls.append(f'u64 thru{k}(P{k}* p, Q{k}* q, {n} x);')
        decls.append(f'typedef {n} (H{k}::*G{k})(int, {n}) const; G{k} pick{k}(); u64 use{k}(G{k} g, const H{k}& h, {n} x);')
        A.append(f'{n} H{k}::get(int a, {n} x) const {{ printf("get{k} %d %d %llu\\n", q, a, sum(x)); fill(x, a + q); return x; }}')
        A.append(f'{n} H{k}::sget({n} x, int a) {{ fill(x, a + 40); return x; }}')
        A.append(f'{n} H{k}::vget({n} x, double d) {{ fill(x, q + (int)d); return x; }}')
        A.append(f'{n} H{k}::operator+(const {n}& o) const {{ {n} t = o; fill(t, q + 60); return t; }}')
        A.append(f'u64 call{k}(H{k}& h, {n} x) {{ {n} r = h.vget(x, 8.0); return mix(sum(r), sum(x)); }}')
        A.append(f'{n} R{k}::p({n} x) {{ fill(x, pa + qa * 3 + ra * 7); return x; }}')
        A.append(f'u64 R{k}::qf(int a) {{ return pa * 100 + qa * 10 + ra + a * 1000; }}')
        A.append(f'u64 thru{k}(P{k}* p, Q{k}* q, {n} x) {{ {n} r = p->p(x); return mix(sum(r), q->qf(4)); }}')
        A.append(f'G{k} pick{k}() {{ return &H{k}::get; }}')
        A.append(f'u64 use{k}(G{k} g, const H{k}& h, {n} x) {{ {n} r = (h.*g)(12, x); return sum(r); }}')
        A.append(f'{sig[0]} {{ printf("A val{k} %d %llu %llu %d %d\\n", a, sum(x), sum(y), (int)d, b); fill(x, a + b); return x; }}')
        A.append(f'{sig[1]} {{ fill(*p, 9); return mix(sum(x), sum(*p)); }}')
        A.append(f'{sig[2]} {{ return mix(mix(mix(mix(mix(sum(a), sum(c)), sum(e)), sum(f)), sum(h)), b + (int)d + g); }}')
        A.append(f'{sig[3]} {{ {n} t; fill(t, s); return t; }}')
        if not t.pod:
            decls.remove(sig[4] + ';')
            sig[4] = None
        else:
            A.append(f'{sig[4]} {{ va_list ap; __builtin_va_start(ap, count); u64 h = 0; for (int i = 0; i < count; ++i) {{ {n} t = __builtin_va_arg(ap, {n}); h = mix(h, sum(t)); h = mix(h, __builtin_va_arg(ap, int)); }} __builtin_va_end(ap); return h; }}')
        A.append(f'{sig[5]} {{ {n} t; return offs(t); }}')
        A.append(f'{sig[6]} {{ fill(r, s); }}')
        B.append(f'  {{ {n} x; fill(x, {k + 1}); {n} y; fill(y, {k + 20}); {n} t; printf("lay{k} %llu %llu\\n", offs(t), lay{k}());\n'
                 f'    {n} z = val{k}(1, x, 2.0, y, 3); printf("val{k} %llu %llu %llu\\n", sum(z), sum(x), sum(y));\n'
                 f'    printf("ref{k} %llu %llu\\n", ref{k}(x, &y), sum(y));\n'
                 f'    printf("many{k} %llu\\n", many{k}(x, 1, y, 2.0f, z, x, 3, y));\n'
                 f'    {n} m = make{k}(31); printf("make{k} %llu\\n", sum(m)); out{k}(m, 77); printf("out{k} %llu\\n", sum(m));\n'
                 + (f'    printf("va{k} %llu\\n", va{k}(3, x, 1, y, 2, m, 3));\n' if t.pod else '') +
                 f'    struct HD : H{k} {{ {n} vget({n} x, double d) override {{ fill(x, q * 5 + (int)d); return x; }} }};\n'
                 f'    H{k} h; HD hd; printf("get{k} %llu\\n", sum(h.get(3, x))); printf("sget{k} %llu\\n", sum(H{k}::sget(y, 2))); printf("plus{k} %llu\\n", sum(h + x));\n'
                 f'    printf("call{k} %llu %llu\\n", call{k}(h, x), call{k}(hd, x)); G{k} g = pick{k}(); printf("mfp{k} %llu %llu %llu\\n", sum((h.*g)(7, y)), use{k}(g, hd, x), use{k}(&H{k}::get, h, y));\n'
                 f'    R{k} rr; P{k}* pp = &rr; Q{k}* qq = &rr; printf("thru{k} %llu %llu %llu\\n", thru{k}(pp, qq, x), sum(pp->p(y)), qq->qf(2));\n'
                 f'    {n} (*pf)(unsigned) = make{k}; printf("ptr{k} %llu\\n", sum(pf(5))); }}')
    com = '\n'.join(common) + '\n' + '\n'.join(decls) + '\n'
    return f'%% s{seed}\n{com}%%A\n' + '\n'.join(A) + '\n%%B\nint main() {\n' + '\n'.join(B) + '\n  return 0;\n}\n'


seed, count = int(sys.argv[1]), int(sys.argv[2])
ntypes = int(sys.argv[3]) if len(sys.argv) > 3 else 8
for s in range(seed, seed + count):
    print(prog(s, ntypes), end='')
