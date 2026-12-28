# Random constexpr functions, each computed once as a constant and once at run time: run() returns a
# hash of the run-time answer if the two agree, and -1 if not. Compared
# with clang.
import random,subprocess,sys,concurrent.futures as cf

INTS=['signed char','unsigned char','char','short','unsigned short','int','unsigned','long','unsigned long',
      'long long','unsigned long long','char8_t','char16_t','char32_t','wchar_t','bool']
NARROW=['signed char','unsigned char','char','short','unsigned short']
PRE='''typedef unsigned long long u64; typedef long long i64;
struct S { int a; short b; unsigned char c; i64 d; int arr[3]; };
struct BF { int x : 5; unsigned y : 7; signed char z : 3; long long w : 40; unsigned u : 32; bool flag : 1; };
union U { int i; short s; u64 u; double d; char c[8]; };
struct Base { int k = 3; constexpr virtual int f(int x) const { return (int)((unsigned)x + (unsigned)k); } constexpr virtual ~Base() = default; constexpr int g() const { return f(k); } };
struct Der : Base { int m = 9; constexpr int f(int x) const override { return (int)((unsigned)x * (unsigned)m); } };
struct Other { int o = 4; constexpr virtual int h() const { return o; } };
struct Two : Other, Base { int t = 2; constexpr int f(int x) const override { return x ^ t; } constexpr int h() const override { return o + t; } };
struct M { int v; short w; constexpr int get(int y) const { return (int)((unsigned)v + (unsigned)y); } constexpr int put(int y) { v = y; return w; } };
constexpr u64 rec(u64 x, int n) { return n <= 0 ? x : rec(x * 31 + n, n - 1); }
struct Log { int* p; int id; constexpr Log(int* q, int i) : p(q), id(i) { *p = (int)((unsigned)*p * 31u + (unsigned)i); } constexpr Log(const Log& o) : p(o.p), id(o.id + 1) { *p = (int)((unsigned)*p * 37u + (unsigned)id); } constexpr ~Log() { *p = (int)((unsigned)*p * 41u + (unsigned)id); } };
struct R { int a[4] = {1, 2}; char s[6] = "ab"; double d = 0.25; unsigned char g[2][3] = {{1, 2, 3}, {4}}; union { int ui; short us; }; };
constexpr R mk(int x) { R r{}; r.a[(unsigned)x % 4] = x; r.s[(unsigned)x % 5] = (char)x; r.g[x & 1][(unsigned)x % 3] += (unsigned char)x; r.us = (short)x; r.d += x % 100; return r; }
template <class... T> constexpr u64 folds(T... a) { u64 h = 17; ((h = h * 33 + (u64)a), ...); return h + (0 + ... + (u64)(sizeof(a))); }
template <int N> constexpr int depthf(int x) { if constexpr (N > 0) return depthf<N - 1>((int)((unsigned)x * 3u + N)); else return x; }
struct Ctr { int n; constexpr Ctr(int v) : n(v) {} constexpr Ctr operator+(Ctr o) const { return {(int)((unsigned)n + (unsigned)o.n)}; } constexpr Ctr& operator++() { n = (int)((unsigned)n + 1u); return *this; } constexpr Ctr operator++(int) { Ctr t = *this; ++*this; return t; } constexpr explicit operator bool() const { return n & 1; } constexpr bool operator==(const Ctr&) const = default; };
constexpr int thru(const int& x) { return x; }
struct Agg { int a; int b = a + 1; struct In { short c; char d[3]; } in = {(short)7, {1, 2}}; int e[2] = {b, a}; };
struct Fl { float f; double d; int i; constexpr bool operator==(const Fl&) const = default; };
enum class E : unsigned char { a = 1, b = 200 };
constexpr E flip(E e) { return e == E::a ? E::b : E::a; }
struct W { int buf[6] = {}; int* head = buf; constexpr void push(int v) { *head++ = v; if (head == buf + 6) head = buf; } };
constexpr int by_ref(int (&a)[8], int i) { int& x = a[i & 7]; int&& y = x + 1; x += y % 13; return (int)(&x - a); }
template <auto V> constexpr auto konst() { return V; }
constexpr int sw(int x) { switch (x) { case 0: return 1; case 1 ... 5: return 2; case 100: { int t = x * 2; return t; } default: break; } return -x % 7; }

constexpr Ctr make_ctr(int v) { Ctr c{v}; return c; }
'''

