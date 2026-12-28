# reference_constants.py SEED N: constexpr functions and constructors that take and give references to variables whose values are not constants
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
struct B { int x, y; }; struct D : B { short s[3]; int z; B in; int* p; }; struct Mf { int x, y; int s[3]; B in; constexpr int& get(int k) { return ce() ? (k ? y : s[1]) : x; } constexpr const int* at(int i) const { return ce() ? s + i : &x; } constexpr Mf& self() { return *this; } constexpr const B& part() const { return ce() ? in : in; } constexpr int& row(int i) { return this->s[ce() ? i : 0]; } }; struct Vb { int q; virtual int who() const { return 1; } constexpr const int& hold() const { return q; } }; struct Vd : Vb { int w; int who() const override { return 2; } }; struct E2 { char c; }; struct F2 : E2, B { long long l; };
int num = 9; int arr[6] = {1, 2, 3, 4, 5, 6}; double ds[4] = {1.5, 2.5, 3.5, 4.5}; int rows[3][2] = {{1, 2}, {3, 4}, {5, 6}}; constexpr int ck = 77; static const int tab[3] = {61, 62, 63}; constexpr int tab2[2][2] = {{64, 65}, {66, 67}}; constexpr B cd{68, 69}; int* gp = &arr[4]; int* ps[2] = {&arr[1], &num};
D dd[3] = {{{1, 2}, {3, 4, 5}, 6, {7, 8}, &num}, {{11, 12}, {13, 14, 15}, 16, {17, 18}, &arr[0]}, {{21, 22}, {23, 24, 25}, 26, {27, 28}, &arr[2]}}; F2 ff[2] = {{{'p'}, {31, 32}, 33}, {{'q'}, {41, 42}, 43}};
constexpr D cdd[2] = {{{81, 82}, {83, 84, 85}, 86, {87, 88}, nullptr}, {{91, 92}, {93, 94, 95}, 96, {97, 98}, nullptr}}; Mf ms[2] = {{101, 102, {103, 104, 105}, {106, 107}}, {111, 112, {113, 114, 115}, {116, 117}}}; Mf mf = {121, 122, {123, 124, 125}, {126, 127}}; Vd vd; struct H { static int st[3]; static B b; }; int H::st[3] = {51, 52, 53}; B H::b = {54, 55}; namespace ns { int deep = 71; B nb = {72, 73}; }
'''
L={'int':['ms[%1].get(%1)','mf.get(%1)','mf.self().row(%2)','(&ms[%1])->get(%1)','ms[1].self().in.x','(ms + %1)->row(%2)','num','arr[%5]','rows[%2][1]','dd[%2].x','dd[%2].in.y','dd[1].z','ff[1].y','H::st[%2]','H::b.x','ns::deep','ns::nb.y','*(arr + %5)'],
 'const int':['*mf.at(%2)','*ms[%1].at(%2)','vd.hold()','ms[%1].part().y','num','ck','tab[%2]','*(tab + %2)','tab2[%1][%1]','cd.y','cdd[%1].in.x','arr[%5]','dd[%2].in.x','ck','H::st[%2]'],
 'short':['dd[%2].s[%2]','dd[0].s[1]'],'double':['ds[%3]','*(ds + %2)'],'int*':['gp','ps[%1]','dd[%2].p'],
 'B':['dd[%2].in','H::b','ns::nb','dd[%2]'],'const D':['cdd[%1]','dd[%1]'],'D':['dd[%2]','dd[1]','*(dd + %1)'],'F2':['ff[%1]','ff[0]'],'const B':['mf.part()','ms[%1].part()','cd','cdd[%1].in','dd[%2].in','H::b','dd[1]']}
SHOW={'const D':'printf("%d %d ", {e}.z, {e}.in.y);','int':'printf("%d ", {e});','const int':'printf("%d ", {e});','short':'printf("%d ", {e});','double':'printf("%g ", {e});','int*':'printf("%d ", *{e});','B':'printf("%d %d ", {e}.x, {e}.y);','const B':'printf("%d ", {e}.y);','D':'printf("%d %d %d ", {e}.z, {e}.in.x, {e}.s[1]);','F2':'printf("%lld %d ", {e}.l, {e}.x);'}
MEM={'D':[('int','.z'),('int','.in.y'),('short','.s[2]'),('int','.x'),('B','.in'),('int*','.p')],'B':[('int','.x'),('int','.y')],'F2':[('int','.y')],'const B':[('const int','.x')]}
import re
def gen(R):
    o=[PRE]; run=[]
    def lv(t): return re.sub(r'%(\d)',lambda m:str(R.randint(0,int(m.group(1)))),R.choice(L[t]))
    amp=lambda t:(t+'* ' if False else t+'& ') if t!='int*' else 'int*& '
    ptr=lambda t:t+'*'
    for i in range(R.randint(3,6)):
        t=R.choice(list(L)); k=R.randrange(9); T=amp(t).strip(); call=None; rt=t
        a,b=lv(t),lv(t)
        if k==0: o.append(f'constexpr {T} g{i}() {{ return ce() ? {a} : {b}; }}'); call=f'g{i}()'
        elif k==1: o.append(f'constexpr {T} g{i}({T} a, {T} b) {{ return ce() ? a : b; }}'); call=f'g{i}({a}, {b})'
        elif k==2: o.append(f'constexpr {T} g{i}({T} a, {T} b) {{ {T} r = b; if (ce()) return a; return r; }}'); call=f'g{i}({a}, {b})'
        elif k==3: o.append(f'constexpr {T} g{i}(bool k, {T} a, {T} b) {{ {ptr(t)} p = &a; if (k != ce()) p = &b; return *p; }}'); call=f'g{i}(true, {a}, {b})'
        elif k==4: o.append(f'template <class T> constexpr T& id{i}(T& x) {{ return x; }} constexpr {T} g{i}({T} a, {T} b) {{ int n = 0; for (int i = 0; i < 3; ++i) n += i; return id{i}(ce() && n == 3 ? a : id{i}(b)); }}'); call=f'g{i}({a}, {b})'
        elif k==5: o.append(f'struct R{i} {{ {T} r; {ptr(t)} p; int k; constexpr R{i}({T} a, {T} b) : r(ce() ? a : b), p(&b), k(ce() ? 1 : 2) {{}} constexpr {T} get() const {{ return r; }} }};'); call=f'R{i}({a}, {b}).get()'
        elif k==6 and t in MEM:
            m,x=R.choice(MEM[t]); rt=m; o.append(f'constexpr {amp(m).strip()} g{i}({T} a, {T} b) {{ return ce() ? a{x} : b{x}; }}'); call=f'g{i}({a}, {b})'
        elif k==7: o.append(f'constexpr {T} g{i}({T} a, {T} b) {{ return [&]() -> {T} {{ return ce() ? a : b; }}(); }}'); call=f'g{i}({a}, {b})'
        else: o.append(f'constexpr {T} g{i}({T} a, {T} b) {{ {T} x = a; {T} y = b; return &x == &y || ce() ? x : y; }}'); call=f'g{i}({a}, {b})'
        RT=amp(rt).strip(); S=lambda e:SHOW[rt].replace('{e}',e)
        w=R.randrange(6)
        pre=R.choice(['constexpr','static constexpr'])
        if k==5: 
            run.append(f'{{ {pre} R{i} v({a}, {b}); '+S('v.r')+S('(*v.p)')+' printf("%d ", v.k); }')
            if w<3: o.append(f'constexpr R{i} n{i}({b}, {a});'); run.append(S(f'n{i}.r')+f' printf("%d ", n{i}.k);')
            if w==4: run.append(f'{{ constexpr R{i} v[2] = {{R{i}({a}, {b}), {{{b}, {a}}}}}; '+S('v[0].r')+S('v[1].r')+' }')
            continue
        if w<3: run.append(f'{{ {pre} {RT} v = {call}; '+S('v')+' }')
        elif w==3: run.append(f'{{ {pre} {ptr(rt)} v = &{call}; '+S('(*v)')+f' printf("%d ", v == &{call}); }}' if False else f'{{ {pre} {ptr(rt)} v = &{call}; '+S('(*v)')+' }')
        elif w==4: o.append(f'constexpr {RT} n{i} = {call};'); run.append(S(f'n{i}'))
        else: o.append(f'constexpr {ptr(rt)} n{i} = &{call};'); run.append(S(f'(*n{i})')+f' printf("%d ", n{i} == n{i});')
    return '\n'.join(o)+'\nint run() {\n arr[1] = 200; num = 90; dd[1].z = 160;\n'+'\n'.join(run)+'\nprintf("\\n"); return 0; }'
for i in range(N): print(f'%% {seed}_{i}\n'+gen(random.Random(seed*7919+i)))
