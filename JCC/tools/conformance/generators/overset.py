# overset.py SEED N: random programs that give overload sets as arguments: functions, templates, static and other
# members, named through using-declarations, bases, directives and default arguments, given to pointers, references, member pointers,
# classes with constructors and deduced parameters, in and out of templates. Each function prints a number of its own. The uses clang 20
# refuses are taken out before the program is printed (clang++ on PATH is asked).
import random,re,subprocess,sys
from concurrent.futures import ThreadPoolExecutor
PRE='''extern "C" int printf(const char*, ...);
struct S { int v; S(int x = 1) : v(x) {} }; struct D : S { D(int x = 2) : S(x) {} }; enum class E { a = 3, b };
template <class T> struct Tag { static const int id = sizeof(T); }; template <class T> struct Tag<T*> { static const int id = 50 + Tag<T>::id; }; template <class T> struct Tag<const T> { static const int id = 200 + Tag<T>::id; };
template <class T> struct Tag<T&> { static const int id = 400 + Tag<T>::id; }; template <class T> struct Tag<T&&> { static const int id = 800 + Tag<T>::id; }; template <> struct Tag<double> { static const int id = 13; }; template <> struct Tag<unsigned> { static const int id = 14; }; template <> struct Tag<long> { static const int id = 15; }; template <> struct Tag<void> { static const int id = 0; };
template <class T, class U> struct Same { static const bool value = false; }; template <class T> struct Same<T, T> { static const bool value = true; };
template <class T> concept Small = sizeof(T) <= 4; template <class T> concept Num = requires(T t) { t + 1; t * 2; };
template <class T> T val() { return T(1); } template <> S& val<S&>() { static S s(4); return s; } template <> const S& val<const S&>() { static S s(5); return s; } template <> S* val<S*>() { static S s(6); return &s; } template <> const S* val<const S*>() { static S s(6); return &s; } template <> D* val<D*>() { static D s(6); return &s; } template <> int* val<int*>() { static int i; return &i; } template <> const char* val<const char*>() { return "x"; }
template <class R, class... A> int call(R (*f)(A...)) { f(val<A>()...); return 1; } template <class R, class... A> int callr(R (&f)(A...)) { f(val<A>()...); return 2; }
template <class A> int with(int (*f)(A), A a) { return f(a) + 3; } template <class A> int after(A a, int (*f)(A)) { return f(a) + 4; } template <class A> int same(A a, A (*f)(A)) { f(a); return 5; }
template <class F> int any(F f) { return Tag<F>::id; } template <class F, class A> int apply(F f, A a) { return f(a) + 6; } template <class F> int fwd(F&& f) { return 7; }
template <class T> struct Id { using type = T; }; template <class A> int fixed(A a, int (*f)(typename Id<A>::type)) { return f(a) + 8; }
struct Fn { int k; Fn(int (*f)(int)) : k(f(1) + 10) {} Fn(int (*f)(S*)) : k(f(val<S*>()) + 11) {} }; struct FnT { int k; template <class A> FnT(int (*f)(A)) : k(f(val<A>()) + 12) {} }; struct FnE { int k; explicit FnE(int (&f)(double)) : k(f(2.5) + 13) {} FnE(const FnE&) = default; };
struct Ag { int (*f)(int); int (*g)(double); int n; };
static int takes(Fn f) { return f.k; } static int takest(FnT f) { return f.k; } static int two(int (*f)(int)) { return f(1) + 14; } static int two(int (*f)(int, int)) { return f(1, 2) + 15; } static int two(...) { return 16; }
static int sel(int (*f)(char)) { return f('a') + 17; } static int sel(void* p) { return 18; } static int dots(int n, ...) { return 19; }
template <int (*F)(int)> int nt() { return F(1) + 20; } template <int (&F)(double)> int ntr() { return F(1) + 21; } template <auto F> int nta() { return F(1) + 22; } template <class T, int (*F)(T)> struct Hold { static int go() { return F(val<T>()) + 23; } };
template <class C, class R, class... A> int mem(C& c, R (C::*m)(A...)) { (c.*m)(val<A>()...); return 24; } template <class C, class R, class... A> int memc(C& c, R (C::*m)(A...) const) { (c.*m)(val<A>()...); return 25; }
template <class C, class A> int meml(C& c, A a, int (C::*m)(A)) { return (c.*m)(a) + 26; } struct Mf { int k; template <class C> Mf(int (C::*m)(int)) { C c; k = (c.*m)(3) + 27; } };
'''
TY=['int','long','char','double','unsigned','S*','const S*','const S&','S','E','D*','int*','const int&','const char*','bool','short','float']
class P:
    def __init__(s,r): s.r=r; s.n=0; s.sets=[]; s.uses=[]; s.out=[]; s.plain={}
    def k(s): s.n+=1; return s.n
    def ty(s): return s.r.choice(TY[:8] if s.r.random()<.75 else TY)
    def fn(s,name,kind):  # one declaration of a set; kind: free, static, member
        r=s.r; i=s.k(); pre={'free':'static ' if r.random()<.5 else 'inline ','static':'static ','member':''}[kind]; con=' const' if kind=='member' and r.random()<.3 else ''; ne=' noexcept' if r.random()<.15 else ''
        q=r.random()
        if q<.55:
            a=[s.ty() for _ in range(r.choice([1,1,1,1,2,0]))]; ret='int' if r.random()<.88 else r.choice(['long','void','double']); d=''
            ps=', '.join(a); e=r.random()
            if e<.06: ps+=(', ' if ps else '')+'int = 7'
            elif e<.1: ps+=(', ' if ps else '')+'...'
            return f'{pre}{ret} {name}({ps}){con}{ne} {{ printf("f{i} "); {"" if ret=="void" else f"return {i};"} }}'
        t=r.choice([('class T','T'),('class T','T'),('class T','T*'),('class T','const T&'),('class T','T, T'),('class T, class U','T, U'),('class T, int N = 4','T'),('class T, class U = long','T'),('Small T','T'),('Num T','T'),('class... T','T...'),('class T, class... U','T, U...'),('class T','const T*'),('class T','typename Id<T>::type'),('int N','int'),('class R, class T','T'),('class T','T&&'),('class T','T(*)(T)')])
        # g(T) and g(typename Id<T>::type) have one symbol for the same T: clang refuses a program that makes both, or, where a template
        # uses one of them, silently keeps the first.
        if t[1] in('T','typename Id<T>::type') and t[0] in('class T','Small T','Num T') and s.plain.setdefault(name,t[1])!=t[1]: t=('class T','const T*')
        ret='R' if 'class R' in t[0] else r.choice(['int']*8+['T'] if 'T' in t[1] and '...' not in t[1] and t[0][:3] not in('int',) else ['int'])
        body={'R':'return R();','T':'return T();'}.get(ret,f'return {i};'); tn='sizeof...(T)' if t[0].startswith('class... T') else 'N' if t[0].startswith('int N') else 'Tag<T>::id'
        req=r.choice([' requires (sizeof(T) > 2)',' requires Num<T>']) if r.random()<.1 and 'T' in t[0] and '...' not in t[0] else ''
        return f'template <{t[0]}> {pre}{ret} {name}({t[1]}){con}{ne}{req} {{ printf("t{i}.%d ", (int){tn}); {body} }}'
    def build(s):
        r=s.r; o=s.out; free=[]; cls=[]
        for i in range(r.randrange(2,4)):
            ns=f'n{i}'; name=r.choice(['f','g','f','h']); o.append(f'namespace {ns} {{ '+' '.join(s.fn(name,'free') for _ in range(r.randrange(1,5)))+' }'); free.append((f'{ns}::{name}',name))
        names=['f','g','h','q']
        for name in names[:r.randrange(1,4)]:
            x=[s.fn(name,'free') for _ in range(r.randrange(0,4))]
            for q,n in free:
                if n==name and r.random()<.6: x.insert(r.randrange(len(x)+1),f'using {q};')
            if x:
                for l in x: o.append(l)
                free.append((name,name)); free.append(('::'+name,name))
        if r.random()<.4 and len(free)>1:
            q=[a for a in free if a[0].startswith('n')]; w=r.choice(q); o.append(f'namespace w {{ using {w[0]}; {s.fn(w[1],"free")} namespace deep {{ {s.fn(w[1],"free")} using w::{w[1]}; }} }}'); free+= [('w::'+w[1],w[1]),('w::deep::'+w[1],w[1])]
            if r.random()<.5: o.append('namespace al = w::deep;'); free.append(('al::'+w[1],w[1]))
        for i in range(r.randrange(1,4)):
            c=f'C{i}'; b=[x for x in cls if r.random()<.6][:2]; m=r.choice(['m','s','m','k']); st=[]
            kind='static' if m=='s' else 'member'
            for _ in range(r.randrange(1,4)): st.append(s.fn(m,kind if r.random()<.85 else 'static'))
            for x in b:
                for y in x[1]:
                    if r.random()<.5: st.append(f'using {x[0]}::{y};')
            tpl=r.random()<.25; ms={m}|{y for x in b for y in x[1]}
            bs=(' : '+', '.join('public '+x[0] for x in b)) if b else ''
            o.append((f'template <class Q> struct {c}t{bs} {{ ' if tpl else f'struct {c}{bs} {{ ')+' '.join(st)+' };'+(f' using {c} = {c}t<long>;' if tpl else '')); cls.append((c,sorted(ms)))
        s.free=free; s.cls=cls
        U=[s.use() for _ in range(32)]
        return o,U
    def ref(s):
        r=s.r; k=r.random()
        if k<.62 or not s.cls: q,n=r.choice(s.free)
        else:
            c,ms=r.choice(s.cls); n=r.choice(ms); q=f'{c}::{n}' if r.random()<.75 else f'({c}()).{n}'
        if r.random()<.18: q+=r.choice(['<int>','<long>','<double>','<S*>','<>','<int, int>','<char>','<3>'])
        z=r.random(); return ('&'+q) if z<.45 else f'({q})' if z<.5 else q
    def use(s):
        r=s.r; f=s.ref(); a=s.ty(); b=s.ty(); i=s.k(); v=f'val<{a}>()'; c=r.choice(s.cls)[0]
        if r.random()<.35 and s.cls:
            c,ms=r.choice(s.cls); m=f'&{c}::{r.choice(ms)}'; 
            if r.random()<.12: m+=r.choice(['<int>','<double>'])
            q=r.choice(['mem({c}(), {m})','{ {c} x; printf("%d ", mem(x, {m})); }','{ {c} x; printf("%d ", memc(x, {m})); }','{ {c} x; printf("%d ", meml(x, {v}, {m})); }','{ int ({c}::*p)({a}) = {m}; {c} x; printf("%d ", (x.*p)({v})); }','{ int ({c}::*p)({a}) const = {m}; const {c} x{}; printf("%d ", (x.*p)({v})); }','{ int ({c}::*p)({a}); p = {m}; {c} x; printf("%d ", (x.*p)({v})); }','{ {c} x; printf("%d ", (x.*static_cast<int ({c}::*)({a})>({m}))({v})); }','{ Mf x({m}); printf("%d ", x.k); }','{ Mf x = {m}; printf("%d ", x.k); }','{ int (*p)({a}) = {m}; printf("%d ", p({v})); }','{ {c} x; auto p = {m}; printf("%d ", (x.*p)({v})); }','{ {c} x; printf("%d ", x.{n}({v})); }'])
            q=q.replace('{c}',c).replace('{m}',m).replace('{a}',a).replace('{v}',v).replace('{n}',m.split('::')[1])
        else:
            q=r.choice(['call({f})','callr({f})','with({f}, {v})','after({v}, {f})','same({v}, {f})','any({f})','apply({f}, {v})','fwd({f})','fixed({v}, {f})','takes({f})','takest({f})','Fn({f}).k','Fn{{f}}.k','FnT({f}).k','FnE({f}).k','two({f})','sel({f})','dots(1, {f})','nt<{f}>()','ntr<{f}>()','nta<{f}>()','Hold<{a}, {f}>::go()','static_cast<int (*)({a})>({f})({v})','((int (*)({a})){f})({v})',
              '{ int (*p)({a}) = {f}; printf("%d ", p({v})); }','{ int (&p)({a}) = {f}; printf("%d ", p({v})); }','{ int (*p)({a}) = nullptr; p = {f}; printf("%d ", p({v})); }','{ int (*p)({a}, {b}) = {f}; printf("%d ", p({v}, val<{b}>())); }','{ int (*const p[])({a}) = {{f}, {g}}; printf("%d ", p[0]({v}) + p[1]({v})); }','{ Ag g{{f}, {g}, 3}; printf("%d ", g.f(1) + g.g(2)); }','{ Fn x = {f}; printf("%d ", x.k); }','{ Fn x{{f}}; printf("%d ", x.k); }','{ const Fn& x = {f}; printf("%d ", x.k); }','{ FnE x({f}); printf("%d ", x.k); }','{ auto p = {f}; printf("%d ", p({v})); }','{ auto* p = {f}; printf("%d ", p({v})); }',
              '{ struct L { static int d(int (*p)({a}) = {f}) { return p({v}); } }; printf("%d ", L::d()); }','{ struct L { int (*p)({a}) = {f}; } x; printf("%d ", x.p({v})); }','{ struct L { int (*p)({a}); L() : p({f}) {} } x; printf("%d ", x.p({v})); }','{ auto l = []() -> int (*)({a}) { return {f}; }; printf("%d ", l()({v})); }','{ int (*p)({a}) = {f}; printf("%d ", p == {f}); }','{ int (*p)({a}) = x0 ? {f} : nullptr; printf("%d ", p({v})); }','{ int (*p)({a}) = x0 ? {f} : {g}; printf("%d ", p({v})); }','{ auto* p = new (int (*)({a}))({f}); printf("%d ", (*p)({v})); }','{ auto l = [p = static_cast<int (*)({a})>({f})] { return p({v}); }; printf("%d ", l()); }','printf("%d ", (int)Same<decltype({f}), int (*)({a})>::value)','{ using {u}; printf("%d ", {w}({v})); }','{ using {u}; printf("%d ", call({w})); }','{ using {u}; int (*p)({a}) = {w}; printf("%d ", p({v})); }','(int)noexcept({f}({v}))','{f}({v})'])
            u=r.choice([x for x in s.free if '::' in x[0] and x[0][0]!=':'])
            if '{f}>' in q or 'decltype({f})' in q: f=re.sub(r'\((\w+)\(\)\)\.',r'\1::',f)  # (no member of an object as a template argument, nor its decltype, a reference for clang)
            q=q.replace('{f}',f).replace('{g}',s.ref()).replace('{a}',a).replace('{b}',b).replace('{v}',v).replace('{u}',u[0]).replace('{w}',u[1])
        if not q.startswith('{') and not q.startswith('printf'): q=f'printf("%d ", {q})'
        z=r.random()
        if z<.25: return f'template <class T> static void u{i}(T x0) {{ {q}; printf("\\n"); }}',f'u{i}(1);'
        if z<.35:
            q2=q.replace('('+a+')','(T)') if a in('int','long','double','char') else q
            return f'template <class T> static void u{i}(int x0) {{ {q2}; printf("\\n"); }}',f'u{i}<{a}>(1);'
        if z<.42: return f'struct Z{i} {{ int x0; void go() const {{ {q}; printf("\\n"); }} }};',f'Z{i}{{1}}.go();'
        return f'static void u{i}(int x0) {{ {q}; printf("\\n"); }}',f'u{i}(1);'
