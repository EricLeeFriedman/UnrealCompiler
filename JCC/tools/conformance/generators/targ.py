# Random class-type, pointer, reference and auto template arguments: run() hashes what each specialization
# gives and which of them are one type.
import random,subprocess,sys,concurrent.futures as cf
PRE='''typedef unsigned long long u64; typedef long long i64;
struct S { int a; int b[3]; short c; struct { int x; int y[2]; } in; };
struct K { int v; char c; double d; int arr[3]; const int* p; };
struct W { int x; int y = 7; constexpr W(int a) : x(a), y(a + 1) {} constexpr W(int a, int b) : x(a), y(b) {} };
template <int N> struct Str { char s[N]; constexpr Str(const char (&t)[N]) { for (int i = 0; i < N; ++i) s[i] = t[i]; } constexpr int len() const { return N - 1; } };
union U { int i; float f; constexpr U(int v) : i(v) {} constexpr U(float v) : f(v) {} };
enum class E : short { a = 1, b = 30000, c = -5 };
struct Base { int b0 = 1; int b1 = 2; int m() const { return b0 + 40; } virtual int v() const { return 5; } };
struct Pad { int pad = 9; };
struct Der : Pad, Base { int d0 = 3; int arr[2] = {4, 5}; int m2() const { return d0 * 2; } int v() const override { return 6 + d0; } int operator-() const { return 11; } operator int() const { return 12; } };
int gi[6] = {10, 11, 12, 13, 14, 15}; int g2[2][3] = {{1,2,3},{4,5,6}}; S gs{1, {2, 3, 4}, 5, {6, {7, 8}}}; S gsa[2] = {{11, {12, 13, 14}, 15, {16, {17, 18}}}, {21}}; Der gd; int gx = 50, gy = 60;
int f0(int x) { return x + 1; } int f1(int x) { return x * 3; } int ov(int x) { return x + 100; } int ov(long x) { return 200; }
template <class T> T tf(T x) { return x + T(7); }
template <class A, class B> constexpr bool same = false; template <class A> constexpr bool same<A, A> = true;
template <auto V> struct Tag { static constexpr auto value = V; };
'''
PTRS=['&gx','&gy','gi','gi + 2','&gi[3]','&gi[0] + 5','&g2[1][2]','g2[1]','&gs.a','&gs.b[1]','gs.b','&gs.c','&gs.in.x','&gs.in.y[1]','&gsa[1].a','&gsa[0].b[2]','&gsa[0].in.y[0]','&gd.b1','&gd.d0','&gd.arr[1]','nullptr','(int*)nullptr']
REFS=['gx','gi[2]','gi[0]','g2[0][1]','gs.a','gs.b[2]','gs.in.x','gs.in.y[0]','gsa[1].a','gsa[0].b[0]','gd.b0','gd.d0','gd.arr[0]','*(gi + 4)']
FNS=['f0','&f1','f0','ov','tf<int>','&tf<int>','+[](int x) { return x - 2; }','[](int x) { return x * x; }']
def lit(r): return str(r.choice([0,1,2,7,-1,100,32767,-32768,65535,r.randint(-999,999)]))
def chunk(r,i):
    k=r.randint(0,17); n=f't{i}'
    T=[]; U=[]
    if k==0:
        a,b=r.choice(PTRS),r.choice(PTRS)
        T.append(f'template <int* P> struct {n}P {{ static int get() {{ return P ? *P : -3; }} }};')
        U.append(f'mix({n}P<{a}>::get()); mix({n}P<{b}>::get()); mix(same<{n}P<{a}>, {n}P<{b}>>);')
    elif k==1:
        a,b=r.choice(REFS),r.choice(REFS)
        T.append(f'template <int& R> int {n}r() {{ R += 1; int v = R; R -= 1; return v; }} template <int& R> struct {n}R {{}};')
        U.append(f'mix({n}r<{a}>()); mix({n}r<{b}>()); mix(same<{n}R<{a}>, {n}R<{b}>>);')
    elif k==2:
        a,b=r.choice(PTRS[:-2]),r.choice(PTRS)
        T.append(f'template <auto P> int {n}a() {{ if constexpr (__is_same(decltype(P), decltype(nullptr))) return -4; else {{ return P ? (int)*P : -5; }} }}')
        U.append(f'mix({n}a<{a}>()); mix({n}a<{b}>()); mix(same<Tag<{a}>, Tag<{b}>>);')
    elif k==3:
        ms=['&Der::d0','&Der::b0','&Der::b1','&Base::b0','&Base::b1','&Pad::pad','nullptr']
        a,b=r.choice(ms),r.choice(ms)
        T.append(f'template <int Der::*M> int {n}m() {{ return M ? gd.*M : -6; }} template <auto M> int {n}am() {{ if constexpr (__is_same(decltype(M), decltype(nullptr))) return -7; else return gd.*M; }}')
        da=[x for x in ['&Der::d0','nullptr','&Der::arr' ] if x!='&Der::arr']
        U.append(f'mix({n}m<{r.choice(da)}>()); mix({n}am<{a}>()); mix({n}am<{b}>()); mix(same<Tag<{a}>, Tag<{b}>>);')
    elif k==4:
        fs=['&Der::m','&Der::m2','&Der::v','&Base::m','&Base::v','&Der::operator-','&Der::operator int']
        a,b=r.choice(fs),r.choice(fs)
        T.append(f'template <auto F> int {n}f() {{ return (gd.*F)(); }} template <int (Der::*F)() const> int {n}g() {{ return F ? (gd.*F)() : -8; }}')
        q=r.choice(['&Der::m2','&Der::v','&Der::operator-','&Der::operator int','nullptr'])
        U.append(f'mix({n}f<{a} >()); mix({n}f<{b} >()); mix({n}g<{q} >()); mix(same<Tag<{a} >, Tag<{b} >>);')
    elif k==5:
        fs=r.choice(['&Der::m2','&Base::m','&Base::v','&Der::v'])
        cls='Base' if 'Base' in fs else 'Der'
        T.append(f'constexpr int ({cls}::*{n}c)() const = {fs}; constexpr auto {n}d = {fs}; constexpr int (Der::*{n}e)() const = {fs}; template <int (Der::*F)() const> int {n}h() {{ return (gd.*F)(); }} template <auto F> int {n}i() {{ return (gd.*F)(); }}')
        U.append(f'mix({n}h<{n}e>()); mix({n}i<{n}c>()); mix({n}i<{n}d>()); mix(same<Tag<{n}c>, Tag<{fs}>>);')
    elif k==6:
        a=f'{{{lit(r)}, \'{r.choice("abz")}\', {r.choice(["0.5","-0.0","1e10","3.25"])}, {{{lit(r)}, 2}}, nullptr}}'
        b=r.choice([a,f'{{{lit(r)}}}','{}'])
        T.append(f'template <K V> struct {n}K {{ static u64 get() {{ return (u64)V.v * 3 + (u64)V.c + __builtin_bit_cast(u64, V.d) + (u64)(V.arr[0] + V.arr[1] * 5 + V.arr[2]) + (V.p ? (u64)*V.p : 17u); }} }};')
        U.append(f'mix({n}K<K{a}>::get()); mix({n}K<{b}>::get()); mix(same<{n}K<K{a}>, {n}K<{b}>>); mix(same<Tag<K{a}>, Tag<K{b}>>);')
    elif k==7:
        a,b=lit(r),r.choice([lit(r),f'W({lit(r)}, 3)'])
        T.append(f'template <W V = 5> struct {n}W {{ static constexpr int get() {{ return V.x * 31 + V.y; }} }};')
        U.append(f'mix({n}W<{a}>::get()); mix({n}W<{b}>::get()); mix({n}W<>::get()); mix(same<{n}W<{a}>, {n}W<W({a})>>);')
    elif k==8:
        ss=['"ab"','""','"a\\0b"','"\\xff"','"abc"','"ab"']
        a,b=r.choice(ss),r.choice(ss)
        T.append(f'template <Str V> u64 {n}s() {{ u64 h = V.len(); for (char c : V.s) h = h * 131 + (u64)c; return h; }} template <Str V> struct {n}S {{}};')
        U.append(f'mix({n}s<{a}>()); mix({n}s<{b}>()); mix(same<{n}S<{a}>, {n}S<{b}>>);')
    elif k==9:
        a,b=r.choice(FNS),r.choice(FNS)
        T.append(f'template <int (*F)(int)> int {n}c() {{ return F(5); }} template <auto F> int {n}d() {{ return F(6); }}')
        fa=a; 
        da=r.choice(['f0','&f1','tf<int>','&tf<int>','+[](int x) { return x - 2; }','[](int x) { return x * x; }'])
        U.append(f'mix({n}c<{a}>()); mix({n}c<{b}>()); mix({n}d<{da}>());')
    elif k==10:
        vals=['1','1u','1l','1ll',"'a'",'true','E::b','E::c','(short)-1','(unsigned char)200',"u8'x'","L'y'",'1.5f','1.5','-0.0','nullptr','(signed char)-1','sizeof(S)','~0ull']
        a,b=r.choice(vals),r.choice(vals)
        T.append(f'template <auto V> u64 {n}v() {{ if constexpr (__is_same(decltype(V), decltype(nullptr))) return 3; else if constexpr (sizeof(V) == 8 && __is_same(decltype(V), double)) return __builtin_bit_cast(u64, V); else return (u64)(i64)V * 7 + sizeof(V); }}')
        U.append(f'mix({n}v<{a}>()); mix({n}v<{b}>()); mix(same<Tag<{a}>, Tag<{b}>>);')
    elif k==11:
        a,b=r.choice(['gs.b','gsa[1].b','g2[0]','g2[1]']),r.choice(['gs.b','g2[1]','gsa[0].b'])
        T.append(f'template <int (&A)[3]> int {n}ar() {{ int s = 0; for (int e : A) s = s * 7 + e; return s + (int)sizeof(A); }} template <auto& R> int {n}au() {{ return (int)sizeof(R) * 100 + R[1]; }} template <int (*P)[3]> int {n}pa() {{ return (*P)[2]; }}')
        U.append(f'mix({n}ar<{a}>()); mix({n}au<{b}>()); mix({n}pa<&{a}>()); mix(same<Tag<&{a}>, Tag<&{b}>>);')
    elif k==12:
        a,b=r.choice(PTRS),r.choice(REFS)
        T.append(f'template <int* P> struct {n}I {{ static int get() {{ return P ? *P : -9; }} }}; template <int* P> struct {n}O {{ static int get() {{ return {n}I<P>::get() * 2; }} }}; template <int& R> struct {n}O2 {{ static int get() {{ return {n}I<&R>::get() + {n}O<&R>::get(); }} }};')
        U.append(f'mix({n}O<{a}>::get()); mix({n}O2<{b}>::get()); mix(same<{n}I<&{b}>, {n}I<{a}>>);')
    elif k==13:
        a=r.choice(['&gx','&gy','gi','&gi[2]','&gs.a','nullptr'])
        b=r.choice(['&gx','&gy','gi + 2','&gs.b[1]'])
        T.append(f'template <class Tp, Tp V> struct {n}G {{ static constexpr int w = 1; }}; template <int* V> struct {n}G<int*, V> {{ static constexpr int w = 2; }}; template <> struct {n}G<int*, &gx> {{ static constexpr int w = 3; }}; template <> struct {n}G<int*, nullptr> {{ static constexpr int w = 4; }};')
        U.append(f'mix({n}G<int*, {a}>::w); mix({n}G<int*, {b}>::w); mix({n}G<const int*, &gy>::w); mix({n}G<long, 5>::w);')
    elif k==14:
        a,b=r.choice(FNS[:4]),r.choice(FNS[:4])
        T.append(f'template <int (&F)(int)> int {n}fr() {{ return F(3); }} template <int F(int)> int {n}fp() {{ return F(4); }} template <int (*...Fs)(int)> int {n}pk() {{ int s = 1; ((s = s * 3 + Fs(s)), ...); return s; }}')
        U.append(f'mix({n}fr<f0>()); mix({n}fr<f1>()); mix({n}fp<{a}>()); mix({n}pk<{a}, {b}>()); mix({n}pk<>());')
    elif k==15:
        ps=', '.join(r.choice(PTRS[:-2]) for _ in range(r.randint(0,4))); ms=', '.join(r.choice(['&Der::d0','&Der::b0','&Der::b1']) for _ in range(r.randint(0,3)))
        T.append(f'template <int*... Ps> int {n}pp() {{ int s = sizeof...(Ps); ((s = s * 5 + *Ps), ...); return s; }} template <auto... Ms> int {n}mm() {{ int s = 0; ((s = s * 11 + gd.*Ms), ...); return s; }} template <int Der::*M = &Der::d0, int (Der::*F)() const = &Der::m2> int {n}df() {{ return gd.*M + (gd.*F)(); }}')
        U.append(f'mix({n}pp<{ps}>()); mix({n}mm<{ms}>()); mix({n}df<>()); mix({n}df<&Der::b1>()); mix({n}df<&Der::b0, &Der::v>());')
    elif k==16:
        a,b=lit(r),lit(r)
        T.append(f'struct {n}A {{ int x; long long y; bool z; char c[4]; E e; struct {{ short s; }} in; constexpr bool operator==(const {n}A&) const = default; }}; template <{n}A V> struct {n}B {{ static constexpr const {n}A& ref = V; static u64 get() {{ return V.x + V.y * 3 + V.z * 5 + V.c[1] + (int)V.e + V.in.s; }} }};')
        U.append(f'mix({n}B<{{{a}, {b}, true, "ab", E::b, {{7}}}}>::get()); mix({n}B<{{.x = {a}, .e = E::c}}>::get()); mix(same<{n}B<{{{a}}}>, {n}B<{{{a}, 0, false}}>>); mix(same<{n}B<{{{a}}}>, {n}B<{{{b}}}>>); mix({n}B<{{{b}}}>::ref.x);')
    elif k==17:
        a,b=r.choice(['1.5f','2.0f','-0.0f','0.0f','1.0f/3']),r.choice(['1.5','0.1','-0.0','0.0','1e300'])
        T.append(f'template <float F> u64 {n}ff() {{ return __builtin_bit_cast(unsigned, F); }} template <double D> u64 {n}dd() {{ return __builtin_bit_cast(u64, D); }} struct {n}P {{ float f; double d; U u; }}; template <{n}P V> u64 {n}pq() {{ return __builtin_bit_cast(unsigned, V.f) + __builtin_bit_cast(u64, V.d) + V.u.i; }}')
        U.append(f'mix({n}ff<{a}>()); mix({n}dd<{b}>()); mix({n}pq<{{{a}, {b}, U({lit(r)})}}>()); mix(same<Tag<{b}>, Tag<0.0>>);')
    else:
        a,b=lit(r),lit(r)
        T.append(f'template <U V> struct {n}U {{ static int get() {{ return V.i; }} }}; template <auto... Vs> u64 {n}p() {{ u64 h = sizeof...(Vs); ((h = h * 67 + sizeof(Vs)), ...); return h; }}')
        ps=', '.join(r.choice(['1','&gx','nullptr',"'c'",'&Der::d0','&Der::m2','f0','E::a','W(2)','"'[0:0]+'2.5']) for _ in range(r.randint(0,4)))
        U.append(f'mix({n}U<U({a})>::get()); mix(same<{n}U<U({a})>, {n}U<U({b})>>); mix({n}p<{ps}>());')
    return T,U
def prog(r):
    T=[];U=[]
    for i in range(r.randint(2,5)):
        t,u=chunk(r,i); T+=t; U+=u
    body='\n  '.join(U)
    return '\n'.join(T)+f'''
int run() {{
  u64 h = 1469598103934665603ull;
  auto mix = [&h](u64 x) {{ h = (h ^ x) * 1099511628211ull; }};
  {body}
  return (int)(h >> 9);
}}'''
def one(seed):
    r=random.Random(seed)
    for t in range(40):
        p=prog(r)
        if subprocess.run(["clang++","-std=c++20","-fsyntax-only","-w","--target=x86_64-pc-windows-msvc","-xc++","-"],input=(PRE+p).encode(),capture_output=True).returncode==0: return p
if __name__=='__main__':
    random.seed(int(sys.argv[1])); N=int(sys.argv[2])
    print(PRE)
    with cf.ThreadPoolExecutor(4) as ex:
        for i,p in enumerate(ex.map(one,[random.random() for _ in range(N)])):
            if p: print(f"%% s{i}\n{p}")
