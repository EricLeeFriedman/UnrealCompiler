# builtin_functions.py SEED COUNT: the compiler's own functions on numbers and memory: bits counted, turned and rotated, arithmetic that
# says whether it overflowed or carried, alignment, "__builtin_elementwise_*", GCC's and C11's atomic operations on numbers, bools, floats,
# pointers and small classes. What can be a constant is worked out as one, and again when the program runs.
import random
import sys

R = random.Random(int(sys.argv[1]))
COUNT = int(sys.argv[2])

PRE = '''extern "C" int printf(const char*, ...);
typedef __int128 i128; typedef unsigned __int128 u128; typedef long long ll; typedef unsigned long long ull;
constexpr ull mix(ull h, ull v) { return (h ^ v) * 1099511628211ull + 7; }
template <class T> constexpr ull hash(T v) { u128 w = (u128)(i128)v; return mix(mix(14695981039346656037ull, (ull)w), (ull)(w >> 64)); }
constexpr ull hash(float v) { return hash(__builtin_bit_cast(int, v)); } constexpr ull hash(double v) { return hash(__builtin_bit_cast(ll, v)); }
struct P { int a, b; }; struct alignas(8) Q { int a, b; bool operator==(const Q&) const = default; }; struct S1 { short s; }; int room[64];
'''
INTS = [('bool', 1, False), ('char', 8, True), ('signed char', 8, True), ('unsigned char', 8, False), ('short', 16, True), ('unsigned short', 16, False), ('int', 32, True), ('unsigned', 32, False),
        ('long', 32, True), ('unsigned long', 32, False), ('ll', 64, True), ('ull', 64, False), ('i128', 128, True), ('u128', 128, False)]


def literal(t):
    name, bits, signed = t
    if name == 'bool': return R.choice(['true', 'false'])
    small = min(bits, 63) - 1
    v = R.choice([R.randrange(0, 5), R.randrange(0, 100), R.getrandbits(small), (1 << small) - 1, 1 << R.randrange(small), R.getrandbits(small) & R.getrandbits(small)])
    v &= (1 << small) - 1
    if signed and R.random() < .4: v = -v
    if signed and R.random() < .1: return f'({name})({-(1 << small)}ll - 1 + {1 if bits > 32 and bits < 64 else 0})' if bits < 64 else f'({name})(-0x7fffffffffffffffll - 1)'
    if not signed and R.random() < .3: return f'({name})~{v}ull'
    return f'({name}){v}{"ll" if bits > 31 else ""}'


def some(types=INTS, wide=True):
    return R.choice([t for t in types if wide or t[1] < 128])


def constant_call(n):
    """A constexpr function of two or three parameters: (declaration, call)."""
    k = R.randrange(9)
    if k == 0:
        t = R.choice([x for x in INTS if not x[2]])
        f = R.choice(['popcountg', 'clzg', 'ctzg'])
        more = ', b' if f != 'popcountg' else ''
        types, body = [t, INTS[6]], f'return hash(__builtin_{f}(a{more}));'
    elif k == 1:
        bits = R.choice([8, 16, 32, 64])
        types, body = [some(wide=False), some(wide=False)], f'return hash(__builtin_{R.choice(["rotateleft", "rotateright"])}{bits}(a, b));'
    elif k == 2:
        t = R.choice([x for x in INTS if x[0] != 'bool' and x[1] < 128])
        f = R.choice(['is_aligned', 'align_up', 'align_down'])
        types, body = [t], f'return hash(__builtin_{f}(a, {1 << R.randrange(0, min(t[1] - 1, 12))}));'
    elif k == 3:
        f = R.choice(['add_sat', 'sub_sat'])
        types = [some(wide=False), some(wide=False)]
        body = f'return hash(__builtin_elementwise_{f}(a, ({types[0][0]})b)) + sizeof(__builtin_elementwise_{f}(a, ({types[0][0]})b));'
    elif k == 4:
        types, body = [some(wide=False)], f'return hash(__builtin_elementwise_{R.choice(["popcount", "bitreverse"])}(a));'
    elif k == 5:
        s, t = R.choice([('b', 'unsigned char'), ('s', 'unsigned short'), ('', 'unsigned'), ('l', 'unsigned long'), ('ll', 'ull')])
        types = [some(wide=False), some(wide=False), INTS[0]]
        body = f'{t} out = 0; auto r = __builtin_{R.choice(["add", "sub"])}c{s}(a, b, c, &out); return mix(hash(r), out);'
    elif k == 6:
        s, t = R.choice([('s', 'int'), ('s', 'long'), ('s', 'll'), ('u', 'unsigned'), ('u', 'unsigned long'), ('u', 'ull')])
        l = {'int': '', 'unsigned': '', 'long': 'l', 'unsigned long': 'l', 'll': 'll', 'ull': 'll'}[t]
        types = [some(wide=False), some(wide=False)]
        # (What an unsigned one stores clang reads as signed, in a constant.)
        known = 'if (__builtin_is_constant_evaluated()) return 0; ' if s == 'u' else ''
        body = f'{known}{t} out = 0; bool r = __builtin_{s}{R.choice(["add", "sub", "mul"])}{l}_overflow(a, b, &out); return mix(hash(out), r);'
    else:
        types = [some(wide=False), some(wide=False)]
        out = R.choice([x for x in INTS if x[0] != 'bool' and x[1] < 128])
        body = f'{out[0]} out = 0; bool r = __builtin_{R.choice(["add", "sub", "mul"])}_overflow(a, b, &out); return mix(hash(out), r);'
    names = 'abc'
    decl = f'constexpr ull f{n}({", ".join(f"{t[0]} {names[i]}" for i, t in enumerate(types))}) {{ {body} }}'
    values = [literal(t) for t in types]
    lines = [f'  {{ constexpr ull k = f{n}({", ".join(values)}); volatile auto {", ".join(f"v{i} = {v}" for i, v in enumerate(values[:1]))};']
    for i, v in enumerate(values[1:], 1): lines.append(f'    volatile auto v{i} = {v};')
    lines.append(f'    printf("{n} %llx %llx\\n", k, f{n}({", ".join(f"v{i}" for i in range(len(values)))})); }}')
    return decl, '\n'.join(lines)