def valid(o,U):
    for _ in range(8):
        L=[PRE.rstrip('\n')]+o; base=PRE.count('\n')+len(o); src='\n'.join(L+[a for a,b in U]+['int run() { '+' '.join(b for a,b in U)+' return 0; }'])
        e=subprocess.run(['clang++','-target','x86_64-pc-windows-msvc','-std=c++20','-Wno-everything','-Werror=cast-function-type-strict','-ferror-limit=0','-fsyntax-only','-x','c++','-'],input=src,capture_output=True,text=True)
        if e.returncode==0: return src
        bad=set()
        for m in re.finditer(r'^<stdin>:(\d+):\d+: (\w+)',e.stderr,re.M):
            n=int(m.group(1))-base-1
            if 0<=n<len(U): bad.add(n)
        if not bad: return None
        U=[u for i,u in enumerate(U) if i not in bad]
        if not U: return None
    return None
def main():
    seed,n=int(sys.argv[1]),int(sys.argv[2]); J=[]
    for i in range(n):
        for t in range(1): J.append((i,P(random.Random(seed*100003+i)).build()))
    with ThreadPoolExecutor(4) as e: R=list(e.map(lambda j: valid(*j[1]),J))
    print(f'// {sum(x is not None for x in R)} of {n}',file=sys.stderr)
    for (i,_),x in zip(J,R):
        if x: print(f'%% {seed}_{i}'); print(x)
main()
