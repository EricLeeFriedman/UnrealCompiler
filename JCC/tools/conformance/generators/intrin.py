# intrin.py SEED COUNT: the intrinsics that engine code calls, as MSVC's and clang's headers declare and expand them:
# the Interlocked ones on every width, bit scans, counts, rotates, byte swaps and wide products, and SSE vectors as
# xmmintrin.h's functions are written (vector types, their operators, __builtin_ia32_*, shuffles and conversions), in
# templates, members, arrays, unions and through pointers.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;
extern "C" {
long _InterlockedIncrement(long volatile*); long _InterlockedDecrement(long volatile*); long _InterlockedExchange(long volatile*, long);
long _InterlockedCompareExchange(long volatile*, long, long); long _InterlockedExchangeAdd(long volatile*, long);
long _InterlockedAnd(long volatile*, long); long _InterlockedOr(long volatile*, long); long _InterlockedXor(long volatile*, long);
char _InterlockedExchange8(char volatile*, char); short _InterlockedIncrement16(short volatile*); short _InterlockedCompareExchange16(short volatile*, short, short);
__int64 _InterlockedIncrement64(__int64 volatile*); __int64 _InterlockedExchangeAdd64(__int64 volatile*, __int64); __int64 _InterlockedCompareExchange64(__int64 volatile*, __int64, __int64);
void* _InterlockedExchangePointer(void* volatile*, void*); void* _InterlockedCompareExchangePointer(void* volatile*, void*, void*);
unsigned char _BitScanForward(unsigned long*, unsigned long); unsigned char _BitScanReverse(unsigned long*, unsigned long);
unsigned char _BitScanForward64(unsigned long*, unsigned __int64); unsigned char _BitScanReverse64(unsigned long*, unsigned __int64);
unsigned int __popcnt(unsigned int); unsigned __int64 __popcnt64(unsigned __int64);
unsigned int _rotl(unsigned int, int); unsigned int _rotr(unsigned int, int); unsigned __int64 _rotl64(unsigned __int64, int); unsigned __int64 _rotr64(unsigned __int64, int);
unsigned long _byteswap_ulong(unsigned long); unsigned short _byteswap_ushort(unsigned short); unsigned __int64 _byteswap_uint64(unsigned __int64);
unsigned __int64 _umul128(unsigned __int64, unsigned __int64, unsigned __int64*); __int64 __mulh(__int64, __int64); unsigned __int64 __umulh(unsigned __int64, unsigned __int64);
void _ReadWriteBarrier(void); void _mm_pause(void);
}
typedef float m128 __attribute__((__vector_size__(16), __aligned__(16)));
typedef double m128d __attribute__((__vector_size__(16), __aligned__(16)));
typedef double d2 __attribute__((__vector_size__(16)));
typedef long long m128i __attribute__((__vector_size__(16), __aligned__(16)));
typedef int v4si __attribute__((__vector_size__(16)));
typedef short v8hi __attribute__((__vector_size__(16)));
typedef char v16qi __attribute__((__vector_size__(16)));
typedef unsigned int v4su __attribute__((__vector_size__(16)));
typedef float m128u __attribute__((__vector_size__(16), __aligned__(1)));
struct alignas(16) Reg { m128 v; };
union Bits { m128 f; v4su u; float e[4]; unsigned w[4]; Bits() : w{} {} };
static inline __attribute__((__always_inline__)) m128 set4(float a, float b, float c, float d) { return __extension__(m128){a, b, c, d}; }
static inline __attribute__((__always_inline__)) m128 set1(float a) { return __extension__(m128){a, a, a, a}; }
static inline __attribute__((__always_inline__)) m128 loadu(const float* p) {
    struct __attribute__((__packed__, __may_alias__)) L { m128u v; };
    return ((const L*)p)->v;
}
static inline __attribute__((__always_inline__)) void storeu(float* p, m128 a) {
    struct __attribute__((__packed__, __may_alias__)) L { m128u v; };
    ((L*)p)->v = a;
}
static u64 h = 1469598103934665603ull;
__declspec(noinline) void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }
// (Which of two NaNs an operation gives, and with what bits, is the optimizer's choice: all are taken for one.)
__declspec(noinline) void mixv(m128 v) { Bits b; b.f = v; for (int i = 0; i < 4; ++i) mix((b.w[i] & 0x7fffffffu) > 0x7f800000u ? 0x7fc00000u : b.w[i]); }
__declspec(noinline) void mixf(float f) { mix(f > -1e9f && f < 1e9f ? (u64)(long long)f : 7); }
'''


class Gen:
    def __init__(s, r):
        s.r = r

    def num(s):
        return s.r.choice([0, 1, 2, 3, 7, 31, 32, 63, 255, 256, 65535, 65536, -1, -2, 2147483647, s.r.randrange(-1000, 1000), s.r.randrange(1 << 40)])

    def small(s):
        return s.r.randrange(-20, 40)

    def scalar(s):
        r = s.r
        return r.choice(['a', 'b', f'(a + {s.num()}LL)', f'(a ^ b)', str(s.num()) + 'LL', 'l', 'w', 'g'])

    def intrinsic(s):
        r = s.r
        x, y = s.scalar(), s.scalar()
        c = r.choice(['l', 'w', 'g', 'sh', 'ch'])
        if c == 'l':
            return r.choice([f'mix(_InterlockedIncrement(&l));', f'mix(_InterlockedDecrement(&l));', f'mix(_InterlockedExchange(&l, (long){x}));',
                             f'mix(_InterlockedCompareExchange(&l, (long){x}, (long){y}));', f'mix(_InterlockedCompareExchange(&l, (long){x}, l));',
                             f'mix(_InterlockedExchangeAdd(&l, (long){x}));', f'mix(_InterlockedAnd(&l, (long){x}));', f'mix(_InterlockedOr(&l, (long){x}));',
                             f'mix(_InterlockedXor(&l, (long){x}));'])
        if c == 'w':
            return r.choice([f'mix(_InterlockedIncrement64(&w));', f'mix(_InterlockedExchangeAdd64(&w, {x}));', f'mix(_InterlockedCompareExchange64(&w, {x}, w));'])
        if c == 'sh':
            return r.choice([f'mix(_InterlockedIncrement16(&sh));', f'mix(_InterlockedCompareExchange16(&sh, (short){x}, sh));'])
        if c == 'ch':
            return f'mix(_InterlockedExchange8(&ch, (char){x}));'
        return r.choice([f'mix((u64)_InterlockedExchangePointer(&ptr, &cells[({x}) & 3]) - (u64)cells);',
                         f'mix((u64)_InterlockedCompareExchangePointer(&ptr, &cells[({x}) & 3], &cells[({y}) & 3]) - (u64)cells);'])

    def bits(s):
        r = s.r
        x, y = s.scalar(), s.scalar()
        n = r.choice([str(r.randrange(0, 70)), f'(int)(b & 63)', '0', '32', '-1'])
        k = r.choice(['BitScanForward', 'BitScanReverse', 'BitScanForward64', 'BitScanReverse64'])
        wide = '(unsigned __int64)' if k.endswith('64') else '(unsigned long)'
        return r.choice([f'{{ unsigned long at = 99; unsigned char ok = _{k}(&at, {wide}({x})); mix(ok); if (ok) mix(at); }}',
                         f'mix(__popcnt((unsigned)({x})));', f'mix(__popcnt64((u64)({x})));', f'mix(_rotl((unsigned)({x}), {n}));',
                         f'mix(_rotr((unsigned)({x}), {n}));', f'mix(_rotl64((u64)({x}), {n}));', f'mix(_rotr64((u64)({x}), {n}));',
                         f'mix(_byteswap_ulong((unsigned long)({x})));', f'mix(_byteswap_ushort((unsigned short)({x})));', f'mix(_byteswap_uint64((u64)({x})));',
                         f'{{ unsigned __int64 hi; unsigned __int64 lo = _umul128((u64)({x}), (u64)({y}), &hi); mix(lo); mix(hi); }}',
                         f'mix(__mulh({x}, {y}));', f'mix(__umulh((u64)({x}), (u64)({y})));', f'mix((unsigned)_rotl({s.num()}u, {r.randrange(32)}));',
                         '_ReadWriteBarrier(); _mm_pause(); mix(l);'])

    def vec(s, d=0):
        r = s.r
        if d >= 3 or r.random() < 0.3:
            return r.choice(['p', 'q', 'arr[1]', 'reg.v', 'loadu(flat + 1)', 'clean(bits.f)', f'set1({s.small()}.5f)',
                             f'set4({s.small()}, {s.small()}.25f, {s.small()}, a & 15)', '(m128){}', f'(m128){{{s.small()}.0f}}'])
        x, y = s.vec(d + 1), s.vec(d + 1)
        k = s.small()
        i = [r.randrange(4) for _ in range(4)]
        # (Bits read as floats may be NaNs, and which of two an operation passes on is the optimizer's choice: none is kept.)
        made = r.choice([
            f'({x} + {y})', f'({x} - {y})', f'({x} * {y})', f'({x} / set4(2, 4, 8, -2))', f'(-{x})', f'({x} * {k})',
            f'__builtin_ia32_minps({x}, {y})', f'__builtin_ia32_maxps({x}, {y})', f'__builtin_ia32_sqrtps({x} * {x})',
            f'first({x}, {y})', f'(m128)__builtin_shufflevector({x}, {y}, 6, 7, 2, 3)', f'(m128)__builtin_shufflevector({x}, {y}, 0, 1, 4, 5)',
            f'(m128)__builtin_shufflevector({x}, {y}, {i[0]}, {i[1]}, {i[2] + 4}, {i[3] + 4})',
            f'__builtin_ia32_shufps({x}, {y}, {r.randrange(256)})', f'(m128)__builtin_ia32_cmpps({x}, {y}, {r.randrange(8)})',
            f'(m128)((v4su)({x}) & (v4su)({y}))', f'(m128)((v4su)({x}) | (v4su)({y}))', f'(m128)((v4su)({x}) ^ (v4su)({y}))', f'(m128)(~(v4su)({x}) & (v4su)({y}))',
            f'(m128)({x} < {y})', f'(m128)({x} == {y})', f'__builtin_convertvector(__builtin_convertvector(__builtin_ia32_minps(__builtin_ia32_maxps({x}, set1(-1000)), set1(1000)), v4si), m128)',
            f'({x} < {y} ? {x} : {y})' if False else f'__builtin_ia32_blendvps({x}, {y}, {s.vec(d + 1)})' if False else f'(m128)((v4su)({x}) + (v4su)({y}))',
            f'(m128)__builtin_ia32_pslldi128((v4si)({x}), {r.randrange(34)})', f'(m128)__builtin_ia32_psrldi128((v4si)({x}), (int)(b & 31))',
            f'(m128)((v4si)({x}) >> {r.randrange(31)})', f'(m128)((v8hi)({x}) + (v8hi)({y}))', f'(m128)((v16qi)({x}) - (v16qi)({y}))',
            f'(m128)__builtin_shufflevector((m128i)({x}), (m128i)({y}), 1, 2)', f'(m128)(m128i){{a, b}}', f'(m128)__builtin_convertvector(__builtin_shufflevector({x}, {x}, 0, 1), d2)',
            f'__builtin_ia32_cvtpd2ps((m128d){{({x})[0], ({y})[3]}})', f'twice({x})', f'pick<{r.randrange(4)}>({x})', f'Reg{{{x}}}.v', f'op({x}, {y})',
            f'(a & 1 ? {x} : {y})', f'add4(1.5f, {x}, {y}, p, q, {x})'])
        return f'clean({made})' if made.startswith('(m128)') else made

    def vstmt(s):
        r = s.r
        v = s.vec
        i = r.randrange(4)
        return r.choice([f'p = {v()};', f'q = {v()};', f'p += {v()};', f'q *= {v()};', f'arr[{i % 3}] = {v()};', f'reg.v = {v()};', f'mixv({v()});',
                         f'p[{i}] = {s.small()};', f'mix((u64)(int)(p[{i}] > q[{(i + 1) % 4}]));', f'mix((unsigned)__builtin_ia32_movmskps({v()}));',
                         f'mix((unsigned)__builtin_ia32_pmovmskb128((v16qi)({v()})));', f'mix((unsigned)__builtin_ia32_ucomilt({v()}, {v()}));',
                         f'storeu(flat + {i}, {v()});', f'bits.f = {v()}; bits.w[{i}] ^= (unsigned)a; q = clean(bits.f);', f'keep = {v()}; mixv(keep);'])

    def function(s, i):
        r = s.r
        body = ['long l = (long)a; __int64 w = b; short sh = (short)a; char ch = (char)b; int cells[4] = {}; void* ptr = &cells[0]; long g = 5;',
                'm128 p = set4(1, 2, 3, 4), q = set1(-2.5f), arr[3] = {set1(1), set1(2), set1(3)}; Reg reg = {set1(4)}; float flat[8] = {1, 2, 3, 4, 5, 6, 7, 8}; Bits bits; bits.f = q;']
        for _ in range(r.randrange(6, 16)):
            st = r.choice([s.intrinsic, s.bits, s.vstmt, s.vstmt])()
            if r.random() < 0.15:
                st = f'for (int k = 0; k < {r.randrange(1, 4)}; ++k) {{ {st} }}'
            elif r.random() < 0.15:
                st = f'if (a & {1 << r.randrange(5)}) {{ {st} }} else {{ {s.vstmt()} }}'
            body.append(st)
        body.append('mix(l); mix(w); mix(sh); mix(ch); mix(g); mixv(p); mixv(q); mixv(reg.v); for (int k = 0; k < 3; ++k) mixv(arr[k]); for (int k = 0; k < 8; ++k) mixf(flat[k]);')
        return [f'void f{i}(__int64 a, __int64 b) {{'] + ['    ' + t for t in body] + ['}']


def case(seed, i):
    r = random.Random(seed * 1000 + i)
    g = Gen(r)
    lines = ['static m128 keep;', 'static __forceinline m128 clean(m128 v) { return (m128)((v4su)v & (v4su)(v == v)); }',
             'static __forceinline m128 first(m128 a, m128 b) { a[0] += b[0]; return a; }',
             'static __declspec(noinline) m128 twice(m128 v) { return v + v; }',
             'template <int N> m128 pick(m128 v) { return set1(v[N]); }',
             'struct Op { m128 k; m128 operator()(m128 a, m128 b) const { return a * k + b; } };',
             'static m128 __vectorcall add4(float s, m128 a, m128 b, m128 c, m128 d, m128 e) { return a * s + b - c + d * e; }',
             'static Op op = {set1(0.5f)};']
    count = r.randrange(1, 4)
    for k in range(count):
        lines += g.function(k)
    lines.append('int run() {')
    for k in range(count):
        lines.append(f'    f{k}({g.num()}LL, {g.num()}LL);')
    lines += ['    return (int)((h ^ (h >> 32)) & 0x7fffffff);', '}']
    return '\n'.join(lines)


seed, count = int(sys.argv[1]), int(sys.argv[2])
print(PRE, end='')
for i in range(count):
    print(f'%% s{seed}_{i}')
    print(case(seed, i))
