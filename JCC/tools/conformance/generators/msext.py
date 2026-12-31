# msext.py SEED COUNT: what Microsoft adds to C++, as Windows and engine headers use it: __declspec(property) (with
# subscripts, compound assignment and increment), __uuidof of classes, pointers and templates, __if_exists,
# __super, novtable, selectany, __forceinline, __noop, __assume, __alignof, offsetof and __unaligned.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;
static u64 h = 1469598103934665603ull;
__declspec(noinline) void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }
struct _GUID { unsigned long Data1; unsigned short Data2, Data3; unsigned char Data4[8]; };
void mix_guid(const _GUID& g) { mix(g.Data1); mix(g.Data2); mix(g.Data3); for (int i = 0; i < 8; ++i) mix(g.Data4[i]); }'''


def case(rng, i):
    num = lambda: rng.randint(1, 9)
    guid = lambda: '%08x-%04x-%04x-%04x-%012x' % (rng.getrandbits(32), rng.getrandbits(16), rng.getrandbits(16), rng.getrandbits(16), rng.getrandbits(48))
    ns = f'N{i}'
    t = rng.choice(['int', 'short', 'long long', 'unsigned char', 'float'])
    virt = 'virtual ' if rng.random() < .5 else ''
    decl = [
        f'struct Box {{\n    {t} stored = {num()}; int gets = 0; {t} arr[4][3] = {{}};\n'
        f'    {virt}{t} get_v() {{ ++gets; return stored; }}\n    {virt}void put_v({t} x) {{ stored = x; mix((u64)x); }}\n'
        f'    __declspec(property(get = get_v, put = put_v)) {t} v;\n'
        f'    {t}& at(int i) {{ mix(i); return arr[i & 3][0]; }}\n    void set_at(int i, {t} x) {{ arr[i & 3][0] = x; }}\n'
        f'    __declspec(property(get = at, put = set_at)) {t} item[];\n'
        f'    int cell(int i, int j) {{ return (int)arr[i][j] + {num()}; }}\n    int cell(int i, int j, int x) {{ arr[i][j] = ({t})x; return x * 2; }}\n'
        f'    __declspec(property(get = cell, put = cell)) int grid[][];\n'
        f'    static int count() {{ return {num()}; }}\n    __declspec(property(get = count)) int n;\n}};',
        f'struct Derived : Box {{ int extra() {{ __super::put_v(({t})(__super::get_v() + {num()})); v += {num()}; return (int)v + Box::n; }} }};',
        f'template <class T> struct Wrap {{ T inner; T get_t() const {{ return inner; }} void put_t(const T& x) {{ inner = x; }} __declspec(property(get = get_t, put = put_t)) T value;\n'
        f'    int has() {{ int r = 0;\n        __if_exists(T::stored) {{ r += (int)inner.stored + 100; }}\n        __if_not_exists(T::stored) {{ r += {num()}; }}\n'
        f'        __if_exists(T::put_v) {{ inner.v = ({t}){num()}; r += 1000; }}\n        return r; }}\n}};',
        f'struct __declspec(uuid("{guid()}")) IA {{ virtual int a() = 0; }};',
        f'struct __declspec(novtable) __declspec(uuid("{{{guid()}}}")) IB : IA {{ virtual int b() {{ return {num()}; }} }};',
        f'template <class T> struct Tagged {{}};\ntemplate <> struct __declspec(uuid("{guid()}")) Tagged<int> {{}};\ntemplate <> struct __declspec(uuid("{guid()}")) Tagged<char> {{}};',
        f'struct Impl : IB {{ int a() override {{ return {num()}; }} int b() override {{ return IB::b() + {num()}; }} }};',
        f'template <class I> int query(IA* p, const _GUID& g) {{ mix_guid(__uuidof(I)); mix_guid(g); return __uuidof(I).Data1 == g.Data1 ? static_cast<I*>(p)->a() : -1; }}',
        f'__declspec(selectany) int chosen = {num()};\n__forceinline int twice(int x) {{ return x * 2 + chosen; }}',
        f'#pragma pack(push, {rng.choice([1, 2, 4])})\nstruct Packed {{ char c; double d; int e[{num()}]; struct In {{ char x; long long y; }} in; }};\n#pragma pack(pop)',
    ]
    ops = [f'{{ Box b; b.v = ({t}){num()}; b.v += {num()}; ++b.v; b.v--; mix((u64)b.v++); mix((u64)b.v); mix(b.gets); }}',
           f'{{ Box b; int k = 0; b.item[++k] = ({t}){num()}; b.item[k] += {num()}; mix((u64)b.item[k]); ++b.item[k++]; mix((u64)b.item[1] + k); }}',
           f'{{ Box b; b.grid[1][2] = {num()}; mix(b.grid[1][2]); mix((b.grid[2][1] = {num()})); mix(b.n); }}',
           '{ Derived d; mix(d.extra()); Box* p = &d; mix((u64)p->v); Box& r = d; r.v = r.v + r.v; mix((u64)d.v); }',
           f'{{ Box a, b; a.v = ({t}){num()}; b.v = a.v; mix((u64)a.v + (u64)b.v); mix(a.v < b.v ? 1 : (u64)b.v); }}',
           '{ Wrap<Box> w; mix(w.has()); mix((u64)w.value.stored); Wrap<int> x; x.value = 3; x.value *= 7; mix(x.value); }',
           '{ Impl o; IA* p = &o; mix(query<IA>(p, __uuidof(IA))); mix(query<IB>(p, __uuidof(IB*))); mix(query<IA>(p, __uuidof(p))); mix(static_cast<IB*>(p)->b()); }',
           '{ Impl o; mix_guid(__uuidof(IB)); mix(sizeof(o)); mix_guid(__uuidof(Tagged<int>)); mix_guid(__uuidof(Tagged<char>*)); mix(&__uuidof(IA) == &__uuidof(IA&)); }',
           f'{{ int k = {num()}; __noop(mix(1), ++k); __assume(k > 0); mix(twice(k) + __noop); }}',
           '{ mix(__alignof(Packed)); mix(sizeof(Packed)); mix(__builtin_offsetof(Packed, d)); mix(__builtin_offsetof(Packed, e[1])); mix(__builtin_offsetof(Packed, in.y)); }',
           '{ Packed s = {}; __unaligned double* d = &s.d; *d = 2.5; __unaligned long long* y = &s.in.y; *y = 77; mix((u64)(s.d * 4) + (u64)s.in.y); }']
    body = [f'    {o}' for o in rng.sample(ops, rng.randint(5, len(ops)))]
    return '\n'.join([f'namespace {ns} {{'] + decl + ['int go() {'] + body + ['    return 0; }', '}',
                     f'int run() {{ {ns}::go(); printf("%llu\\n", h); return (int)(h % 120); }}'])


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    for i in range(count):
        print(f'%% u{i}')
        print(case(random.Random(seed * 1000 + i), i))


main()
