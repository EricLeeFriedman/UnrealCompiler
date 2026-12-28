# Random constant-initialized globals (aggregates, unions, bit-fields, pointers into other objects,
# virtual objects, member and function pointers, strings): each read at run time and compared with
# the same value built at run time, and with clang.
import random,subprocess,sys,concurrent.futures as cf
PRE='''typedef unsigned long long u64; typedef long long i64;
struct B1 { int a = 1; constexpr virtual int v() const { return a; } };
struct B2 { short b = 2; constexpr virtual int w() const { return b * 2; } };
struct D : B1, B2 { char c = 3; constexpr int v() const override { return a + c; } constexpr int w() const override { return b + c * 100; } };
struct VD : B2 { double z = 0.5; };
struct P { int x; double y; char z[5]; };
struct BF { int x : 3; unsigned y : 9; long long q : 37; bool f : 1; unsigned char : 0; short s : 4; };
union U { int i; float f; P p; unsigned char raw[24]; };
constexpr int add1(int x) { return x + 1; } constexpr int dbl(int x) { return x * 2; }
struct N { int k; const N* next; };
'''
def num(r): return r.choice(['0','1','-1','2','127','128','255','-128','32767','65535','100000','-2147483647','0x7fffffff',str(r.randint(-99999,99999))])
def fl(r): return r.choice(['0.0','-0.0','1.5','0.1','1e300','-1e-300','3.0f','(double)16777217','__builtin_inf()','(double)0xffffffffffffffffull',str(r.randint(-999,999)/8)])
def st(r): return r.choice(['""','"a"','"hello"','"a\\0b"','"\\xff\\x01"','"longer string here"'])
def prog(r):
    G=[]; H=[]   # declarations, hash lines
    n=r.randint(3,7); kinds=[]
    G.append(f'static constexpr int ints[8] = {{{", ".join(num(r) for _ in range(r.randint(0,8)))}}};')
    G.append(f'static constinit int mut[6] = {{{", ".join(num(r) for _ in range(r.randint(0,6)))}}};')
    G.append(f'static constexpr D d0{{}}; static D d1{{}}; static constexpr VD vd{{}};')
    H.append('for (int e : ints) mix((u64)e); for (int e : mut) mix((u64)e);')
    for i in range(n):
        k=r.randint(0,17); g=f'g{i}'
        if k==0:
            G.append(f'static constexpr P {g}[] = {{{{{num(r)}, {fl(r)}, "{r.choice(["ab","","xyzw"])}"}}, {{.y = {fl(r)}}}, {{{num(r)}}}}};')
            H.append(f'for (const P& e : {g}) {{ mix((u64)e.x); mix(__builtin_bit_cast(u64, e.y)); for (char c : e.z) mix((u64)c); }}')
        elif k==1:
            G.append(f'static constexpr BF {g}[2] = {{{{{r.randint(-4,3)}, {r.randint(0,511)}u, {r.randint(-10**9,10**9)}ll, true, {r.randint(-8,7)}}}, {{.q = -1, .s = -1}}}};')
            H.append(f'for (const BF& e : {g}) {{ mix((u64)e.x); mix(e.y); mix((u64)e.q); mix(e.f); mix((u64)e.s); }}')
        elif k==2:
            which=r.choice([f'{{.i = {num(r)}}}','{.f = 1.25f}',f'{{.p = {{{num(r)}, {fl(r)}, "q"}}}}','{.raw = {1, 2, 3}}','{}'])
            G.append(f'static constexpr U {g}[2] = {{{which}, {{.p = {{7}}}}}};')
            rd={'.i':f'mix((u64){g}[0].i);','.f':f'mix(__builtin_bit_cast(unsigned, {g}[0].f));','.p':f'mix((u64){g}[0].p.x); mix(__builtin_bit_cast(u64, {g}[0].p.y)); mix({g}[0].p.z[0]);','.ra':f'for (auto c : {g}[0].raw) mix(c);','}':f'mix((u64){g}[0].i);'}
            key='.i' if '.i' in which else '.f' if '.f' in which else '.p' if '.p' in which else '.ra' if '.raw' in which else '}'
            H.append(rd[key]+f' mix((u64){g}[1].p.x);')
        elif k==3:
            a=r.randint(0,7); b=r.randint(0,8)
            G.append(f'static constexpr const int* {g}[] = {{&ints[{a}], ints + {b}, nullptr, &ints[0] + {r.randint(0,7)}}};')
            H.append(f'for (const int* e : {g}) mix(e ? (u64)(e - ints) : 99u); mix((u64)*{g}[0]);')
        elif k==4:
            a=r.randint(0,5)
            G.append(f'static int* const {g}[] = {{&mut[{a}], mut + 6, &mut[{r.randint(0,5)}]}};')
            H.append(f'mix((u64)({g}[1] - {g}[0])); *{g}[2] += 1; mix((u64)*{g}[0]); *{g}[2] -= 1;')
        elif k==5:
            src=r.choice(['&d0','&d1','&vd'])
            if src=='&vd':
                G.append(f'static constexpr const B2* {g}[] = {{&vd, &d0, static_cast<const B2*>(&d1), nullptr}};')
                H.append(f'for (const B2* e : {g}) mix(e ? (u64)e->w() + e->b * 7 : 5u);')
            else:
                G.append(f'static constexpr const B1* {g}b = {src}; static constexpr const B2* {g} = {src};')
                H.append(f'mix((u64){g}b->v()); mix((u64){g}->w()); mix((u64){g}->b); mix((u64)static_cast<const D*>({g})->c);')
        elif k==6:
            G.append(f'static constexpr int (*{g}[])(int) = {{add1, &dbl, nullptr, +[](int x) {{ return x ^ {num(r)}; }}}};')
            H.append(f'for (auto e : {g}) mix(e ? (u64)e(21) : 3u);')
        elif k==7:
            G.append(f'static constexpr int P::* {g}a = &P::x; static constexpr int (B1::*{g}b)() const = &B1::v; static constexpr int (D::*{g}c)() const = &D::w; static constexpr short B2::* {g}d = &B2::b; static constexpr short D::* {g}e = &B2::b; static constexpr int (D::*{g}f)() const = &B2::w;')
            H.append(f'{{ P p{{{num(r)}}}; mix((u64)(p.*{g}a)); mix((u64)(d0.*{g}b)()); mix((u64)(d1.*{g}c)()); mix((u64)(vd.*{g}d)); mix((u64)(d0.*{g}e)); mix((u64)(d1.*{g}f)()); }}')
        elif k==8:
            a,b=st(r),st(r)
            G.append(f'static constexpr const char* {g}[] = {{{a}, {b} + 0, &{a}[0]}}; static constexpr char {g}c[{r.randint(20,30)}] = {a}; static const char* const {g}d = &{g}c[1];')
            H.append(f'for (const char* e : {g}) {{ for (const char* q = e; *q; ++q) mix((u64)*q); mix(0); }} for (char c : {g}c) mix((u64)c); mix((u64)({g}d - {g}c));')
        elif k==9:
            G.append(f'static constexpr N {g}[3] = {{{{{num(r)}, &{g}[1]}}, {{2, &{g}[2]}}, {{3, {r.choice(["nullptr",f"&{g}[0]"])}}}}};')
            H.append(f'{{ const N* e = {g}; for (int q = 0; e && q < 7; ++q, e = e->next) mix((u64)e->k); }}')
        elif k==10:
            G.append(f'struct {g}T {{ D d; int arr[3]; const int* self; const char* name; short B2::* m; }}; static constexpr {g}T {g}{{{{}}, {{{num(r)}, 2}}, &{g}.arr[{r.randint(0,2)}], "n", &B2::b}};')
            H.append(f'mix((u64){g}.d.v()); mix((u64){g}.d.w()); mix((u64)*{g}.self); mix((u64)({g}.self - {g}.arr)); mix((u64){g}.name[0]); mix((u64)({g}.d.*{g}.m));')
        elif k==11:
            G.append(f'static constexpr const int& {g}a = {num(r)}; static constexpr const P& {g}b = P{{{num(r)}, {fl(r)}, "r"}}; static constexpr const int& {g}c = ints[{r.randint(0,7)}]; static int& {g}d = mut[{r.randint(0,5)}]; static constexpr const D& {g}e = d0; static constexpr const B2& {g}f = d0;')
            H.append(f'mix((u64){g}a); mix((u64){g}b.x); mix(__builtin_bit_cast(u64, {g}b.y)); mix((u64){g}c); mix((u64){g}d); mix((u64){g}e.v()); mix((u64){g}f.w()); mix((u64){g}f.b); mix((u64)(&{g}c - ints));')
        elif k==12:
            G.append(f'struct {g}S {{ int m[3]; D d[2]; struct {{ P p; short q; }} in; }}; static constexpr {g}S {g}[2] = {{{{{{{num(r)}, 2, 3}}, {{}}, {{{{{num(r)}}}, 7}}}}, {{}}}}; static constexpr const int* {g}a = &{g}[{r.randint(0,1)}].m[{r.randint(0,2)}]; static constexpr const short* {g}b = &{g}[1].in.q; static constexpr const char* {g}c = &{g}[0].d[1].c; static constexpr const B2* {g}d = &{g}[1].d[{r.randint(0,1)}]; static constexpr const short* {g}e = &{g}[0].d[1].b; static constexpr const int* {g}f = &{g}[0].in.p.x; static constexpr const double* {g}g = &{g}[1].in.p.y;')
            H.append(f'mix((u64)*{g}a); mix((u64)*{g}b); mix((u64)*{g}c); mix((u64){g}d->w()); mix((u64)*{g}e); mix((u64)*{g}f); mix(__builtin_bit_cast(u64, *{g}g)); mix((u64)({g}a - &{g}[0].m[0]));')
        elif k==13:
            G.append(f'template <int K> static constexpr int {g}v[3] = {{K, K * 2, ints[K & 7]}}; template <class T> static constexpr T {g}t = T({num(r)}); struct {g}H {{ static constexpr int k = {num(r)}; static constexpr int tab[4] = {{k, 2, 3}}; static inline P p = {{5, 1.5, "in"}}; static constinit inline int* q = &mut[2]; }};')
            H.append(f'for (int e : {g}v<{r.randint(0,20)}>) mix((u64)e); mix((u64){g}t<short>); mix((u64){g}t<unsigned char>); mix((u64){g}H::k); for (int e : {g}H::tab) mix((u64)e); mix((u64){g}H::p.x); mix((u64){g}H::q[1]);')
        elif k==14:
            G.append(f'static constexpr int {g}m[2][3] = {{{{{num(r)}, 1}}, {{{num(r)}}}}}; static constexpr const int (*{g}row)[3] = &{g}m[1]; static constexpr const int* {g}el[] = {{{g}m[0], {g}m[1] + 2, &{g}m[1][{r.randint(0,2)}], *{g}m + 3}}; static constexpr const int (&{g}ref)[3] = {g}m[0];')
            H.append(f'mix((u64)(*{g}row)[0]); mix((u64){g}ref[1]); mix((u64){g}el[0][0]); mix((u64){g}el[2][0]); mix((u64)({g}el[1] - {g}m[1]));')
        elif k==15:
            G.append(f'static constexpr auto {g}l = [](int x) {{ return x * {r.randint(1,9)} + ints[1]; }}; static constexpr int (*{g}f)(int) = {g}l; static constexpr auto {g}c = [a = {num(r)}, b = {fl(r)}](int x) {{ return (int)((unsigned)a + x) + (b > 0); }}; static constexpr struct {{ int (*f)(int); int P::* m; const char* s; }} {g}t[] = {{{{add1, &P::x, "s1"}}, {{{g}l, nullptr, nullptr}}}};')
            H.append(f'mix((u64){g}f(3)); mix((u64){g}l(4)); mix((u64){g}c(5)); for (auto& e : {g}t) {{ mix((u64)e.f(10)); P p{{77}}; mix(e.m ? (u64)(p.*e.m) : 1u); mix(e.s ? (u64)e.s[1] : 2u); }}')
        elif k==16:
            G.append(f'union {g}U {{ const int* p; int (*f)(int); int P::* m; long long n; }}; static constexpr {g}U {g}[] = {{{{.p = &ints[2]}}, {{.f = dbl}}, {{.m = &P::x}}, {{.n = {num(r)}}}, {{}}}};')
            H.append(f'{{ P p{{9}}; mix((u64)*{g}[0].p); mix((u64){g}[1].f(8)); mix((u64)(p.*{g}[2].m)); mix((u64){g}[3].n); mix({g}[4].p == nullptr); }}')
        elif k==17:
            G.append(f'struct {g}V {{ int n; int data[4]; const int* begin; const int* end; constexpr {g}V(int k) : n(k & 3), data{{k, k + 1}}, begin(data), end(data + n) {{}} }}; static constexpr {g}V {g}{{{r.randint(0,99)}}}; static constexpr {g}V {g}a[2] = {{{r.randint(0,99)}, {r.randint(0,99)}}};')
            H.append(f'for (const int* e = {g}.begin; e != {g}.end; ++e) mix((u64)*e); for (auto& v : {g}a) {{ mix((u64)(v.end - v.begin)); for (const int* e = v.begin; e != v.end; ++e) mix((u64)*e); }}')
        else:
            G.append(f'static constexpr long double {g}a = {fl(r)}; static constexpr float {g}b[3] = {{(float){fl(r).replace("1e300","1e30")}, {num(r)}.f, 16777217}}; static constexpr __int64 {g}c = {num(r)}ll * 1000003ll; static constexpr bool {g}d[4] = {{1, 0, {num(r)} != 0}}; static constexpr wchar_t {g}e[6] = L"w\\xffff"; static constexpr char32_t {g}f[3] = U"z";'.replace('.f,','.0f,') if False else f'static constexpr float {g}b[3] = {{(float){num(r)}, -0.0f, 16777217}}; static constexpr i64 {g}c = {num(r)} * 1000003ll; static constexpr bool {g}d[4] = {{1, 0, {num(r)} != 0}}; static constexpr wchar_t {g}e[6] = L"w\\xffff"; static constexpr char32_t {g}f[3] = U"z"; static constexpr double {g}g[4] = {{{fl(r)}, {fl(r)}}};')
            H.append(f'for (float e : {g}b) mix(__builtin_bit_cast(unsigned, e)); mix((u64){g}c); for (bool e : {g}d) mix(e); for (auto e : {g}e) mix(e); for (auto e : {g}f) mix(e); for (double e : {g}g) mix(__builtin_bit_cast(u64, e));')
    body='\n  '.join(H)
    return '\n'.join(G)+f'''
int run() {{
  u64 h = 1469598103934665603ull;
  auto mix = [&h](u64 x) {{ h = (h ^ x) * 1099511628211ull; }};
  {body}
  return (int)(h >> 9);
}}'''
def one(seed):
    r=random.Random(seed)
    for t in range(30):
        p=prog(r)
        if subprocess.run(["clang++","-std=c++20","-fsyntax-only","-w","--target=x86_64-pc-windows-msvc","-xc++","-"],input=(PRE+p).encode(),capture_output=True).returncode==0: return p
if __name__=='__main__':
    random.seed(int(sys.argv[1])); N=int(sys.argv[2])
    print(PRE)
    with cf.ThreadPoolExecutor(4) as ex:
        for i,p in enumerate(ex.map(one,[random.random() for _ in range(N)])):
            if p: print(f"%% s{i}\n{p}")