class G:
    def __init__(s,r): s.r=r; s.vars=[]; s.depth=0; s.loop=0; s.nlam=0; s.tmp=0
    def ch(s,x): return s.r.choice(x)
    def lit(s):
        r=s.r
        return r.choice(['0','1','2','3','7','8','15','31','32','63','127','128','255','256','-1','-128','32767','-32768','65535','2147483647','(-2147483647-1)','4294967295u','0x7fffffffffffffffll','0xffffffffffffffffull',"'a'","'\\xff'",'true',"u'\\xffff'","L'x'","U'\\x10ffff'",str(r.randint(-1000,1000))])
    def atom(s):
        r=s.r; x=r.random()
        if x<.45 and s.vars: return s.ch(s.vars)[0]
        if x<.55: return f'arr[({s.atom()}) & 7]'
        if x<.6: return s.ch(['st.a','st.b','st.c','st.d','st.arr[1]','bf.x','bf.y','bf.z','bf.w','bf.u','bf.flag','m.v','m.w','*p','p[0]','(p - arr)'])
        return s.lit()
    def expr(s,d=0):
        r=s.r
        if d>2 or r.random()<.3: return s.atom()
        a=lambda: s.expr(d+1); x=r.randint(0,17)
        if x<4: return f'((u64)({a()}) {s.ch(["+","-","*","&","|","^"])} (u64)({a()}))'
        if x==4: return f'({a()} {s.ch(["==","!=","<",">","<=",">="])} ({s.ch(INTS[:11])}){a()})' if False else f'((i64)({a()}) {s.ch(["==","!=","<",">","<=",">="])} (i64)({a()}))'
        if x==5: return f'(({s.ch(INTS)})({a()}))'
        if x==6: return f'(({a()}) ? ({a()}) : ({a()}))'
        if x==7:
            t=s.ch(['int','unsigned','long long','u64','long','unsigned long'])
            w='63' if t in('long long','u64') else '31'
            return f'(({t})({a()}) {s.ch([">>","<<"])} (({a()}) & {w}))'
        if x==8: return f'((int)(({a()}) & 0xfffff) {s.ch(["/","%"])} (int)((({a()}) & 0xff) + 1))'
        if x==9: return f'((i64)(({a()}) & 0xfffff) {s.ch(["/","%"])} -(i64)((({a()}) & 0xff) + 2))'
        if x==10: return f'(~({s.ch(NARROW+["unsigned","u64","int","i64"])})({a()}))'
        if x==11: return f'(!({a()}) {s.ch(["&&","||"])} ({a()}))'
        if x==12: return f'(({s.ch(NARROW)})({a()}) {s.ch(["+","-","*","<<",">>","<",">","=="])} (({a()}) & 7))' 
        if x==13: return f'(u64)(d0 {s.ch(["<",">","==","!="])} (double)(i64)({a()}))'
        if x==14: return f'clampd({s.fexpr(d+1)})'
        if x==15: return f'rec((u64)({a()}), (int)(({a()}) & 5))'
        if x==16 and s.nlam: return f'lam{r.randrange(s.nlam)}((int)({a()}))'
        return f'(({a()}) <=> ({a()}), 1)' if False else f'((unsigned)({a()}) {s.ch(["/","%"])} ((unsigned)({a()}) | 1u))'
    def fexpr(s,d=0):
        r=s.r
        if d>2 or r.random()<.35: return s.ch(['d0','d1','(double)f0','1.5','-0.0','0.1','1e10','3.0f','(double)(float)0.1','(double)(int)(arr[1])','(double)(u64)(st.d)','(float)(i64)(st.d)','(double)0xffffffffffffffffull','(float)16777217'])
        a=lambda: s.fexpr(d+1); x=r.randint(0,5)
        if x<3: return f'({a()} {s.ch(["+","-","*"])} {a()})'
        if x==3: return f'({a()} / nz({a()}))'
        if x==4: return f'(double)(float)({a()})'
        return f'(double)({s.expr(d+1)})'
    def lval(s):
        r=s.r; x=r.random()
        if x<.5 and s.vars:
            v=s.ch(s.vars); return v
        if x<.65: return (f'arr[({s.atom()}) & 7]','int')
        if x<.85: return s.ch([('st.a','int'),('st.b','short'),('st.c','unsigned char'),('st.d','i64'),('st.arr[2]','int'),('m.v','int'),('m.w','short')])
        if x<.93: return s.ch([('bf.x','int'),('bf.y','unsigned'),('bf.z','signed char'),('bf.w','i64'),('bf.u','unsigned'),('bf.flag','bool')])
        return s.ch([('*p','int'),('p[0]','int'),('ref','int')])
    def stmt(s):
        r=s.r; x=r.randint(0,29); s.depth+=1
        try:
            if x>=20:
                y=r.randint(0,12)
                if y==7: return f'{{ Agg ag{{(int)(({s.expr()}) & 0xfff)}}; Agg ag2{{.a = (int)({s.expr()}) & 255, .in = {{.c = (short)({s.expr()})}}}}; arr[0] ^= ag.b + ag.in.c + ag.in.d[1] + ag.e[1] + ag2.e[0] + ag2.in.c + ag2.in.d[0]; }}'
                if y==8: return f'{{ Fl a{{(float)(({s.expr()}) & 0xffffff), {s.fexpr()}, (int)({s.expr()})}}; Fl b = a; b.f += (({s.expr()}) & 1); arr[1] += (a == b) * 3 + (a != b); d1 = clampf(b.f / 3.0f + b.d); }}'
                if y==9: return f'{{ E e = ({s.expr()}) & 1 ? E::a : E::b; e = flip(e); W w; for (int q = 0; q < (int)(({s.expr()}) & 15); ++q) w.push(q + (int)(unsigned char)e); arr[2] += (int)e + w.buf[0] + w.buf[5] + (int)(w.head - w.buf); }}'
                if y==10: return f'arr[3] += by_ref(arr, (int)({s.expr()})) + konst<{r.randint(-5,500)}>() + konst<(short)-3>() + sw((int)(({s.expr()}) % 120));'
                if y==11: return f'{{ int cnt = 0; do {{ if (++cnt == 3) continue; {s.stmt()} }} while (cnt < (int)(({s.expr()}) & 3) + 2); if (int q = (int)({s.expr()}); q > 0) arr[4] ^= q; else arr[5] ^= q; }}'
                if y==12: return f'{{ int pick = (int)(({s.expr()}) & 1); int lhs = 1, rhs = 2; int& t = pick ? lhs : rhs; t += (int)({s.expr()}) & 63; (pick ? rhs : lhs) *= 5; int* pp[3] = {{&lhs, &rhs, nullptr}}; int** d = pp; while (*d) {{ arr[6] = (int)((unsigned)arr[6] * 3u + **d); ++d; }} arr[7] += (int)(d - pp) + (pp[0] != pp[1]) + (pp[2] == nullptr); }}'
                if y==0:
                    s.tmp+=1; i=f'i{s.tmp}'
                    return f'{{ Log l1(&logv, (int)(({s.expr()}) & 100)); for (int {i} = 0; {i} < {r.randint(1,4)}; ++{i}) {{ Log l2(&logv, {i}); if (({s.expr()}) & 1) continue; if (({s.expr()}) & 2) break; Log l3 = l2; {s.stmt()} }} }}'
                if y==1: return f'{{ R rr = mk((int)(({s.expr()}) & 0xffff)); R r2 = rr; const R& r3 = mk({r.randint(0,99)}); arr[0] += r2.a[3] + r2.s[(unsigned)({s.expr()}) % 6] + r2.g[1][1] + r2.us + (int)rr.d + r3.a[0]; for (char ch : rr.s) arr[1] = (int)((unsigned)arr[1] * 7u + ch); auto [q0, q1, q2, q3] = rr.a; arr[2] ^= q0 + q3; }}'
                if y==2: return f'mix0 ^= folds((signed char)({s.expr()}), (i64)({s.expr()}), (char16_t)({s.expr()}), {s.fexpr()} > 0);'
                if y==3: return f'arr[3] ^= depthf<{r.randint(0,5)}>((int)({s.expr()}));'
                if y==4: return f'{{ Ctr c((int)({s.expr()})), e((int)({s.expr()})); Ctr g = c++ + ++e; if (g) arr[4] ^= g.n; arr[5] += (c == e) + (g != c) + make_ctr((int)({s.expr()})).n % 100; arr[6] ^= thru((int)({s.expr()})) + thru(c.n); }}'
                if y==5: return f'{{ char16_t w[] = u"wide\\xffff!"; wchar_t x2[5] = L"ab"; unsigned k = (unsigned)({s.expr()}) % 5; w[k] ^= (char16_t)({s.expr()}); x2[k] += (wchar_t)k; const char16_t* e = w + k; arr[7] += *e + x2[4] + (int)(e - w) + (e < w + 3) + (int)sizeof(w); }}'
                return f'{{ int grid[3][4] = {{{{1}}, {{(int)({s.expr()}), 2}}}}; int (*row)[4] = grid + (unsigned)({s.expr()}) % 3; (*row)[(unsigned)({s.expr()}) % 4] ^= 9; int* first = &grid[0][0]; for (auto& g : grid) for (int& e : g) e += (int)(&e - g); arr[0] ^= grid[2][3] + (*row)[1] + (int)(row - grid) + *first; }}'
            if x<5 or s.depth>3:
                n,t=s.lval(); return f'{n} = ({t})({s.expr()});'
            if x==5:
                n,t=s.lval()
                if t=='bool' or n.startswith('bf.'): return f'{n} = ({t})({s.expr()});'
                if t in NARROW: return s.ch([f'{n} {s.ch(["+=","-=","*=","&=","|=","^="])} ({t})({s.expr()});',f'{n} {s.ch([">>=","<<="])} ({s.expr()}) & 7;',f'++{n};',f'{n}--;',f'{n} += {s.fexpr()} > 0 ? 1 : 2;'])
                if t.startswith('unsigned') or t in('u64','char32_t'):
                    if t in('char32_t',): return f'{n} ^= (unsigned)({s.expr()});'
                    return s.ch([f'{n} {s.ch(["+=","-=","*=","&=","|=","^="])} ({t})({s.expr()});',f'{n} {s.ch([">>=","<<="])} ({s.expr()}) & 31;',f'{n}++;',f'--{n};'])
                return f'{n} {s.ch(["&=","|=","^="])} ({t})({s.expr()});'
            if x==6: return f'if ({s.expr()}) {{ {s.stmt()} }} else {{ {s.stmt()} }}'
            if x==7:
                s.tmp+=1; i=f'i{s.tmp}'
                return f'for (int {i} = 0; {i} < {r.randint(1,5)}; ++{i}) {{ {s.stmt()} if (({s.expr()}) == {i}) {s.ch(["break","continue"])}; {s.stmt()} }}'
            if x==8:
                return f'switch ((int)(({s.expr()}) & 3)) {{ case 0: {s.stmt()} break; case 1: {s.stmt()} [[fallthrough]]; case 2: {{ {s.stmt()} break; }} default: {s.stmt()} }}'
            if x==9: return f'p = arr + (({s.expr()}) & 7);'
            if x==10: return f'{{ int* q = &arr[({s.expr()}) & 7]; int* e = arr + 8; while (q != e) {{ *q ^= (int)({s.expr()}); q += {r.randint(1,3)}; if (q > e - 1) break; }} }}'
            if x==11:
                k=r.randint(1,6); t=s.ch(['int','short','u64','unsigned char'])
                return f'{{ {t}* h = new {t}[{k}]{{{", ".join("("+t+")("+s.expr(2)+")" for _ in range(r.randint(0,k)))}}}; {t} acc = 0; for (int q = 0; q < {k}; ++q) {{ h[q] = ({t})(h[q] + ({t})q); acc ^= h[({k-1} - q)]; }} delete[] h; arr[0] ^= (int)acc; }}'
            if x==12:
                return f'{{ Base b; Der de; Two tw; b.k = (int)(({s.expr()}) & 100); Base* bp[3] = {{&b, &de, &tw}}; Base* c = bp[(unsigned)({s.expr()}) % 3]; arr[1] ^= c->f((int)({s.expr()})) + c->g(); Other* o = &tw; arr[2] += o->h(); arr[3] += static_cast<Two*>(o)->f(3); }}'
            if x==13:
                return f'{{ Base* hb = ({s.expr()}) & 1 ? static_cast<Base*>(new Der) : static_cast<Base*>(new Two); arr[5] ^= hb->f((int)({s.expr()})); delete hb; }}'
            if x==14:
                return f'{{ U un{{.i = (int)({s.expr()})}}; arr[6] ^= un.i; un.u = (u64)({s.expr()}); arr[6] += (int)un.u; un.s = (short)({s.expr()}); arr[6] += un.s; un.d = {s.fexpr()}; d1 = un.d; }}'
            if x==15:
                lit=s.ch(['"hello"','"\\xff\\x80 z"','"a\\0b"','""','"constexpr strings"'])
                return f'{{ const char* t = {lit}; unsigned len = 0; while (t[len]) {{ arr[len & 7] += t[len]; ++len; }} arr[7] += (int)len + (int)sizeof({lit}) + {lit}[0]; }}'
            if x==16:
                return f'{{ int M::* f = ({s.expr()}) & 1 ? &M::v : nullptr; short M::* g = &M::w; int (M::*mf)(int) const = &M::get; int (M::*mp)(int) = &M::put; if (f) m.*f += 0, arr[1] ^= m.*f; arr[2] ^= m.*g + (m.*mf)((int)({s.expr()})); if (({s.expr()}) & 1) arr[3] ^= (m.*mp)((int)({s.expr()})); }}'
            if x==17: return f'{s.ch(["d0","d1"])} = clampf({s.fexpr()});' if r.random()<.7 else f'f0 = (float)clampf({s.fexpr()});'
            if x==18: return f'{{ S t = st; t.arr[(unsigned)({s.expr()}) % 3] = (int)({s.expr()}); auto [a, b, c, dd, e] = t; e[0] += c; st.arr[0] = e[0] ^ e[1] ^ e[2]; st.d ^= (i64)b + a + dd; }}'
            if x==19: return f'{{ S many[2] = {{st, {{(int)({s.expr()}), 2}}}}; S* sp = many + (({s.expr()}) & 1); int S::* pm = &S::a; arr[4] ^= sp->*pm; many[0] = many[1]; arr[4] += many[0].arr[2] + (int)(sp - many); for (int& e : many[1].arr) e += (int)({s.expr()}) & 15; for (int e : many[1].arr) arr[5] ^= e; }}'
            return ';'
        finally: s.depth-=1

