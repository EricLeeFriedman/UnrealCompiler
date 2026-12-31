# aligned.py SEED COUNT: classes whose alignment is written in every way (alignas, __declspec(align) on classes, members,
# typedefs and enumerations, "__attribute__((aligned))", #pragma pack), with bit-fields, empty classes as bases and members
# and virtual bases: their sizes, offsets and bytes, and the objects passed by value, as results and through "...", as
# two-file cases: the callee half "%%A", the caller half "%%B".
import random, sys

PRE = '''typedef unsigned long long u64;
typedef __builtin_va_list va_list;
extern "C" int printf(const char*, ...);
extern "C" void* memset(void*, int, unsigned long long);
inline u64 mix(u64 h, u64 v) { return h * 1000003u + v; }
inline u64 bytes(const void* p, u64 n) { u64 h = 7; const unsigned char* c = (const unsigned char*)p; for (u64 i = 0; i < n; ++i) h = mix(h, c[i]); return h; }
'''
SCALARS = ['char', 'short', 'int', 'long long', 'float', 'double', 'bool', 'unsigned char']
BITS = {'char': 8, 'short': 16, 'int': 32, 'unsigned': 32, 'long long': 64, 'bool': 1}


def aliases(r):
    """Aligned names for the scalar types: (declaration, name, kind)."""
    out = []
    for i in range(r.randint(2, 6)):
        base = r.choice(['char', 'short', 'int', 'long long', 'float', 'double'])
        n = r.choice([1, 2, 4, 8, 16, 32])
        how = r.randrange(5)
        name = f'A{i}'
        if how == 0:
            out.append((f'typedef __declspec(align({n})) {base} {name};', name, base))
        elif how == 1:
            out.append((f'typedef {base} __attribute__((aligned({n}))) {name};', name, base))
        elif how == 2:
            under = r.choice(['char', 'short', 'int', 'long long'])
            out.append((f'enum __declspec(align({n})) {name} : {under} {{ {name}z, {name}o }};', name, 'enum'))
        elif how == 3:
            under = r.choice(['char', 'short', 'int'])
            out.append((f'enum class __attribute__((aligned({n}))) {name} : {under} {{ z, o }};', name, 'enum'))
        else:
            out.append((f'using {name} = {base};', name, base))
    return out


class T:
    pass


