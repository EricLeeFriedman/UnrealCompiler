# copies.py SEED COUNT: random classes with copy and move constructors and assignments of every kind, and aggregates and derived
# classes made of them, copied, moved and assigned: which functions run, in order.
import random,subprocess,sys,concurrent.futures as cf
random.seed(int(sys.argv[1])); N=int(sys.argv[2])
def leaf(r,n):
    c=[];a=[]
    opts=[(f"{n}(const {n}&)",'c'),(f"{n}({n}&)",'n'),(f"{n}({n}&&)",'m'),(f"{n}(const {n}&&)",'k')]
    o=[x for x in opts if r.random()<.55]
    b=[f"{n}() {{}}"]
    for i,(d,t) in enumerate(o): b.append(d+(f" {{ log({ord(t)}); }}"))
    if r.random()<.25: b.append(f"template <class T> {n}(T&&) requires (sizeof(T) == sizeof(int)) {{ log(77 + __is_lvalue_reference(T)); }}")
    ao=[(f"operator=(const {n}&)",1),(f"operator=({n}&)",2),(f"operator=({n}&&)",3),(f"operator=(const {n}&&)",4)]
    for d,t in ao:
        if r.random()<.5: b.append(f"{n}& {d} {{ log({t}); return *this; }}")
    if r.random()<.3: b.append(f"~{n}() {{ log(9); }}")
    return f"struct {n} {{ int v = 1; {' '.join(b)} }};"
# `templated`: a leaf has the constructor template. (clang copies trivially copyable members that stand together as bytes, so that one
# "template <class T> L(T&&)" would win for, a mutable one, is not asked: a shortcut of clang's own.)
def agg(r,n,prev,templated):
    ps=[]; bases=r.sample(prev,r.randint(0,min(2,len(prev))))
    for i in range(r.randint(1,3)):
        t=r.choice(prev); q=r.choice(['','','','mutable ','const ']) 
        if q=='mutable ' and templated: q=''
        arr=r.choice(['','','[2]'])
        if r.random()<.2: ps.append(f"struct {{ {t} an{i}; int w{i} = 3; }};")
        else: ps.append(f"{q}{t} m{i}{arr};")
    sp=[]
    x=r.random()
    if x<.25: sp=[f"{n}() = default;",f"{n}(const {n}&) = default;"]
    elif x<.4: sp=[f"{n}() = default;",f"{n}({n}&) = default;"]
    elif x<.5: sp=[f"{n}() = default;",f"{n}({n}&&) = default;",f"{n}(const {n}&) = default;",f"{n}& operator=({n}&&) = default;"]
    elif x<.6: sp=[f"~{n}() {{ log(11); }}"]
    v='virtual ' if r.random()<.1 else ''
    return f"struct {n}{' : ' if bases else ''}{', '.join(v+b for b in bases)} {{ {' '.join(ps)} {' '.join(sp)} {n}(int*****, int) {{}} {n+'() = default;' if not any(x.startswith(n+'() ') for x in sp) else ''} }};"
def prog(r):
    L=["unsigned h = 7; void log(int x) { h = h * 31 + x; }"]; prev=[]
    for i in range(3): L.append(leaf(r,f"L{i}")); prev.append(f"L{i}")
    ag=[]
    for i in range(3): L.append(agg(r,f"G{i}",prev,any('template <class T>' in x for x in L))); prev.append(f"G{i}"); ag.append(f"G{i}")
    T=ag[-1] if r.random()<.6 else r.choice(prev)
    st=[f"{T} b = a;",f"{T} b = static_cast<{T}&&>(a);",f"const {T} c; {T} b = c;",f"const {T} c; {T} b = static_cast<const {T}&&>(c);",f"{T} b; b = a;",f"{T} b; b = static_cast<{T}&&>(a);",f"const {T} c; {T} b; b = c;",f"const {T} c; {T} b; b = static_cast<const {T}&&>(c);",f"auto l = [a] {{ return a; }}; auto l2 = l; auto l3 = static_cast<decltype(l)&&>(l); l3();",f"auto f = []({T} x) -> {T} {{ return x; }}; f(a);",f"struct Loc {{ {T} q; }} z; Loc y = z; Loc x = static_cast<Loc&&>(z);"]
    return "\n".join(L)+f"\nint run() {{ {{ {T} a; log(100); {r.choice(st)} log(200); }} return (int)(h & 0x7fffffff); }}"
def one(seed):
    r=random.Random(seed)
    for t in range(60):
        p=prog(r)
        if subprocess.run(["clang++","-std=c++20","-fsyntax-only","-w","--target=x86_64-pc-windows-msvc","-xc++","-"],input=p.encode(),capture_output=True).returncode==0: return p
with cf.ThreadPoolExecutor(4) as ex:
    for i,p in enumerate(ex.map(one,[random.random() for _ in range(N)])):
        if p: print(f"%% s{i}\n{p}")
