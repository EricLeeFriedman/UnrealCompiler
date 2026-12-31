# special_members.py SEED N: classes with virtual and plain bases, members that tell how they are copied, moved and assigned, constructors and
# operator= brought in by using-declarations, special members declared, defaulted or deleted: what each statement calls, and whether it can be written
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...); typedef __builtin_va_list va_list;
unsigned h = 7; void ev(int k, int v) { h = h * 31 + k * 7 + v; } int live;
struct M { int m; M(int x = 3) : m(x) { ev(1, x); ++live; } M(const M& o) : m(o.m + 1) { ev(2, m); ++live; } M(M&& o) : m(o.m + 2) { o.m = 0; ev(3, m); ++live; } M& operator=(const M& o) { m = o.m + 3; ev(4, m); return *this; } M& operator=(M&& o) { m = o.m + 4; o.m = 1; ev(5, m); return *this; } ~M() { ev(6, m); --live; } };
struct O { int m; O(int x = 4) : m(x) { ev(7, x); } O(O&& o) : m(o.m + 2) { o.m = 0; ev(8, m); } O& operator=(O&& o) { m = o.m + 4; o.m = 1; ev(9, m); return *this; } ~O() { ev(10, m); } };
struct K { int m; K(int x = 5) : m(x) { ev(11, x); } K(const K& o) : m(o.m + 1) { ev(12, m); } K& operator=(const K& o) { m = o.m + 3; ev(13, m); return *this; } };
struct P { int m; P(int x = 6) : m(x) {} };
template <class T> T&& mv(T& x) { return static_cast<T&&>(x); }
// (Asked of "new T(x)", which clang refuses where the inherited constructor is deleted.)
template <class T, class U, class F> void with(int x, int y, F f) { if constexpr (requires { new T(x); new U(y); }) { T a(x); U b(y); f(a, b); } else ev(61, x); }
'''
def cls(R,i,made):
    n=f'C{i}'; bases=[]; o=[]
    for b in R.sample(made,min(len(made),R.choice([0,1,1,1,2]) if made else 0)):
        if any(b in d['all'] or d['n'] in b_all for d in bases for b_all in [[]]): continue
        bases.append(b)
    keep=[]
    for b in bases:
        if any(b['n'] in c['all'] or c['n'] in b['all'] for c in keep): continue
        if any(set(b['all'])&set(c['all']) for c in keep): continue  # (a base that is there twice)
        keep.append(b)
    bases=[(b,R.random()<.4) for b in keep]
    head=', '.join(('virtual ' if v else '')+R.choice(['','public ']).strip()+' '+b['n'] for b,v in bases)
    allb=[]; virt=[]
    for b,v in bases:
        for x in b['all']+[b['n']]:
            if x not in allb: allb.append(x)
        for x in b['virt']+([b['n']] if v else []):
            if x not in virt: virt.append(x)
    mem=R.choice(['M','M','O','K','P']); two=R.random()<.3
    inits=[x+'(x + %d)'%(k+1) for k,x in enumerate(virt)]+[f'{b["n"]}(x)' for b,v in bases if not v]
    init=lambda arg: ', '.join(inits+[f'f{i}({arg})'])
    inherit=[b for b,v in bases if R.random()<.55]
    for b in inherit: o.append(f'using {b["n"]}::{b["n"]};')
    if not inherit or R.random()<.3: o.append(f'{n}(int x) : {init("x + 9")} {{ ev(20, {i}); }}')
    if not inherit and R.random()<.5 or R.random()<.15: o.append(f'{n}(int x, int y) : {init("x * y")} {{ ev(21, y); }}')
    if R.random()<.15: o.append(f'{n}(char x, ...) : {init("x")} {{ va_list ap; __builtin_va_start(ap, x); ev(22, x == 99 ? __builtin_va_arg(ap, int) : 0); __builtin_va_end(ap); }}')
    if R.random()<.15: o.append(f'template <class U> {n}(U* p, int x) : {init("*p")} {{ ev(23, x); }}')
    if R.random()<.3: o.append(f'{n}() : {n}({i}) {{}}' if not inherit else f'{n}() = default;')
    for b,v in bases:
        if R.random()<.35: o.append(f'using {b["n"]}::operator=;')
    if R.random()<.45:
        for k,(sig,body) in enumerate([(f'{n}(const {n}& o)',None),(f'{n}({n}&& o)',None),(f'{n}& operator=(const {n}& o)',f'{{ f{i} = o.f{i}; ev(26, {i}); return *this; }}'),(f'{n}& operator=({n}&& o)',f'{{ ev(27, {i}); return *this; }}')]):
            c=R.random()
            if c<.4: o.append(sig.replace(' o)',')')+' = default;')
            elif c<.45: o.append(sig.replace(' o)',')')+' = delete;')
            elif c<.55 and body: o.append(f'{sig} {body}')
    if R.random()<.25: o.append(f'{n}& operator=(int x) {{ f{i} = {mem}(x); ev(28, x); return *this; }}')
    if R.random()<.12: o.append(f'template <class U> {n}& operator=(const U& x) {{ ev(29, sizeof(U)); return *this; }}')
    if R.random()<.3: o.append(R.choice([f'~{n}() {{ ev(30, f{i}.m); }}',f'virtual ~{n}() {{ ev(31, {i}); }}',f'virtual ~{n}() = default;']))
    if R.random()<.3: o.append(f'virtual int v{i}() {{ return f{i}.m; }}')
    R.shuffle(o)
    o.insert(R.randint(0,len(o)),f'{mem} f{i}'+R.choice([';',';','{8};' if False else ';'])+(f' int g{i} = {i};' if two else ''))
    see=' '.join([f'ev(40, f{x[1:]}.m);' for x in allb]+[f'ev(41, f{i}.m);'])
    made.append(dict(n=n,all=allb,virt=virt))
    return f'struct {n}{" : "+head if head else ""} {{ {" ".join(o)} void see{i}() {{ {see} }} }};'
def gen(R):
    made=[]; o=[PRE]
    n=R.randint(2,5)
    for i in range(n): o.append(cls(R,i,made))
    names=[m['n'] for m in made]
    ops=[]
    for k in range(R.randint(5,10)):
        T=R.choice(names[-2:]+names); U=R.choice(names); i=T[1:]
        val=R.choice(['3','3, 4',"'c', 5",'&n, 2','','n','1.5','3L',f'{U}(6)','S','mv(S)','{7}','{2, 3}'])
        src=lambda: R.choice(['3','{4}','{3, 4}','{}','S','mv(S)',f'{U}(5)',f'{U}{{5, 2}}','{S}','{mv(S)}','x','mv(x)','static_cast<const S_&>(S)','2.5f'])
        c=R.randrange(8)
        stm={0:lambda: f'T y({val}); y.see{i}();' if val else f'T y; y.see{i}();',1:lambda: f'T y = {src()}; y.see{i}();',2:lambda: f'x = {src()}; x.see{i}();',3:lambda: f'x = {src()}; x.see{i}();',
             4:lambda: f'auto f = [](T a, const T& b = 8) {{ a.see{i}(); ev(50, sizeof(b)); }}; f({src()});',5:lambda: f'T* p = new T{{{val}}}; p->see{i}(); delete p;',
             6:lambda: f'T y[2] = {{{src()}, {src()}}}; y[1].see{i}();',7:lambda: f'auto f = [](int n) -> T {{ return {src().replace("x","T(n)").replace("S_","T").replace("S","T(n + 1)")}; }}; T y = f(5); y.see{i}();'}[c]()
        parts=[s.strip()+';' for s in stm.split(';') if s.strip()]
        first=stm if c not in(4,7) else stm
        # (Whether it can be written is asked of the expression alone.)
        ask={0:f'T({val})' if val and '{' not in val else (f'T{val}' if val else 'T()'),5:f'new T{{{val}}}'}.get(c)
        if ask is None:
            if c in (2,3): ask=stm.split(';')[0]
            else: continue_with=None; ask=f'take<T>({src()})'; stm=f'take<T>(ARG); if constexpr (requires {{ new T(3); }}) {{ T y(T({R.randint(1,9)})); y.see{i}(); }}'.replace('ARG',ask[len("take<T>("):-1])
        guard=R.random()<.93
        body=f'if constexpr (requires {{ {ask}; }}) {{ {stm} }} else ev(60, {k});' if guard else stm
        o.append(f'template <class T, class S_> void op{k}(T& x, S_& S) {{ int n = 5; ev(70, {k}); {body} }}')
        ops.append(f'with<{T}, {U}>({R.randint(1,9)}, {R.randint(1,9)}, [](auto& a, auto& b) {{ op{k}(a, b); a.see{i}(); b.see{U[1:]}(); }}); printf("%u ", h);')
    o.insert(1,'template <class T> void take(T a) { ev(80, sizeof(a)); }')
    if R.random()<.5:
        T=R.choice(names); i=T[1:]
        ops.append(f'with<{T}, {T}>(2, 5, [](auto& a, auto& b) {{ if constexpr (requires {{ a = mv(b); }}) a = mv(b); a.see{i}(); }});')
    o.append('int run() { '+' '.join(ops)+' printf("%d", live); return h % 100003; }')
    return '\n'.join(o)
for i in range(N):
    print(f'%% s{seed}_{i}'); print(gen(random.Random(seed*1000003+i)))