def gen_type(r, i, prev, names):
    t = T()
    t.n = f'T{i}'
    mem, fill, total, offs = [], [], [], []
    bases, anc = [], {}
    if prev and r.random() < .6:
        for b in r.sample(prev, min(len(prev), r.randint(1, 3))):
            v = r.random() < .18
            a = dict(b.anc)
            a[b.n] = v
            if any(k in anc and not (anc[k] and a[k]) for k in a):
                continue
            anc.update({k: anc.get(k, True) and a[k] for k in a})
            bases.append((b, v))
    t.pod = not bases
    t.big = sum(b.big for b, v in bases)
    for b, v in bases:
        fill.append(f'fill(({b.n}&)t, s + {len(fill) + 3});')
        total.append(f'h = mix(h, sum((const {b.n}&)t));')
        offs.append(f'h = mix(h, (char*)({b.n}*)&t - (char*)&t);')
    nm = r.choice([0, 0, 1, 2, 3, 4]) if bases else r.choice([0, 0, 1, 2, 2, 3, 4, 5])
    for k in range(nm):
        m = f'm{i}_{k}'
        c = r.random()
        q = ''
        if r.random() < .15:
            n = r.choice([2, 4, 8, 16, 32])
            q = f'__declspec(align({n})) '
        if c < .25:
            ty = r.choice(SCALARS)
            arr = r.choice([0, 0, 0, 1, 3])
            mem.append(f'{q}{ty} {m}{f"[{arr}]" if arr else ""};')
            for x in ([f'{m}[{j}]' for j in range(arr)] if arr else [m]):
                fill.append(f't.{x} = ({ty})(s * {r.randint(3, 99)} + {len(fill)});')
                total.append(f'h = mix(h, (u64)t.{x});')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
        elif c < .45 and names:
            _, ty, kind = r.choice(names)
            # (An array of a type whose alignment is more than its size is refused.)
            mem.append(f'{q}{ty} {m};')
            fill.append(f't.{m} = ({ty})((s * {r.randint(3, 99)} + {len(fill)}) % {2 if kind == "enum" else 100});')
            total.append(f'h = mix(h, (u64)t.{m});')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t); h = mix(h, __alignof(t.{m}));')
        elif c < .72:
            pool = list(BITS) + [a[1] for a in names if a[2] in ('int', 'short', 'char', 'long long')]
            ty = r.choice(pool)
            kind = dict((a[1], a[2]) for a in names).get(ty, ty)
            w = 1 if kind == 'bool' else r.randint(1, BITS[kind])
            if r.random() < .15:
                mem.append(f'{ty} : 0;')
            if r.random() < .1:
                mem.append(f'{ty} : {w};')
            mem.append(f'{ty} {m} : {w};')
            fill.append(f't.{m} = ({ty})(s * {r.randint(3, 99999)} + {len(fill)});')
            total.append(f'h = mix(h, (u64)t.{m});')
        elif c < .9 and prev:
            u = r.choice(prev)
            arr = r.choice([0, 0, 0, 2])
            if u.big + t.big > 8:
                continue
            t.big += u.big
            nua = '[[msvc::no_unique_address]] ' if r.random() < .3 else ''
            t.pod = t.pod and u.pod
            mem.append(f'{nua}{u.n} {m}{f"[{arr}]" if arr else ""};')
            for x in ([f'{m}[{j}]' for j in range(arr)] if arr else [m]):
                fill.append(f'fill(t.{x}, s + {len(fill)});')
                total.append(f'h = mix(h, sum(t.{x}));')
            offs.append(f'h = mix(h, (char*)&t.{m} - (char*)&t);')
        else:
            mem.append(f'{q}int {m};')
            fill.append(f't.{m} = s * 1234567;')
            total.append(f'h = mix(h, (u64)t.{m});')
    head = 'struct'
    if r.random() < .2:
        head += f' __declspec(align({r.choice([1, 2, 4, 8, 16, 32, 64])}))'
    if r.random() < .25:
        head += ' __declspec(empty_bases)'
    if mem or bases:
        t.big += 1
    special = []
    if r.random() < .08:
        t.pod = False
        special.append(f'virtual int v{i}() {{ return {i + 100}; }}')
        total.append(f'h = mix(h, const_cast<{t.n}&>(t).v{i}());')
        special.append(f'{t.n}() = default;')
    elif r.random() < .1:
        t.pod = False
        special = [f'{t.n}() = default;', f'{t.n}(const {t.n}&) = default;', f'~{t.n}() {{}}']
    elif r.random() < .08:
        special = [f'{t.n}() = default;', f'{t.n}(const {t.n}&) = default;', f'{t.n}& operator=(const {t.n}&) = default;']
    bl = ', '.join(('virtual ' if v else '') + b.n for b, v in bases)
    body = f'{head} {t.n}{" : " + bl if bl else ""} {{ {" ".join(mem)} {" ".join(special)} }};'
    pack = r.choice([1, 2, 4, 8, 16]) if r.random() < .25 else 0
    if pack:
        body = f'#pragma pack(push, {pack})\n{body}\n#pragma pack(pop)'
    t.anc = anc
    offs.insert(0, f'h = mix(h, sizeof({t.n})); h = mix(h, alignof({t.n})); h = mix(h, __alignof({t.n}));')
    t.code = (f'{body}\n'
              f'inline void fill({t.n}& t, unsigned s) {{ (void)t; (void)s; {" ".join(fill)} }}\n'
              f'inline u64 sum(const {t.n}& t) {{ (void)t; u64 h = {i + 1}; {" ".join(total)} return h; }}\n'
              f'inline u64 offs({t.n}& t) {{ (void)t; u64 h = 1; {" ".join(offs)} return h; }}\n')
    return t


