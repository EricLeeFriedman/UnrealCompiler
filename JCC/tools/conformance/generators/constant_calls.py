# constant_calls.py SEED N: constant calls through every way a name is found; each value tells whether the compiler worked it out
import random,sys
seed=int(sys.argv[1]); n=int(sys.argv[2]); R=random.Random(seed*7919+5)
PRE='''extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
'''
def fn(name,k,indent=''):
    f=R.randrange(9); a=k*10
    if f==0: return f'constexpr int {name}(int a) {{ return ce() ? a + {a} : -{a+1}; }}',['(%n)']
    if f==1: return f'template <class T> constexpr int {name}(T a) {{ return ce() ? int(a) + {a} + int(sizeof(T)) : -{a+1}; }}',['(%n)','<int>(%n)','<short>(%n)','<>(%n)']
    if f==2: return f'template <int N> constexpr int {name}(int a = {k}) {{ return ce() ? a + {a} + N : -{a+1}; }}',['<%n>(%n)','<%n>()']
    if f==3: return f'template <class T, int N = {k}> constexpr int {name}(T a, T b = 2) {{ return ce() ? int(a) + b + {a} + N : -{a+1}; }}',['(%n)','<int>(%n)','<char, %n>(%n, %n)','(%n, %n)']
    if f==4: return f'template <class... T> constexpr int {name}(T... a) {{ return ce() ? (int(a) + ... + {a}) : -{a+1}; }}',['(%n, %n)','<int, char>(%n, %n)','()','<int>(%n, %n)']
    if f==5: return f'constexpr int {name}(int a) {{ return ce() ? a + {a} : -{a+1}; }} template <class T> constexpr int {name}(T a, int b) {{ return ce() ? int(a) * b + {a} : -{a+2}; }}',['(%n)','(%n, %n)','<char>(%n, %n)']
    if f==6: return f'template <class T, class U> constexpr T {name}(U a) {{ return ce() ? T(a + {a} + sizeof(U)) : T(-{a+1}); }}',['<int>(%n)','<short, char>(%n)','<int, long long>(%n)']
    if f==7: return f'template <class T = int> constexpr int {name}() {{ return ce() ? {a} + int(sizeof(T)) : -{a+1}; }}',['()','<char>()','<>()']
    return f'template <auto V> constexpr int {name}(int a) {{ return ce() ? int(V) + a + {a} : -{a+1}; }}',["<%n>(%n)","<'c'>(%n)","<true>(%n)"]
