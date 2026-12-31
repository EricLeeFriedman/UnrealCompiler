# binding.py SEED N: structured bindings of arrays, classes (bases, bit-fields, references) and tuple-like classes, in blocks, loops, conditions, lambdas, templates and
# constants; types, values and the copies, moves and gets that run. Lines clang refuses are taken out.
import tempfile, random, re, subprocess, sys, os
PRE='''extern "C" int printf(const char*, ...);
namespace std { using size_t = decltype(sizeof(0)); template <class T> struct tuple_size; template <size_t I, class T> struct tuple_element; }
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
inline constexpr void T(int n) { if (!ce()) printf("%d.", n); }
struct S { int v; constexpr S(int x = 0) : v(x) { T(100 + v); } constexpr S(const S& o) : v(o.v) { T(200 + v); } constexpr S(S&& o) : v(o.v) { o.v += 50; T(300 + v); } constexpr S& operator=(const S& o) { v = o.v; T(400 + v); return *this; } constexpr S& operator=(S&& o) { v = o.v; T(500 + v); return *this; } constexpr ~S() { T(600 + v); } };
constexpr int val(const S& s) { return s.v; } constexpr int val(int v) { return v; }
template <class A> constexpr int val(const A& a) { int r = 7; for (auto& x : a) r = r * 3 + val(x); return r; }
constexpr void put(int& x) { x += 1; } constexpr void put(S& x) { x.v += 1; } template <class A> constexpr void put(A& a) { for (auto& x : a) put(x); }
template <class> constexpr int base = 0; template <> constexpr int base<int> = 1; template <> constexpr int base<S> = 2; template <> constexpr int base<char> = 3; template <> constexpr int base<short> = 4; template <> constexpr int base<unsigned> = 5;
template <class A, int N> constexpr int base<A[N]> = 10 + base<A>; template <class A> constexpr int base<const A> = 100 + base<A>;
template <class A> constexpr int ty = base<A>; template <class A> constexpr int ty<A&> = 1000 + base<A>; template <class A> constexpr int ty<A&&> = 2000 + base<A>;
template <class A, class B> constexpr bool same = false; template <class A> constexpr bool same<A, A> = true;
#define SHOW(x) printf("%d:%d:%d ", ty<decltype(x)>, ty<decltype((x))>, val(x))
template <class X> struct Boxed { X x; };
struct Empty {};
int gi = 5; S gs{6};
'''
def prog(R):
    L=[]; ty=[]  # (name,maker,n,constexpr)
    et=[('int',lambda:str(R.randint(1,9))),('S',lambda:'{%d}'%R.randint(1,9)),('char',lambda:str(R.randint(1,9))),('short',lambda:str(R.randint(1,9))),('unsigned',lambda:str(R.randint(1,9))),('const int',lambda:str(R.randint(1,9))),('const S',lambda:'{%d}'%R.randint(1,9)),('int&',lambda:'gi'),('S&',lambda:'gs'),('const S&',lambda:'gs')]
    for i in range(R.randint(3,5)):
        n=R.randint(1,4); nm=f'C{i}'; k=R.random()
        if k<.4:
            mem=[];mk=[]
            for j in range(n):
                t,g=R.choice(et)
                if t in('int','unsigned','short') and R.random()<.3: mem.append(f'{t} m{j} : {R.choice([5,7,8,9])};'); mk.append(g)
                elif t in('int','S','char') and R.random()<.25: mem.append(f'{t} m{j}[2];'); mk.append(lambda g=g:'{%s, %s}'%(g(),g()))
                else: mem.append(('mutable ' if '&' not in t and 'const' not in t and R.random()<.12 else '')+f'{t} m{j};'); mk.append(g)
            b=R.random()
            if b<.25: L.append(f'struct {nm} : Empty {{ {" ".join(mem)} }};'); m=lambda mk=mk,nm=nm:nm+'{{}, '+', '.join(g() for g in mk)+'}'
            elif b<.45: L.append(f'struct B{i} {{ {" ".join(mem)} }}; struct {nm} : B{i} {{}};'); m=lambda mk=mk,nm=nm:nm+'{{'+', '.join(g() for g in mk)+'}}'
            elif b<.6: L.append(f'template <class Z> struct T{i} {{ {" ".join(mem)} }}; using {nm} = T{i}<int>;'); m=lambda mk=mk,nm=nm:nm+'{'+', '.join(g() for g in mk)+'}'
            else: L.append(f'struct {nm} {{ {" ".join(mem)} {"int : 3; static int st;" if R.random()<.2 else ""} }};'); m=lambda mk=mk,nm=nm:nm+'{'+', '.join(g() for g in mk)+'}'
            ty.append((nm,m,n))
        elif k<.5:
            t=R.choice(['int','S']); g=dict(et)[t]; L.append(f'using {nm} = {t}[{n}];'); ty.append((nm,None,n)); L.append(f'constexpr const char* K{i} = "";')
            ty[-1]=(nm,lambda g=g,n=n,nm=nm:'ARR{'+', '.join(g() for _ in range(n))+'}',n)
        else:
            # tuple-like
            tmpl=R.random()<.3; els=[R.choice(['int','S','const int','int&','const S&','S&&','const S','S&']) for _ in range(n)]
            how=R.choice(['member','friend','ns','both']); st='int a[4]; S s[4];'
            kinds=[R.choice(['val','cref','ref','fwd','lval']) for _ in range(1)]
            kd=kinds[0]
            def pick(o): return f'if constexpr (I == 99) return 0;'+''.join(f' else if constexpr (I == {j}) return {("static_cast<S&&>("+o+f"s[{j}])") if e=="S&&" else o+("s" if "S" in e else "a")+f"[{j}]"};' for j,e in enumerate(els))
            def fun(o,sig): return f'{{ T(700 + (int)I); {pick(o)} }}'
            cn=nm if not tmpl else f'T{i}'
            rt={'val':'auto','cref':'const auto&','ref':'auto&','fwd':'auto&&','lval':'decltype(auto)'}[kd]
            if 'S&&' in els: rt=R.choice(['auto&&','decltype(auto)'])
            head='template <std::size_t I> constexpr '
            mems='';out=''
            if how in('member','both'):
                q=R.choice([[' const'],[' &',' const&'],[' &',' &&',' const&'],['']]);
                mems+=' '.join(f'{head}{rt} get(){x} {fun("",x)}' for x in q)
                if R.random()<.2: mems+=' int get(int) const { return 1; }'
            if how in('friend','ns','both'):
                P='<Z>' if tmpl else ''
                ps=R.choice([['const X& t'],['X& t','const X& t'],['X& t','X&& t','const X& t'],['X t']])
                if how=='ns': out=' '.join(f'template <std::size_t I{", class Z" if tmpl else ""}> constexpr {rt} get({p.replace("X",cn+P)}) {fun("t.",p)}' for p in ps)
                else: mems+=' '.join(f'{head.replace("constexpr","friend constexpr")}{rt} get({p.replace("X",cn)}) {fun("t.",p)}' for p in ps)
            L.append(f'namespace N{i} {{ '+('template <class Z> ' if tmpl else '')+f'struct {cn} {{ {st} {mems} }}; {out} }} using {nm} = N{i}::{cn}{"<int>" if tmpl else ""};')
            tp=(lambda x: f'template <class Z> struct std::{x}' if tmpl else f'template <> struct std::{x}')
            who=f'N{i}::T{i}<Z>' if tmpl else nm
            L.append(tp('tuple_size')+f'<{who}> {{ static constexpr std::size_t value = {n}; }};')
            for j,e in enumerate(els): L.append(tp('tuple_element')+f'<{j}, {who}> {{ using type = {e}; }};')
            if R.random()<.8: L.append('template <class A> struct std::tuple_size<const A> : std::tuple_size<A> {}; template <std::size_t I, class A> struct std::tuple_element<I, const A> { using type = const typename std::tuple_element<I, A>::type; };' ) if not any('tuple_size<const A>' in l for l in L) else None
            ty.append((nm,lambda nm=nm:nm+'{{%s}, {%s}}'%(', '.join(str(R.randint(1,9)) for _ in range(4)),', '.join('{%d}'%R.randint(1,9) for _ in range(4))),n))
    body=[]; 
    decls=['auto','auto&','const auto&','auto&&','const auto','auto','auto&&']
    for q in range(26):
        nm,mk,n=R.choice(ty); m=mk(); arr=m.startswith('ARR'); names=[f'x{j}' for j in range(n)]; bl='['+', '.join(names)+']'
        make=f'{R.choice(["","","const "])}{nm} o'+(m[3:] if arr else m[len(nm):])+';'
        src=R.choice(['o','o','static_cast<'+nm+'&&>(o)']+([] if arr else [m,m,f'(T(1), {m})']))
        d=R.choice(decls); init=R.choice([f' = {src}',f' = {src}',f'{{{src}}}',f'({src})'])
        decl=f'{d} {bl}{init};'
        show=' '.join(f'SHOW({x});' for x in names)
        poke=f'put({R.choice(names)});' if R.random()<.35 else ''
        after=f' SHOW({names[-1]});' if poke else ''
        x=R.choice(names); f=R.random()
        if f<.32: s=f'{make} {decl} {show} {poke}{after}'
        elif f<.42: s=f'{make} if ({decl} val({x}) > 3) {{ {show} }} else {{ printf("no "); {show} }}'
        elif f<.52:
            m2=mk(); e=lambda t:(t[3:] if arr else t); s=f'{nm} o[2]{"{"}{e(m)}, {e(m2)}{"}"}; for ({d} {bl} : o) {{ {show} {poke}{after} }} for (const auto& {bl} : o) {{ {show} }}'
        elif f<.62: s=f'{make} {decl} auto l = [{R.choice(["=","&",x,"&"+x,"y = "+x,"=, &"+x, "&, "+x])}]{R.choice(["()","() mutable","(auto)"])} {{ {R.choice(["SHOW("+x+");","return val("+x+");","SHOW("+x+"); return 1;","put("+x+"); SHOW("+x+");","SHOW(y);"])} }}; {R.choice(["l();","l(1);"])} {show}'
        elif f<.72: L.append(f'template <class Q> void h{q}(Q&& o) {{ {decl.replace(nm+"&&","Q&&") if "static_cast" in decl else decl} {show} {poke}{after} [&] {{ {show} }}(); }}'); s=f'{make} h{q}({R.choice(["o","static_cast<"+nm+"&&>(o)"]+([] if arr else [m]))});'
        elif f<.8: L.append(f'template <class Q> constexpr int c{q}(Q o) {{ {decl.replace(nm+"&&","Q&&") if "static_cast" in decl else decl} int r = 1; {" ".join(f"r = r * 7 + val({z}) + ty<decltype({z})>;" for z in names)} {poke} r = r * 5 + val({x}); return r; }}'); s=f'{{ constexpr int k = c{q}({"Boxed<"+nm+">{"+m[3:]+"}.x" if arr else m}); printf("k%d ", k); }}'
        elif f<.83:
            w=R.choice(['o','o','static_cast<Q&&>(o)']); cl=R.choice(['','auto l = [=] { return val(%s); }; r = r * 3 + l();'%x,'auto l = [&] { return val(%s); }; r = r * 3 + l();'%x])
            if arr: continue
            L.append(f'struct It{q} {{ {nm}* p; constexpr auto& operator*() const {{ return *p; }} constexpr It{q}& operator++() {{ ++p; return *this; }} constexpr bool operator!=(const It{q}& b) const {{ return p != b.p; }} }}; struct Rg{q} {{ {nm} v[2]; constexpr It{q} begin() {{ return {{v}}; }} constexpr It{q} end() {{ return {{v + 2}}; }} }};')
            L.append(f'template <class Q> constexpr int c{q}(Q o) {{ int r = 1; for ({d} {bl} : {R.choice(["o","o.v"])}) {{ {" ".join(f"r = r * 7 % 100003 + val({z}) + ty<decltype({z})>;" for z in names)} {poke} {cl} }} for (auto& {bl} : o.v) r = r * 5 % 100003 + val({x}); return r; }}')
            s=f'constexpr int k = c{q}(Rg{q}{{{{ {m}, {mk()} }}}}); printf("k%d ", k); Rg{q} o{{{{ {m}, {mk()} }}}}; printf("%d ", c{q}(o));'
        elif f<.86 :
            # (Not "static const": clang leaves out the destructor of such an object where it could run as a constant.)
            st="static constexpr" if R.random()<.5 else "static"
            if st=="static": d=d.replace("const ","")
            s=f'{st} {d} {bl}{init if src!="o" else " = "+(m if not arr else "o")}; {show}'
        elif f<.93: s=f'{make} {decl} auto g = [&]() -> decltype({R.choice([x,"("+x+")"])}) {{ return {R.choice([x,"static_cast<decltype("+x+")&&>("+x+")"])}; }}; printf("%d ", ty<decltype(g())>); {"g();" if any(" : " in l for l in L if l.startswith(("struct", "template <class Z> struct"))) else "auto&& z = g(); SHOW(z);"} {show}'  # (a const reference to a bit-field is to a temporary that has ended)
        else: s=f'{make} {decl} {{ auto {x} = val({names[0]}) + 1; SHOW({x}); }} struct W {{ decltype({x}) q; }}; printf("%d ", (int)sizeof(W)); auto w = {x}; SHOW(w); {show}'
        body.append(f'void f{q}() {{ {{ {s} }} printf("|\\n"); }}')
    return L,body