def prog(seed):
    r = random.Random(seed)
    names = aliases(r)
    common = [PRE] + [a[0] for a in names]
    types = []
    for i in range(8):
        t = gen_type(r, i, types, names)
        types.append(t)
        common.append(t.code)
    pick = r.sample(types, 5)
    decls, A, B = [], [], []
    for k, t in enumerate(pick):
        n = t.n
        sig = [f'{n} val{k}(int a, {n} x, double d, {n} y, int b)', f'u64 many{k}(char g, {n} a, int b, {n} c, float d, {n} e, {n} f)',
               f'{n} make{k}(unsigned s)', f'u64 lay{k}()', f'u64 va{k}(int count, ...)', f'u64 loc{k}(int c)']
        if not t.pod:
            sig[4] = None
        decls += [s + ';' for s in sig if s]
        decls.append(f'struct H{k} {{ char q = {k + 2}; {n} get(int a, {n} x) const; virtual {n} vget({n} x, double d); }};')
        A.append(f'{n} H{k}::get(int a, {n} x) const {{ printf("get{k} %d %d %llu\\n", q, a, sum(x)); fill(x, a + q); return x; }}')
        A.append(f'{n} H{k}::vget({n} x, double d) {{ fill(x, q + (int)d); return x; }}')
        A.append(f'{sig[0]} {{ printf("val{k} %d %llu %llu %d %d\\n", a, sum(x), sum(y), (int)d, b); fill(x, a + b); return x; }}')
        A.append(f'{sig[1]} {{ return mix(mix(mix(mix(sum(a), sum(c)), sum(e)), sum(f)), b + (int)d + g); }}')
        A.append(f'{sig[2]} {{ {n} t; fill(t, s); return t; }}')
        A.append(f'{sig[3]} {{ {n} t; return offs(t); }}')
        if sig[4]:
            A.append(f'{sig[4]} {{ va_list ap; __builtin_va_start(ap, count); u64 h = 0; for (int i = 0; i < count; ++i) {{ {n} t = __builtin_va_arg(ap, {n}); h = mix(h, sum(t)); h = mix(h, __builtin_va_arg(ap, int)); }} __builtin_va_end(ap); return h; }}')
        # (Locals, arrays and temporaries of the class, and what a lambda keeps of it.)
        A.append(f'{sig[5]} {{ char z = (char)c; {n} a[2]; fill(a[0], c); fill(a[1], c + 1); {n} b = a[c & 1]; u64 h = mix(sum(b), (char*)&a[1] - (char*)&a[0]); '
                 f'h = mix(h, (u64)&b % alignof({n})); auto l = [b, z] {{ return mix(sum(b), z); }}; h = mix(h, l()); h = mix(h, sizeof(l)); return h; }}')
        B.append(f'  {{ {n} x; fill(x, {k + 1}); {n} y; fill(y, {k + 20}); {n} t; printf("lay{k} %llu %llu\\n", offs(t), lay{k}());\n'
                 f'    alignas({n}) unsigned char raw[sizeof({n})]; memset(raw, 0, sizeof raw); {"fill(*(" + n + "*)raw, 3); printf(" + chr(34) + "bytes" + str(k) + " %llu" + chr(92) + "n" + chr(34) + ", bytes(raw, sizeof raw));" if t.pod else ""}\n'
                 f'    {n} z = val{k}(1, x, 2.0, y, 3); printf("val{k} %llu %llu %llu\\n", sum(z), sum(x), sum(y));\n'
                 f'    printf("many{k} %llu\\n", many{k}(3, x, 1, y, 2.0f, z, x));\n'
                 f'    {n} m = make{k}(31); printf("make{k} %llu\\n", sum(m));\n'
                 + (f'    printf("va{k} %llu\\n", va{k}(3, x, 1, y, 2, m, 3));\n' if t.pod else '') +
                 f'    struct HD : H{k} {{ {n} vget({n} x, double d) override {{ fill(x, q * 5 + (int)d); return x; }} }};\n'
                 f'    H{k} h; HD hd; H{k}* p = &hd; printf("get{k} %llu\\n", sum(h.get(3, x))); printf("vget{k} %llu %llu\\n", sum(h.vget(x, 2.0)), sum(p->vget(y, 4.0)));\n'
                 f'    printf("loc{k} %llu\\n", loc{k}(5));\n'
                 f'    {n} (*pf)(unsigned) = make{k}; printf("ptr{k} %llu\\n", sum(pf(5))); }}')
    com = '\n'.join(common) + '\n' + '\n'.join(decls) + '\n'
    return f'%% s{seed}\n{com}%%A\n' + '\n'.join(A) + '\n%%B\nint main() {\n' + '\n'.join(B) + '\n  return 0;\n}\n'


seed, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(seed, seed + count):
    print(prog(s), end='')