def case():
    L=[]; uses=[]  # (prefix+name, forms)
    # namespaces
    d,f=fn('fa',1); L.append(f'namespace n1 {{ {d} }}'); uses.append(('n1::fa',f))
    way=R.randrange(4)
    if way==0: L.append('using n1::fa;'); uses.append(('fa',f)); uses.append(('::fa',f))
    elif way==1: L.append('using namespace n1;'); uses.append(('fa',f)); uses.append(('::fa',f))
    elif way==2: L.append('namespace al = n1;'); uses.append(('al::fa',f))
    else: L.append('namespace n9 { using n1::fa; } using n9::fa;'); uses.append(('fa',f)); uses.append(('n9::fa',f))
    d,f=fn('fb',2); L.append(f'namespace n2 {{ inline namespace v1 {{ {d} }} namespace in {{ using n2::fb; }} }}'); uses+= [('n2::fb',f),('n2::v1::fb',f),('n2::in::fb',f)]
    # overloads joined by using
    d,f=fn('fc',3); L.append(f'namespace n3 {{ {d} struct Tag3 {{}}; constexpr int fc(Tag3, int a) {{ return ce() ? a + 77 : -77; }} }} namespace n4 {{ constexpr int fc(const char*) {{ return ce() ? 55 : -55; }} using n3::fc; }}')
    uses+= [('n4::fc',f),('n4::fc',['("s")','(n3::Tag3{}, %n)']),('fc',['(n3::Tag3{}, %n)'])]
    # classes
    d,f=fn('sa',4); d2,f2=fn('ma',5)
    L.append(f'struct Ba {{ int z = 0; static {d.replace("} template","} static template") if False else d} }};' if False else 'struct Ba { int z = 0; '+' '.join(stat(x) for x in split(d))+' '+' '.join(split(constm(d2)))+' };')
    uses.append(('Ba::sa',f)); uses.append(('Ba{}.sa',f)); uses.append(('Ba{}.ma',f2)); uses.append(('Da::sa',f)); uses.append(('Da{}.ma',f2)); uses.append(('Da{}.Ba::ma',f2)); uses.append(('Da::Up::sa',f))
    hide=R.randrange(2)
    L.append('struct Da : Ba { using Up = Ba; '+('using Ba::sa; using Ba::ma; constexpr int ma(const char*) const { return ce() ? 5 : -5; } static constexpr int sa(const char*) { return ce() ? 6 : -6; } ' if hide else '')+'};')
    d3,f3=fn('ta',6); d4,f4=fn('tm',7)
    L.append('template <class Q> struct Ct { Q q{}; '+' '.join(stat(x) for x in split(d3))+' '+' '.join(split(constm(d4)))+' template <class X> struct In { '+' '.join(stat(x) for x in split(d3.replace('fa','fa')))+' }; };')
    uses+= [('Ct<int>::ta',f3),('Ct<char>{}.tm',f4),('Ct<int>::In<char>::ta',f3),('Dt<int>::ta',f3),('Dt<long>{}.tm',f4)]
    L.append('template <class Q> struct Dt : Ct<Q> { '+('using Ct<Q>::ta; using Ct<Q>::tm;' if R.randrange(2) else '')+' };')
    # friend
    L.append('struct Fr { int v; friend constexpr int hid(Fr f, int a) { return ce() ? f.v + a : -9; } template <class T> friend constexpr int hit(Fr f, T a) { return ce() ? f.v * int(a) : -8; } constexpr int operator()(int a) const { return ce() ? v - a : -7; } template <class T> constexpr T as() const { return ce() ? T(v) : T(-6); } constexpr operator int() const { return ce() ? v : -5; } constexpr int operator[](int i) const { return ce() ? v * i : -4; } };')
    uses+= [('hid',['(Fr{%n}, %n)']),('hit',['(Fr{%n}, %n)','<short>(Fr{%n}, %n)']),('Fr{3}',['(%n)','.as<int>()','.as<char>()','.operator()(%n)','.operator int()','[%n]','.operator[](%n)'])]
    # variables
    L.append('constexpr auto la = [](int a) { return ce() ? a + 90 : -90; }; constexpr auto lg = []<class T>(T a, int b = 3) { return ce() ? int(sizeof(T)) + b + int(a) : -91; }; template <class T> constexpr auto vt = [](T a) { return ce() ? int(a) + int(sizeof(T)) : -92; }; constexpr auto pf = &n1::fa'+pick_ptr(uses)+'; namespace nv { using ::la; using ::vt; }')
    uses+= [('la',['(%n)']),('lg',['(%n)','(%n, %n)',"('c')",'.operator()<char>(%n)']),('vt<int>',['(%n)']),('nv::vt<char>',['(%n)']),('nv::la',['(%n)'])]
    k1,k2,k3=[R.randint(1,9) for _ in range(3)]
    # more: hierarchies, dependent classes, operators, pointers
    L.append(f"""struct V0 {{ int v = {k1}; constexpr virtual int vf(int a) const {{ return ce() ? a + v : -1; }} constexpr int nv() const {{ return vf(1); }} template <class T> constexpr int vt2(T a = 4) const {{ return this->vf(int(a)); }} static constexpr auto sl = [](int a, int b = {k2}) {{ return ce() ? a * b : -2; }}; }};
struct V1 : V0 {{ constexpr int vf(int a) const override {{ return ce() ? V0::vf(a) * 2 : -3; }} constexpr int up(int a) const {{ return this->V0::vf(a) + V0::nv(); }} }};
struct V2 : V1 {{ using V1::up; constexpr int up() const {{ return up(3); }} constexpr int vf(int a) const final {{ return ce() ? a : -4; }} }};
constexpr V0 v0; constexpr V1 v1; constexpr V2 v2; constexpr const V0& r2 = v2; constexpr const V0* p1 = &v1;
namespace op {{ struct S {{ int v; }}; constexpr S operator+(S a, S b) {{ return S{{ce() ? a.v + b.v : -5}}; }} template <class T> constexpr int operator*(S a, T b) {{ return ce() ? a.v * int(b) + int(sizeof(T)) : -6; }} constexpr int operator-(S a) {{ return ce() ? a.v + 100 : -7; }} constexpr int operator""_k(unsigned long long a) {{ return ce() ? int(a) + {k3} : -8; }} constexpr bool operator==(S a, S b) {{ return ce() && a.v == b.v; }} inline namespace lit {{ template <char... C> constexpr int operator""_n() {{ return ce() ? int(sizeof...(C)) : -9; }} }} }}
using op::operator""_k; using namespace op::lit;
template <class D> struct Crtp {{ constexpr int go(int a) const {{ return static_cast<const D*>(this)->im(a) + 1; }} static constexpr int st(int a) {{ return D::sim(a) + 2; }} }}; struct Cd : Crtp<Cd> {{ constexpr int im(int a) const {{ return ce() ? a * 3 : -10; }} static constexpr int sim(int a) {{ return ce() ? a * 4 : -11; }} }};
template <class T> struct Out {{ template <class U> constexpr int of(U a) const; static constexpr int os(T a); struct type {{ static constexpr int in(int a) {{ return ce() ? a + int(sizeof(T)) : -12; }} }}; }}; template <class T> template <class U> constexpr int Out<T>::of(U a) const {{ return ce() ? int(a) + int(sizeof(T)) * 10 : -13; }} template <class T> constexpr int Out<T>::os(T a) {{ return ce() ? int(a) - 1 : -14; }} template <> constexpr int Out<short>::os(short a) {{ return ce() ? a + 1000 : -15; }}
template <class T> constexpr int through(int a) {{ return T::type::in(a) + T::os(typename Out<int>::type{{}}.in(a)); }} template <template <class> class TT> constexpr int tt(int a) {{ return TT<char>::type::in(a); }}
constexpr int rec(int n) {{ return ce() ? (n <= 0 ? {k1} : rec(n - 1) + n) : -16; }} constexpr auto au(int a) {{ return ce() ? a * 7 : -17; }} constexpr int (*tab[])(int) = {{rec, &au, n5::plain}}; constexpr int (V0::*mp)(int) const = &V0::vf; constexpr int (Cd::*mq)(int) const = &Cd::im;
template <int (*F)(int)> constexpr int cf(int a) {{ return F(a) + 1; }} template <auto M> constexpr int cm(int a) {{ return (Cd{{}}.*M)(a); }} template <class F> constexpr int ap(F f, int a) {{ return f(a); }} template <class F, class... A> constexpr int inv(F&& f, A&&... a) {{ return static_cast<F&&>(f)(static_cast<A&&>(a)...); }}
constexpr int capt(int a) {{ int s = {k2}; auto f = [&, a](int b, int c = 2) {{ s += b; return ce() ? s * c + a : -18; }}; f(1); return f(2) + s; }} constexpr int cur(int a) {{ auto f = [=](auto b) {{ return [=](auto c) {{ return ce() ? a + b * c : -19; }}; }}; return f(2)(3); }}
struct Un {{ int a[3] = {{{k1}, {k2}, {k3}}}; constexpr const int* begin() const {{ return a; }} constexpr const int* end() const {{ return a + 3; }} }}; constexpr int sum(Un u = {{}}) {{ int s = 0; for (int x : u) s += ce() ? x : -20; return s; }}""".replace("struct V0 {","namespace n5 { constexpr int plain(int a) { return ce() ? a + 500 : -21; } } struct V0 {",1))
    uses+= [('v0.vf',['(%n)']),('v1.V0::vf',['(%n)']),('v1.vf',['(%n)']),('v2.up',['(%n)','()']),('v2.V1::vf',['(%n)']),('r2.vf',['(%n)']),('p1->vf',['(%n)']),('p1->V0::vf',['(%n)']),('v2.vt2',['(%n)','<int>()','<char>(%n)']),('v1.nv',['()']),('V1{}.V0::nv',['()']),('V0::sl',['(%n)','(%n, %n)']),('V2::sl',['(%n)']),('v1.sl',['(%n)'])]
    uses+= [('(op::S{%n} + op::S{%n}).v',['']),('op::S{%n} * %n',['',"* 'c'"][:1]),('-op::S{%n}',['']),('%n_k',['']),('op::operator*',['<char>(op::S{%n}, %n)','(op::S{%n}, %n)']),('operator*',['(op::S{%n}, %n)']),('int(op::S{3} == op::S{%n})',['']),('int(op::S{3} != op::S{%n})',['']),('123_n',['']),('operator""_k',['(%nULL)'])]
    uses+= [('Cd{}.go',['(%n)']),('Cd::st',['(%n)']),('Crtp<Cd>::st',['(%n)']),('Out<char>{}.of',['(%n)','<int>(%n)']),('Out<int>::os',['(%n)']),('Out<short>::os',['(%n)']),('Out<long long>::type::in',['(%n)']),('Out<char>::type{}.in',['(%n)']),('decltype(v1)::sl',['(%n)']),('through<Out<short>>',['(%n)']),('through<Out<char>>',['(%n)']),('tt<Out>',['(%n)'])]
    uses+= [('rec',['(%n)']),('au',['(%n)']),('tab',['[0](%n)','[1](%n)','[2](%n)']),('(*tab[1])',['(%n)']),('(v1.*mp)',['(%n)']),('(Cd{}.*mq)',['(%n)']),('(&v2->*mp)',['(%n)']),('cf<rec>',['(%n)']),('cf<&au>',['(%n)']),('cf<n5::plain>',['(%n)']),('cm<&Cd::im>',['(%n)']),('ap',['(rec, %n)','(la, %n)','(Fr{5}, %n)','(&au, %n)','([](int q) { return ce() ? q : -22; }, %n)','<int (*)(int)>(n5::plain, %n)']),('inv',['(la, %n)','(lg, %n, 2)','(V0::sl, %n, 3)','(vt<short>, %n)','(tab[2], %n)']),('capt',['(%n)']),('cur',['(%n)']),('sum',['()','(Un{})','({{1, 2, %n}})']),('[](int a, int b = 3) { return ce() ? a - b : -23; }',['(%n)']),('[]<int N>() { return ce() ? N : -24; }.template operator()<4>',['()']),('(la)',['(%n)']),('(n5::plain)',['(%n)']),('(&n5::plain)',['(%n)'])]
    L.append(f"""struct Cv {{ int v; constexpr operator int() const {{ return ce() ? v : -30; }} constexpr int operator-() const {{ return ce() ? v + 100 : -31; }} constexpr int operator%(int a) const {{ return ce() ? v * 10 + a : -32; }} constexpr int operator[](int a) const {{ return ce() ? v * a : -33; }} constexpr const Cv* operator->() const {{ return ce() ? this : nullptr; }} constexpr int operator*() const {{ return ce() ? 77 : -34; }} constexpr int m(int a = 2) const {{ return ce() ? a : -35; }} int (*fp)(int) = au; int (Cd::*mm)(int) const = &Cd::im; }};
constexpr Cv cv{{{k1}}}; constexpr Cv ca[2] = {{{{{k2}}}, {{{k3}}}}}; struct Hc {{ Cv in; Cv ar[2]; static constexpr Cv st{{{k1}}}; }}; constexpr Hc hc = {{{{{k3}}}, {{{{{k1}}}, {{{k2}}}}}}}; template <class T> struct Tc {{ static constexpr T t{{{k2}}}; static constexpr T ar[2] = {{{{{k1}}}, {{{k3}}}}}; using type = T; }}; template <class T> constexpr T vv{{{k3}}}; enum class Ec {{ a = {k1}, b }}; constexpr int operator+(Ec e) {{ return ce() ? int(e) + 50 : -36; }} constexpr Ec operator|(Ec a, Ec b) {{ return ce() ? Ec(int(a) * 2 + int(b)) : Ec(-37); }}
constexpr auto comp = [](auto f, auto g) {{ return [=](auto... x) {{ return ce() ? f(g(x...)) : -38; }}; }}; constexpr auto add3 = comp(au, rec); constexpr auto adder(int k) {{ return [k](int x) {{ return ce() ? k + x : -39; }}; }} constexpr auto add5 = adder(5); struct Fob {{ template <class T> constexpr int operator()(T x, int y = 1) const {{ return ce() ? int(x) * y + int(sizeof(T)) : -40; }} }}; constexpr Fob fob;""")
    uses+= [(x,['','[%n]',' % %n','->m()','.m(%n)','.fp(%n)']) for x in ['cv','ca[1]','hc.in','hc.ar[0]','Hc::st','hc.st','Tc<Cv>::t','Tc<Cv>::ar[1]','vv<Cv>','(cv)']]
    uses+= [('-cv',['']),('*cv',['']),('-Tc<Cv>::t',['']),('*hc.in',['']),('+Ec::a',['']),('int(Ec::a | Ec::b)',['']),('int(vv<Cv>)',['']),('(Cd{}.*cv.mm)',['(%n)']),('add3',['(%n)']),('add5',['(%n)']),('adder(%n)',['(%n)']),('fob',['(%n)','(%n, %n)',"('c')"]),('Fob{}',['(%n)']),('Tc<Fob>::type{}',['(%n)'])]
    b=[]; T=[]
    k=0
    def call():
        pre,fs=R.choice(uses); f=R.choice(fs)
        f=pre+f
        while '%n' in f: f=f.replace('%n',str(R.randint(1,9)),1)
        return f
    deps=[]
    single=len(sys.argv)>3
    for i in range(40 if single else 12):
        c=call()
        w=0 if single else R.randrange(9)
        if not single and R.random()<.25: c=c+' + '+call()
        if w==0: L.append(f'extern const int g{i} = {c};'); b.append(f'printf("%d ", g{i});')
        elif w==1: L.append(f'int g{i} = {c};'); b.append(f'printf("%d ", g{i});')
        elif w==2: L.append(f'namespace m{i} {{ constexpr int v = {c}; }}'); b.append(f'printf("%d ", m{i}::v);')
        elif w==3: b.append(f'{{ static const int s = {c}; printf("%d ", s); }}')
        elif w==4: b.append(f'{{ constexpr int s = {c}; printf("%d ", s); }}')
        elif w==5: b.append(f'{{ const int s = {c}; int ar[s > 0 ? 3 : 4]; printf("%d ", s + int(sizeof(ar))); }}')
        elif w==6: b.append(f'printf("%d ", {c});')
        elif w==7: L.append(f'template <class Z> struct St{i} {{ static constexpr int v = {c} + int(sizeof(Z)); enum {{ e = {c} }}; }};'); b.append(f'printf("%d %d ", St{i}<char>::v, int(St{i}<int>::e));')
        else: L.append(f'template <class Z> int tf{i}() {{ constexpr int v = {c}; if constexpr ({c} > 0) return v; else return v * 2 + int(sizeof(Z)); }}'); b.append(f'printf("%d ", tf{i}<int>());')
    return PRE+'\n'.join(L)+'\nint run() {\n'+'\n'.join(b)+'\nreturn 0; }\n'
