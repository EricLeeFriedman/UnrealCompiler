# constant_overloads.py SEED N: overload sets called from templates in constant expressions: functions, templates, friends and members, declared
# before and after the template that calls them, taking classes that hold a number or nothing, enumerations, numbers and pointers. Each call is
# worked out as a constexpr variable, a template argument, an array's bound, the condition of an if constexpr, and at run time.
import random,re,sys
seed=int(sys.argv[1]); n=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
template <int N> struct Num { static constexpr int value = N; };
'''
CLS={'A':'struct A { int v; @ };','B':'struct B : A { constexpr B(int i) : A{i} {} @ };','G':'struct G { @ };','H':'struct H : G { @ };',
     'W':'struct W { int v; constexpr operator int() const { return v + 40; } @ };','Q':'template <class T> struct Q { T v; @ };',
     'E':'enum E { e0, e1, e2 };','F':'enum class F : short { f0, f1, f2 };'}
VAL={'A':'M::A{%d}','B':'M::B(%d)','G':'M::G{}','H':'M::H{}','W':'M::W{%d}','Q<int>':'M::Q<int>{%d}','Q<char>':'M::Q<char>{%d}','E':'M::e%d','F':'M::F::f%d',
     'int':'%d','short':'short(%d)','char':'char(%d)','long long':'%dLL','bool':'(%d != 0)','const A*':'&M::oa','const H*':'&M::oh','const int*':'&M::oi'}
class P:
    def __init__(s,r): s.r=r; s.k=0; s.seen=set(); s.known=[x for x in VAL if x.islower() and x!='bool']
    def q(s,t,out):  # a type's name, from outside its namespace
        if not out: return t
        return re.sub(r'\b([ABGHWQEF])\b',r'M::\1',t)
    def read(s,t,p):  # a number out of parameter p of plain type t
        if t in('A','B','W') : return f'{p}.v'
        if t.startswith('Q'): return f'int({p}.v)'
        if t=='const A*': return f'{p}->v'
        if t=='const int*': return f'*{p}'
        if t in('G','H','const H*'): return '0'
        return f'int({p})'
    def param(s,i,out):
        r=s.r; z=r.random(); t=r.choice(s.known); nm=f'p{i}'
        if z<.55:
            w=r.choice(['%s','%s','const %s&','const %s&','%s&&']) if '*' not in t else '%s'
            return None,w%s.q(t,out)+' '+nm,s.read(t,nm)
        T=f'T{i}'
        if z<.8:
            w=r.choice(['%s','%s','const %s&','%s&&'])
            return f'class {T}',w%T+' '+nm,f'int(sizeof({nm}))'
        if z<.87: return f'class {T}',f'const {T}* {nm}',f'int(sizeof(*{nm}))'
        if z<.95 and 'Q<int>' in s.known: return f'class {T}',('M::' if out else '')+r.choice(['Q<%s>','const Q<%s>&'])%T+' '+nm,f'int({nm}.v) * int(sizeof({T}))'
        return None,'...','0'
    def fn(s,name,arity,out,pre='constexpr ',where=''):
        for _ in range(20):  # (none that is there already)
            text,signature=s.fn_once(name,arity,out,pre)
            if (where,signature) not in s.seen: break
        else: return ''
        s.seen.add((where,signature))
        return text
    def fn_once(s,name,arity,out,pre):
        r=s.r; s.k+=1; ps=[s.param(i,out) for i in range(arity)]
        for i,p in enumerate(ps):
            if p[1]=='...': ps=ps[:i+1]; break
        tps=[p[0] for p in ps if p[0]]
        req=''
        if tps and r.random()<.2: req=f'requires (sizeof({tps[-1].split()[-1]}) {r.choice(["> 1","< 4","== 4","!= 1"])}) '
        d=f' + {r.randrange(9)}' 
        h=f'template <{", ".join(tps)}> {req}' if tps else ''
        return f'{h}{pre}int {name}({", ".join(p[1] for p in ps)}) {{ return {s.k}00 + '+' + '.join(p[2] for p in ps)+'; }',(name,re.sub(r'\bM::|\b(const )?(?=\w+ p\d)','',', '.join(p[1] for p in ps)))
    def program(s):
        r=s.r; o='namespace M {\n'; names=['f','g']; order=['E','F']+[c for c in CLS if c not in 'EF']
        ar={x:r.choice([1,1,2]) for x in names}
        def some(k,out,where=''): return ''.join(s.fn(x,ar[x],out,'constexpr ',where)+'\n' for x in r.choices(names,k=k))
        for c in order:
            t=CLS[c]
            if '@' in t:
                x=r.choice(names); add=''
                if r.random()<.35 and c!='Q':
                    s.k+=1; me=c; ps=[r.choice([f'{me} a',f'const {me}& a'])]+(['int'] if ar[x]==2 else [])
                    add=f'friend constexpr int {x}({", ".join(ps)}) {{ return {s.k}00 + {s.read(me,"a")}; }}'
                if r.random()<.5:
                    # member overloads, one of them const or static
                    for m in range(r.choice([1,2,3])):
                        x=s.fn('m',1,False,r.choice(['constexpr ','constexpr ','static constexpr ']),c)
                        add+=' '+(re.sub(r'\) \{ return',') const { return',x) if 'static ' not in x and r.random()<.5 else x)
                t=t.replace('@',add)
            o+=t+'\n'
            s.known+=[x for x in VAL if x==c or x.startswith(c+'<') or x==f'const {c}*']
        o+='constexpr A oa{7}; constexpr H oh{}; constexpr int oi = 9;\n'
        o+=some(r.choice([0,1,2,3]),False,'M')+'}\n'
        o+=some(r.choice([0,1,2]),True)
        callers=[]
        ns=r.choice(['','M','L'])
        o+=f'namespace {ns} {{\n' if ns else ''
        if ns=='L': o+=some(r.choice([0,1]),True,'L')
        for i in range(r.randrange(4,8)):
            x=r.choice(names); two=ar[x]==2
            a=r.choice(['t','t','t','static_cast<const T&>(t)','T(t)','static_cast<T&&>(t)','(t)'])
            b=r.choice(['u','u','U(u)','static_cast<const U&>(u)','0'])
            e=f'{x}({a}, {b})' if two else f'{x}({a})'
            z=r.random()
            if z<.15 and not two: e=f'{x}({x}({a}))'
            elif z<.3: e=f't.m({b})'
            elif z<.4: e=f'static_cast<const T&>(t).m({b})'
            elif z<.45: e=f'T::m({b})'
            kind=r.randrange(4)
            test=f'if constexpr (requires {{ {e}; }}) return {e}; else return -1;'
            if kind==0: test=f'auto l = [&](auto x) {{ if constexpr (requires {{ {e}; }}) return {e} + 0 * int(sizeof x); else return -1; }}; return l(1);'
            fn=f'template <class T, class U> constexpr int c{i}(T t, U u) {{ {test} }}'
            if kind==1: fn=f'template <class T> struct S{i} {{ T t; template <class U> constexpr int call(U u) const {{ {test} }} }}; template <class T, class U> constexpr int c{i}(T t, U u) {{ return S{i}<T>{{t}}.call(u); }}'
            if kind==2: fn=f'template <class T, class U> constexpr int c{i}(T t, U u) {{ int r = 0; for (int k = 0; k < 2; ++k) {{ r = r * 3 + [](T t, U u) {{ {test} }}(t, u); }} return r; }}'
            o+=fn+'\n'; callers.append((ns+'::' if ns else '')+f'c{i}')
        o+='}\n' if ns else ''
        late=some(r.choice([1,2,3]),False,'M')
        o+='namespace M {\n'+late+'}\n'+some(r.choice([0,1]),True)
        uses=[]
        for i in range(r.randrange(8,16)):
            c=r.choice(callers); t=r.choice(list(VAL)); u=r.choice(list(VAL))
            f=lambda x: VAL[x]%r.randrange(3) if '%' in VAL[x] else VAL[x]
            e=f'{c}({f(t)}, {f(u)})'
            o+=f'constexpr int k{i} = {e};\n'
            uses.append(f'printf("%d %d %d ", k{i}, Num<{e}>::value, {e});')
            uses.append(f'{{ {s.q(t,True)} a = {f(t)}; {s.q(u,True)} b = {f(u)}; int x = {c}(a, b); printf("%d", x); }}')
            z=r.random()
            if z<.3: uses.append(f'{{ if constexpr ({e} > 300) printf("y"); else printf("n"); }}')
            elif z<.5: uses.append(f'{{ static int s[{e} + 9]; printf("%d", (int)sizeof s); }}')
            elif z<.7 and t in('G','H'): uses.append(f'[]({s.q(t,True)} a) {{ constexpr int x = {c}(a, {f(u)}); printf("%d", x); }}({f(t)});')
            uses.append('printf("\\n");')
        return o+'int run() {\n'+'\n'.join(uses)+'\nreturn 0; }\n'
for i in range(n):
    print(f'%% {seed}_{i}'); print(PRE+P(random.Random(seed*100003+i)).program())