def prog(r):
    g=G(r); L=[]
    for i in range(r.randint(4,8)):
        t=r.choice(INTS+['u64','i64']); g.vars.append((f'v{i}',t)); L.append(f'{t} v{i} = ({t})(seed * {r.randint(1,100000)} + {g.lit()} % 100);')
    L+=['int arr[8] = {1, -2, 3, (int)seed, 5, -6, 7, 8};','int* p = arr + (seed & 3);','int& ref = arr[(seed >> 1) & 7];',
        'S st{(int)seed, -3, 200, -5000000000ll, {1, 2}};','BF bf{};','M m{(int)seed, 4};','double d0 = seed * 0.5; double d1 = 1.0 / 3; float f0 = seed / 7.0f;','int logv = 0; u64 mix0 = 0;']
    lams=[]
    for i in range(r.randint(0,2)):
        cap=r.choice(['&','=','&, v0','=, &arr',f'w = v0 + 0u, &ref','this_ = 0, &st, seed'])
        mut=' mutable' if r.random()<.5 else ''
        param=r.choice(['int z','auto z','const int& z'])
        if cap.startswith('this_'): body='return (int)((unsigned)z + (unsigned)st.a + (unsigned)seed + this_);'
        elif cap=='&': body='return (int)((unsigned)arr[z & 7] ^ (unsigned)z);'
        else: body=f'return (int)((unsigned)z ^ (unsigned)v0 ^ (unsigned)arr[2]);'
        lams.append(f'auto lam{i} = [{cap}]({param}){mut} {{ {body} }};')
    L+=lams; g.nlam=len(lams)
    for i in range(r.randint(4,10)): L.append(g.stmt())
    h=['u64 h = 1469598103934665603ull;','auto mix = [&h](u64 x) { h = (h ^ x) * 1099511628211ull; };']
    for n,t in g.vars: h.append(f'mix((u64){n});')
    h+=['for (int e : arr) mix((u64)e);','mix((u64)(p - arr));','mix((u64)st.a); mix((u64)st.b); mix(st.c); mix((u64)st.d); for (int e : st.arr) mix((u64)e);',
        'mix((u64)bf.x); mix(bf.y); mix((u64)bf.z); mix((u64)bf.w); mix(bf.u); mix(bf.flag);','mix((u64)m.v); mix((u64)m.w);',
        'mix(__builtin_bit_cast(u64, d0)); mix(__builtin_bit_cast(u64, d1)); mix(__builtin_bit_cast(unsigned, f0));','mix((u64)logv); mix(mix0);','return h;']
    body='\n  '.join(L+h); k=r.randint(2,100000)
    return f'''static constexpr double nz(double x) {{ return x > 1e-6 || x < -1e-6 ? x : 1.0; }}
static constexpr double clampf(double x) {{ return x > -1e15 && x < 1e15 ? x : 2.5; }}
static constexpr u64 clampd(double x) {{ return x > -1e15 && x < 1e15 ? (u64)(i64)x : 7u; }}
static constexpr u64 f(unsigned seed) {{
  {body}
}}
int run() {{
  constexpr u64 k0 = f(1); constexpr u64 k1 = f({k}u);
  volatile unsigned s0 = 1, s1 = {k}u;
  u64 r0 = f(s0); if (k1 != f(s1)) return -3;
  constexpr u64 other = f(77u); volatile unsigned s2 = 77; u64 r2 = f(s2);
  if (k0 != r0) return -1;
  if (other != r2) return -2;
  return (int)((r0 ^ (r2 * 31) ^ (k1 * 961)) >> 7);
}}'''

def one(seed):
    r=random.Random(seed)
    for t in range(30):
        p=prog(r)
        if subprocess.run(["clang++","-std=c++20","-fsyntax-only","-w","--target=x86_64-pc-windows-msvc","-fconstexpr-steps=2000000","-xc++","-"],input=(PRE+p).encode(),capture_output=True).returncode==0: return p
if __name__=='__main__':
    random.seed(int(sys.argv[1])); N=int(sys.argv[2])
    print(PRE)
    with cf.ThreadPoolExecutor(4) as ex:
        for i,p in enumerate(ex.map(one,[random.random() for _ in range(N)])):
            if p: print(f"%% s{i}\n{p}")