def split(d):
    out=[]; depth=0; cur=''
    i=0
    for ch in d:
        cur+=ch
        if ch=='{': depth+=1
        if ch=='}':
            depth-=1
            if depth==0: out.append(cur.strip()); cur=''
    return out
def stat(x): return x.replace('constexpr ','static constexpr ',1)
def constm(d): 
    return ' '.join(x.replace(') { return',') const { return',1) for x in split(d))
def pick_ptr(uses):
    f=uses[0][1]
    s=[x for x in f if '<int>' in x or "<short>" in x or '<char>' in x]
    if '(%n)' in f and len(f)==1: return ''
    return ' == nullptr' if False else ('<int>' if '<int>(%n)' in f and '<int, long long>(%n)' not in f and '<char, %n>(%n, %n)' not in f and '<int, char>(%n, %n)' not in f else ('<int, char>' if '<int, char>(%n, %n)' in f else '')) if '(%n)' in f and '<int>(%n)' in f and '<>(%n)' in f else ''
for i in range(n):
    s=case()
    import re
    if '&n1::fa;' in s and not re.search(r'namespace n1 \{ constexpr int fa\(int a\) \{[^}]*\} \}',s): s=s.replace('constexpr auto pf = &n1::fa;','')
    print('%% '+f'{seed}_{i}'); print(s,end='')
