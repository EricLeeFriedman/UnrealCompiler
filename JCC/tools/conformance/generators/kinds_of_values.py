# kinds_of_values.py SEED N: values of one kind (pointers to functions, lambdas, members, elements, strings; floating numbers, enumerators, small
# numbers, bases of objects) assigned, swapped, copied in classes, arrays and unions, passed and captured, in a constant and again at run time
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
constexpr int inc(int x) { return x + 1; } constexpr int dbl(int x) { return x * 2; } template <int K> constexpr int mul(int x) { return x * K; }
struct S { int a = 3, b = 5; const char* n = "nm"; constexpr S() = default; constexpr S(int a, int b) : a(a), b(b) {} constexpr int plus(int x) const { return a + x; } constexpr int times(int x) const { return b * x; } constexpr virtual int virt(int x) const { return x - a; } static constexpr int stat(int x) { return x - 9; } };
struct T : S { int c = 7; constexpr int own(int x) const { return c * x + a; } constexpr int virt(int x) const override { return x - c; } };
struct Q { char pad = 1; }; struct M : Q, S { int d = 8; constexpr int virt(int x) const override { return x + d; } };
enum class E : unsigned char { a = 1, b = 200, c = 255 }; enum F { f0, f1 = -4, f2 = 70 };
constexpr int nums[5] = {4, 8, 15, 16, 23}; constexpr S cs{}; constexpr T ct{}; constexpr M cm{}; constexpr S two[2] = {{1, 2}, {6, 7}};
using Fn = int (*)(int); using Dm = int S::*; using Mf = int (S::*)(int) const; using Ip = const int*; using Cp = const char*; using Sp = const S*; using Vp = const void*; using Np = decltype(nullptr);
constexpr int see(Fn f) { return f ? f(6) : -1; } constexpr int see(Dm d) { return d ? cs.*d : -1; } constexpr int see(Mf m) { return m ? (cs.*m)(6) * 100 + (ct.*m)(4) : -1; } constexpr int see(Ip p) { return p ? *p : -1; }
constexpr int see(Cp s) { int r = 0; if (!s) return -1; while (*s) r = r * 7 + *s++; return r % 10007; } constexpr int see(Sp p) { return p ? p->a * 100 + p->b * 10 + p->virt(5) : -1; }
constexpr int see(double d) { return int(d * 64); } constexpr int see(float d) { return int(d * 32) + 1; } constexpr int see(E e) { return int(e) + 1; } constexpr int see(F e) { return e * 2; } constexpr int see(short e) { return e; } constexpr int see(unsigned char e) { return e; } constexpr int see(bool e) { return e; } constexpr int see(long long e) { return int(e % 9973); } constexpr int see(char16_t c) { return c; }
template <class K> struct W { K a; int p = 2; K b[2]{}; K c{}; constexpr W(K x) : a(x) {} constexpr void put(K x) { c = b[1]; b[1] = a; a = x; } constexpr K& at(int i) { return i == 0 ? a : i == 1 ? b[0] : i == 2 ? b[1] : c; } constexpr const K& get(int i) const { return i ? b[i - 1] : a; } };
template <class K> struct X { W<K> w; K last{}; }; template <class K> union U { int i; K k; char z; constexpr U() : i(5) {} }; template <class K> struct Li { K k; Li* n; };
template <class K> constexpr void swp(K& a, K& b) { K t = static_cast<K&&>(a); a = static_cast<K&&>(b); b = t; } template <class K> constexpr K xch(K& a, K b) { K o = a; a = b; return o; } template <class K> constexpr void set(K* p, const K& v) { *p = v; } template <class K> constexpr const K& pick(bool c, const K& a, const K& b) { return c ? a : b; }
template <class K> constexpr K last(const K* p, int n) { K r{}; for (int i = 0; i < n; ++i) r = p[i]; return r; } template <auto V> constexpr int as_arg() { return see(V); }
'''
K={'Fn':['inc','&dbl','mul<3>','&mul<5>','S::stat','[](int x) { return x * x; }','+[](int x) { return x - 2; }','static_cast<Fn>([](auto x) { return x + 11; })','nullptr'],
 'Dm':['&S::a','&S::b','nullptr'],'Mf':['&S::plus','&S::times','&S::virt','static_cast<Mf>(&T::own)','static_cast<Mf>(&T::times)','nullptr'],
 'Ip':['nums','nums + 3','&nums[4]','&cs.b','&two[1].a','&ct.c','nullptr','0'],'Cp':['"abc"','"abc" + 1','cs.n','"nm"','&"xyzw"[2]','nullptr'],'Sp':['&cs','&ct','two','two + 1','&cm','static_cast<const S*>(&ct)','nullptr'],
 'double':['1.5','-0.0','3','0.1f','1e10','7 / 2','\'a\''],'float':['1.5f','2.75','-3','0.1','16777217'],'E':['E::a','E::b','E::c','E(7)','E{}'],'F':['f0','f1','f2'],'short':['1','-1','32767','short(40000)','\'b\''],
 'unsigned char':['1','255','(unsigned char)300','\'c\''],'bool':['true','false','nums[1] == 8','!!nums'],'long long':['1','-1','1LL << 40','~0u','2147483647'],'char16_t':['u\'a\'','65535','7']}
NUMERIC={'double','float','short','unsigned char','long long','char16_t'}; PTR={'Fn','Dm','Mf','Ip','Cp','Sp'}; PLAIN={'Ip','Sp','Cp'}
ARG={'Fn','Ip','Sp','Dm','Mf','E','F','short','bool','long long'}
def gen(R):
    k=R.choice(list(K)); vals=K[k]; o=[PRE]
    V=lambda: R.choice(vals)
    def typed(): return f'static_cast<{k}>({V()})'
    o.append(f'using K = {k};')
    if R.random()<.5: o.append(f'constexpr K tab[4] = {{{V()}, {V()}, {V()}, {V()}}};')
    else: o.append(f'constexpr K tab[] = {{{V()}, {typed()}, {typed()}, {V()}}};')
    L=['x','y','arr[0]','arr[1]','arr[i % 3]','w.a','w.b[1]','w.at(2)','w.at(i % 4)','v.w.a','v.last','*p','p[1]','r']
    def lv(): return R.choice(L)
    def rv(): return R.choice([lv(),lv(),typed(),f'tab[{R.randrange(4)}]','tab[i % 4]','K{}',f'W<K>{{{typed()}}}.a',f'last(arr, {R.randint(1,3)})',f'pick(i % 2, {lv()}, {typed()})',f'({lv()}, {lv()})' if 0 else lv(),f'(i % 2 ? {lv()} : {lv()})',f'v.w.get({R.randrange(3)})'])
    def st(d=0):
        c=R.randrange(24)
        if c<5: return f'{lv()} = {rv()};'
        if c==5: return f'swp({lv()}, {lv()});'
        if c==6: return f'h = h * 31 + see(xch({lv()}, {typed()}));'
        if c==7: return f'set(&{lv()}, {rv()});'
        if c==8: return f'w.put({rv()});'
        if c==9: return R.choice(['v.w = w;','w = v.w;','v = X<K>{w, y};','{ auto t = v; t.w.a = x; swp(t, v); }','{ auto [t, l] = v; l = t.a; v.last = l; }','{ auto& [t, l] = v; l = t.a; t.c = x; }'])
        if c==10: return f'{lv()} = {lv()} = {rv()};'
        if c==11: return f'(i % 2 ? {lv()} : {lv()}) = {rv()};'
        if c==12: return R.choice([f'[&] {{ {lv()} = {rv()}; }}();',f'x = [y, i] {{ return i % 2 ? y : K{{}}; }}();',f'h = h * 31 + see([z = {rv()}]() mutable {{ z = {typed()}; return z; }}());',f'[](K& a, K b) {{ a = b; }}({lv()}, {rv()});'])
        if c==13: return f'{{ U<K> u; u.k = {rv()}; {lv()} = u.k; u.i = 4; h += u.i; }}'
        if c==14: return f'{{ K* n = new K[3]{{{typed()}, {lv()}}}; n[2] = n[0]; {lv()} = n[i % 3]; swp(n[0], n[1]); h = h * 31 + see(n[0]); delete[] n; }}'
        if c==15: return f'{{ Li<K> a{{{lv()}, nullptr}}, b{{{typed()}, &a}}; b.n->k = {rv()}; {lv()} = a.k; for (Li<K>* q = &b; q; q = q->n) h = h * 31 + see(q->k); }}'
        if c==16: return f'h = h * 31 + ({lv()} == {rv()}) * 2 + ({lv()} != {lv()});' if k!='Cp' else f'h = h * 31 + !{lv()};'
        if c==17 and d<2: return f'if ({"i % 2" if k not in PTR and k!="bool" else lv()}) {{ {st(d+1)} }} else {{ {st(d+1)} }}'
        if c==18 and d<2: return f'for (K& e : arr) {{ {R.choice(["e = "+rv()+";","h = h * 31 + see(e); e = "+lv()+";"])} }}'
        if c==19: return f'p = arr + (i % 2); p[0] = {rv()};'
        if c==20 and k in NUMERIC: return f'{lv()} {R.choice(["+=","-=","*="])} {rv()};'
        if c==20 and k=='Ip': return '{ const int* q = nums + 1; q += i % 3; --q; x = q; h = h * 31 + int(q - nums); }'
        if c==21 and k in NUMERIC: return f'h = h * 31 + see({lv()}{R.choice(["++","--"])});'
        if c==21 and k in PTR: return f'{lv()} = nullptr;'
        if c==22: return f'{{ K const& c = {rv()}; {lv()} = c; }}'
        if c==23 and d<2: return f'switch (i % 3) {{ case 0: {st(d+1)} break; case 1: {st(d+1)} [[fallthrough]]; default: {st(d+1)} }}'
        return f'h = h * 31 + see({rv()});'
    body=[st() for _ in range(R.randint(4,9))]
    o.append(f'constexpr X<K> go(int n, unsigned& h) {{ K x = {V()}, y{{{typed()}}}, arr[3] = {{{V()}, {typed()}}}; W<K> w{{{typed()}}}; X<K> v{{{typed()}, {V()}}}; K* p = arr; K& r = {R.choice(["x","arr[2]","w.b[0]","v.last"])};\n  for (int i = 0; i < n; ++i) {{\n    '+'\n    '.join(body)+'\n    for (const K& e : arr) h = h * 31 + see(e);\n    h = h * 31 + see(x); h = h * 31 + see(y); h = h * 31 + see(w.a); h = h * 31 + see(w.b[1]); h = h * 31 + see(v.last); }\n  v.w.b[0] = x; v.w.c = r; return v; }')
    o.append('constexpr unsigned hash(int n) { unsigned h = 7; go(n, h); return h; } constexpr X<K> made(int n) { unsigned h = 0; return go(n, h); }')
    n=R.randint(1,4)
    run=[f'constexpr unsigned a = hash({n}); int n = {n}; printf("%u %u ", a, hash(n));',f'static constexpr X<K> m = made({n}); printf("%d %d %d %d ", see(m.w.a), see(m.w.b[0]), see(m.w.c), see(m.last)); constexpr int s = see(m.w.a) + see(m.last); printf("%d ", s);']
    o.append(f'constinit X<K> glob = made({n+1});'); run.append('printf("%d %d %d ", see(glob.w.a), see(glob.w.b[1]), see(glob.last)); unsigned h = 1; X<K> o = go(n, h); printf("%u %d %d", h, see(o.w.a), see(o.w.b[0]));')
    if k in ARG: run.append(f'printf(" %d %d", as_arg<m.last>(), as_arg<made({n}).w.a>());')
    return '\n'.join(o)+'\nint run() {\n'+'\n'.join(run)+'\nprintf("\\n"); return 0; }'
for i in range(N): print(f'%% {seed}_{i}\n'+gen(random.Random(seed*7919+i)))