def filt(L,body,d):
    f=f'{d}/v.cpp'; ls=PRE.split('\n')+L+body
    for _ in range(8):
        open(f,'w').write('\n'.join(ls)+'\n')
        r=subprocess.run(['clang++','--target=x86_64-pc-windows-msvc','-std=c++20','-w','-ferror-limit=0','-fsyntax-only',f],capture_output=True,text=True).stderr
        bad={int(m.group(1)) for m in re.finditer(r'v\.cpp:(\d+):\d+: (?:error|note)',r)}
        eb={int(m.group(1)) for m in re.finditer(r'v\.cpp:(\d+):\d+: error',r)}
        if not eb: return ls
        fl=[i for i in bad if ls[i-1].startswith('void f')] or [i for i in eb]
        fl=[i for i in fl if i>len(PRE.split('\n'))]
        if not fl: return None
        ls=[('' if i+1 in fl else l) for i,l in enumerate(ls)]
    return None
if __name__=='__main__':
    seed,n=int(sys.argv[1]),int(sys.argv[2]); d=tempfile.mkdtemp(); os.makedirs(d,exist_ok=True)
    for i in range(n):
        L,b=prog(random.Random(seed*100003+i)); ls=filt(L,b,d)
        if ls is None: continue
        fs=[re.match(r'void (f\d+)',l).group(1) for l in ls if l.startswith('void f')]
        print(f'%% {seed}_{i}'); print('\n'.join(ls)); print('int run() { '+' '.join(f'printf("{f} "); {f}();' for f in fs)+' return 0; }')