def wide_overflow(n):
    """Of an __int128: when the program runs."""
    signed = R.random() < .5
    a = INTS[12] if signed else INTS[13]
    b = R.choice([x for x in INTS if x[2] or x[1] < 128] if signed else [x for x in INTS if not x[2]])
    f = R.choice(['add', 'sub', 'mul'])
    outs = [x for x in INTS if x[0] != 'bool' and (x[1] < 128 or x[2] == signed) and not (f == 'sub' and not signed and x[2])]
    if R.random() < .4:
        a = R.choice([x for x in INTS if x[1] < 128])
        b = R.choice([x for x in INTS if x[1] < 128])
        outs = INTS[12:]
    out = R.choice(outs)
    x, y = (literal(a), literal(b)) if R.random() < .5 else (literal(b), literal(a))
    if a[1] == 128 and R.random() < .6: x = f'(({a[0]}){x} << {R.randrange(0, 90)})' if not signed else f'(({a[0]}){x} * ((i128)1 << {R.randrange(0, 66)}))'
    return '', f'  {{ volatile auto x = {x}; volatile auto y = {y}; {out[0]} out = 0; bool r = __builtin_{f}_overflow(x, y, &out); printf("{n} %llx %d\\n", hash(out), r); }}'


def atomic(n):
    t = R.choice([x for x in INTS if x[1] < 128])
    kind = R.randrange(11)
    order = R.choice(['0', '5', '5'])
    v = [literal(t) for _ in range(3)]
    ops = ['add', 'sub', 'and', 'or', 'xor', 'nand', 'min', 'max']
    head = f'  {{ {t[0]} m = {v[0]};'
    show = f'printf("{n} %llx %llx %d\\n", hash(m), hash(r), (int)sizeof(r)); }}'
    if kind == 9:
        u = some(wide=False)
        call = R.choice(['min(x, y)', 'max(x, y)', 'abs((int)x / 2)', 'abs((ll)y / 2)'])
        return f'  {{ volatile {t[0]} x = {v[0]}; volatile {u[0]} y = {literal(u)}; {t[0]} m = 0; auto r = __builtin_elementwise_{call}; {show}'
    if kind == 10:
        f = R.choice(['float', 'double'])
        o = R.choice(['floor(x)', 'ceil(x)', 'trunc(x)', 'round(x)', 'roundeven(x)', 'rint(x)', 'nearbyint(x)', 'abs(x)', 'sqrt(y)', 'copysign(x, y)', 'max(x, y)', 'min(x, y)', 'fma(x, y, y)', 'max(x, 2.0)'])
        return f'  {{ volatile {f} x = {R.randrange(-40, 40)}.5, y = {R.randrange(40)}.25; int m = __builtin_isinf_sign(x) + __builtin_flt_rounds(); auto r = __builtin_elementwise_{o}; {show}'
    if kind == 0:
        o = R.choice(ops)
        return f'{head} auto r = {R.choice([f"__atomic_fetch_{o}", f"__atomic_{o}_fetch"])}(&m, {v[1]}, {order}); {show}'
    if kind == 1:
        o = R.choice(ops[:6])
        return f'{head} auto r = {R.choice([f"__sync_fetch_and_{o}", f"__sync_{o}_and_fetch"])}(&m, {v[1]}); {show}'
    if kind == 2:
        o = R.choice(ops)
        return f'  {{ _Atomic({t[0]}) at; __c11_atomic_init(&at, {v[0]}); auto r = __c11_atomic_fetch_{o}(&at, {v[1]}, {order}); {t[0]} m = __c11_atomic_load(&at, 5); __c11_atomic_store(&at, {v[2]}, 5); m += __c11_atomic_exchange(&at, {v[1]}, 5); {show}'
    if kind == 3:
        f = R.choice(['float', 'double'])
        o = R.choice(['add', 'sub', 'min', 'max'])
        return f'  {{ {f} m = {R.randrange(-50, 50)}.5; auto r = {R.choice([f"__atomic_fetch_{o}", f"__atomic_{o}_fetch"])}(&m, {R.randrange(-50, 50)}, {order}); {show}'
    if kind == 4:
        u, x, y, z = R.choice([(t[0], *v), ('float', '1.5f', '1.5f', '2'), ('double', '3', '4', '5'), ('Q', 'Q{1, 2}', 'Q{1, 2}', 'Q{3, 4}'), ('S1', 'S1{3}', 'S1{4}', 'S1{5}')])
        h = lambda e: f'hash(__builtin_bit_cast({"short" if u == "S1" else "ll" if u in ("Q",) else u}, {e}))'
        return (f'  {{ {u} m = {x}, w = {y}, z = {z}, g = {{}}; __atomic_load(&m, &g, 5); ull s = {h("g")}; bool r = __atomic_compare_exchange(&m, &w, &z, {R.choice(["true", "false"])}, 5, 0); s = mix(s, {h("m")} + {h("w")});'
                f' __atomic_store(&m, &z, 5); __atomic_exchange(&m, &w, &g, 5); printf("{n} %llx %llx %d\\n", s, {h("m")} * 3 + {h("g")}, r); }}')
    if kind == 5:
        k = R.randrange(1, 5)
        e = R.choice([f'__atomic_fetch_add(&m, {k} * 4, 5)', f'__atomic_sub_fetch(&m, {k} * 4, 5)', f'__atomic_exchange_n(&m, room + {k}, 5)', f'__atomic_add_fetch(&m, {k} * 4, 5)', f'__sync_lock_test_and_set(&m, room + {k})',
                      f'__sync_val_compare_and_swap(&m, room + {R.choice([20, 3])}, room + {k})', f'__sync_swap(&m, room + {k})'])
        return f'  {{ int* m = room + 20; int* r = {e}; printf("{n} %d %d\\n", (int)(m - room), (int)(r - room)); }}'
    if kind == 6:
        k = R.randrange(1, 5)
        o = R.choice(['add', 'sub'])
        return f'  {{ _Atomic(int*) m = room + 20; int* r = __c11_atomic_fetch_{o}(&m, {k}, 5); int* s = __c11_atomic_load(&m, 5); printf("{n} %d %d\\n", (int)(s - room), (int)(r - room)); }}'
    if kind == 7:
        return f'{head} bool f = __atomic_test_and_set(&m, 5); {t[0]} r = m; __atomic_clear(&m, 5); r += __atomic_load_n(&m, 0); __atomic_store_n(&m, {v[1]}, 0); r += __atomic_exchange_n(&m, {v[2]}, 5) + f + __atomic_is_lock_free({R.choice([1, 2, 4, 8])}, 0); {show}'
    return f'{head} {t[0]} w = {R.choice([v[0], v[1]])}; int r = __atomic_compare_exchange_n(&m, &w, {v[2]}, 0, 5, 5) + 2 * __sync_bool_compare_and_swap(&m, {v[2]}, {v[1]}); r += (int)hash(w); {show}'


for case in range(COUNT):
    print(f'%% {case}')
    decls, lines = [], []
    for n in range(24):
        k = R.random()
        d, l = constant_call(n) if k < .5 else wide_overflow(n) if k < .65 else ('', atomic(n))
        if d: decls.append(d)
        lines.append(l)
    print(PRE + '\n'.join(decls) + '\nint run() {\n' + '\n'.join(lines) + '\n  return 0;\n}')
