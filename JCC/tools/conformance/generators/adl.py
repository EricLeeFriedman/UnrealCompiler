# adl.py SEED N: random programs of friend functions and argument-dependent lookup: functions, templates and operators in
# namespaces (inline, nested, reopened after a template that calls them), friends defined or only declared in classes, class templates and
# nested classes, bases and template arguments of other namespaces; called without a qualifier, "(f)(x)", "f<int>(x)", from namespaces, member
# functions, lambdas, blocks that declare the name, and templates. Each function prints a number of its own. The uses clang 20 refuses are
# taken out before the program is printed (clang++ on PATH is asked).
import random,re,subprocess,sys
from concurrent.futures import ThreadPoolExecutor
PRE='''extern "C" int printf(const char*, ...);
template <class T> struct Sz { static const int v = sizeof(T); }; template <class T> struct Sz<T*> { static const int v = 50 + Sz<T>::v; }; template <class T> struct Sz<const T> { static const int v = 200 + Sz<T>::v; };
template <class T> struct Id { using type = T; }; template <class T> T& ref() { static T t[2] = {}; return t[0]; } template <class T> concept Big = sizeof(T) > 2; inline int num(int n) { return n; } inline int num(const void* p) { return p != nullptr; }
'''
OPS=['+','==','<<','<','*','-']
class P:
    def __init__(s,r): s.r=r; s.n=0; s.cls=[]; s.names=['f','g','h']; s.fnq=[]
    def k(s): s.n+=1; return s.n
    def body(s,i,tn=None): return f'{{ printf("{"t" if tn else "f"}{i}{".%d" if tn else ""} "{", (int)Sz<"+tn+">::v" if tn else ""}); return {i}; }}'
    def par(s,own=None):  # a parameter's type of some class
        r=s.r; c=own if own and r.random()<.7 else (r.choice(s.cls)[0] if s.cls else 'int'); z=r.random()
        return c if z<.25 else f'const {c}&' if z<.55 else f'{c}&' if z<.68 else f'{c}*' if z<.8 else f'const {c}*' if z<.85 else f'{c}&&' if z<.9 else 'int'
    def fn(s,own=None,friend=False,decl_only=False,op=None,name=None):
        r=s.r; i=s.k(); q=r.random(); pre='friend ' if friend else r.choice(['inline ','inline ','static ']); name=name or r.choice(s.names)
        if op or (op is None and r.random()<.2):
            o=op or r.choice(OPS); a=s.par(own)
            if a.endswith('*') or a=='int': a=f'const {own or (r.choice(s.cls)[0] if s.cls else "Glob")}&'
            b=r.choice(['int',s.par(own),s.par(own)]); 
            if r.random()<.2 and q<.8: return f'template <class T> {pre}int operator{o}({a}, {r.choice(["T","const T&","T*"])}) {s.body(i,"T")}'
            return f'{pre}int operator{o}({a}, {b}) {s.body(i)}'
        n=r.choice([1,1,1,2,2,0] if not friend else [1,1,1,2])
        if q<.62:
            a=[s.par(own) for _ in range(n)]; x=', '.join(a)
            if r.random()<.1: x+=(', ' if x else '')+'int = 3'
            elif r.random()<.05: x+=(', ' if x else '')+'...'
            return f'{pre}int {name}({x}) {s.body(i)}'
        t=r.choice([('class T','T'),('class T','const T&'),('class T','T*'),('class T','T&&'),('class T','T&'),('class T, class U','T, U'),('Big T','T'),('class... T','T...'),('class U, class T','T'),('int N, class T','T'),('int N, class T','const T&')])
        x=t[1]
        if '...' not in x and r.random()<.3: x=s.par(own)+', '+x
        return f'template <{t[0]}> {pre}int {name}({x}) '+(s.body(i) if '...' in x or 'T&&' in x else s.body(i,'T'))
    def klass(s,path):
        r=s.r; i=len(s.cls); nm=f'C{i}'; tpl=r.random()<.3; q=f'{path}{nm}'; full=(q+'<'+(r.choice(s.cls)[0] if s.cls and r.random()<.6 else r.choice(['int','char']))+'>') if tpl else q
        kind=r.random()
        if kind<.12 and not tpl:
            s.cls.append((q,'enum')); return f'enum {"class " if r.random()<.5 else ""}{nm} {{ z{i}, y{i} }};',[]
        b=[c for c in s.cls if c[1]=='class' and r.random()<.3][:2]; own=nm+'<Q>' if tpl else nm; st=[f'int v{i}[{i%4+1}];']; later=[]
        s2=s.cls[:]; s.cls.append((q,'class')) if not tpl else None
        for _ in range(r.choice([0,1,1,2,2,3])):
            f=s.fn(own,True)
            if r.random()<.2 and not tpl and 'template' not in f:
                h=f[:f.index(' { ')]; later.append('inline '+h[7:].replace(' = 3','')+' '+f[f.index('{ '):]); f=h.replace('int = 3','int')+';'; later[-1]=later[-1]
            st.append(f)
        if r.random()<.25: st.append(f'struct I {{ int w; {s.fn("I",True) if r.random()<.7 else ""} }};')
        if r.random()<.2: st.append(f'int {r.choice(s.names)}(int) {{ return {s.k()}; }}')
        s.cls=s2+[(full,'class')]
        if 'struct I {' in ' '.join(st): s.cls.append((full+'::I','class'))
        if r.random()<.15 : s.cls.append((f'Id<{full}*>::type','ptr'))
        bs=(' : '+', '.join('public '+x[0] for x in b)) if b else ''
        return (f'template <class Q> ' if tpl else '')+f'struct {nm}{bs} {{ '+' '.join(st)+' };',later
    def ns(s,name,classes=True):
        r=s.r; L=[]; path=name+'::'; inner=r.random(); body=[]
        for _ in range(r.randrange(1,4) if classes else 0):
            if r.random()<.25:
                k=r.choice(['inline namespace v1','namespace d']); p=path+('v1::' if 'v1' in k else 'd::')
                x,later=s.klass(p); body.append(f'{k} {{ {x} {" ".join(later)} {" ".join(s.fn() for _ in range(r.randrange(0,2)))} }}')
            else:
                x,later=s.klass(path); body.append(x+' '+' '.join(later))
            for _ in range(r.choice([0,0,1,1,2])): body.append(s.fn())
        for _ in range(r.randrange(0,3)): body.append(s.fn())
        if s.done and r.random()<.3: q=r.choice(s.done); body.insert(r.randrange(len(body)+1),r.choice([f'using namespace {q};']))
        if name not in s.done: s.done.append(name)
        return f'namespace {name} {{ '+' '.join(body)+' }'
    def build(s):
        r=s.r; s.done=[]; o=['struct Glob { int q; };']; s.cls.append(('Glob','class'))
        for _ in range(r.randrange(0,3)): o.append(s.fn())
        for n in ['a','b','c'][:r.randrange(2,4)]: o.append(s.ns(n))
        for _ in range(r.randrange(0,3)): o.append(s.fn())
        if r.random()<.3: o.append(s.ns(r.choice(s.done)))
        s.late=r.random()<.3  # (functions after the uses: no constraint is asked then, whose answer clang keeps from where it is first asked)
        U=[s.use() for _ in range(70)]
        late=[] if not s.late else [f'namespace {r.choice(s.done)} {{ '+' '.join(s.fn() for _ in range(r.randrange(1,4)))+' }' for _ in range(r.randrange(0,3))]
        if s.late and r.random()<.5: late.append(s.fn())
        return o,U,late
    def arg(s,T=None):
        r=s.r; c=T or r.choice(s.cls)[0]; z=r.random(); d='x' if T else None
        e=f'ref<{c}>()'
        return e if z<.45 else f'&{e}' if z<.6 else f'(const {c}&){e}' if z<.7 else f'({c}&&){e}' if z<.78 else f'(int (*)({c}))nullptr' if z<.8 else r.choice(['1',"'a'"]) if z<.9 else f'({c}**)nullptr' if z<.92 else f'(int {c}::*)nullptr' if z<.93 else e
    def call(s,T=None):
        r=s.r; z=r.random(); n=r.choice(s.names); a=[s.arg(T if r.random()<.8 else None) for _ in range(r.choice([1,1,1,2,2]))]
        if z<.25:
            x,op,y=s.arg(T),r.choice(OPS),r.choice([s.arg(T),"1","2.5"])
            # (No shift by 97, and no order or difference of pointers to different objects.)
            if (op=='<<' and "'a'" in y) or (op in '<-' and y[0] in '&('): op='+'
            return f'{x} {op} {y}'
        a=', '.join(a)
        if z<.72: return f'{n}({a})'
        if z<.77: return f'({n})({a})'
        if z<.85: return f'{n}<{r.choice(["int","7","char*",r.choice(s.cls)[0]])}>({a})'
        if z<.9: return f'{r.choice(s.done+[""])}::{n}({a})'
        if z<.93: return f'operator{r.choice(OPS)}({a}, 1)'
        return f'{n}({n}({a}), {a})'
    def use(s):
        r=s.r; i=s.k(); z=r.random(); pr=lambda e: f'printf("%d ", num({e}));'
        nl='printf("\\n");'
        if z<.3: return f'template <class T> static void u{i}() {{ {pr(s.call("T"))} {nl} }}',f'u{i}<{r.choice(s.cls)[0]}>();'
        if z<.36 and not s.late: return f'template <class T> static auto u{i}(int) -> decltype({s.call("T")}, 0) {{ return 1; }} template <class T> static int u{i}(...) {{ return 2; }}',f'printf("%d\\n", u{i}<{r.choice(s.cls)[0]}>(0));'
        if z<.42 and not s.late: return f'template <class T> concept K{i} = requires {{ {s.call("T")}; }}; static void u{i}() {{ printf("%d %d\\n", '+', '.join(f'(int)K{i}<{c}>' for c in r.sample([c[0] for c in s.cls],2))+'); }',f'u{i}();'
        c=s.call()
        if z<.54: n=r.choice(s.done); return f'namespace {n} {{ inline void u{i}() {{ {pr(c)} {nl} }} }}',f'{n}::u{i}();'
        own=[n for n in s.names if not re.search(n+'<',c)]  # (clang looks by the arguments past a member or a local declaration for "g<7>(x)")
        if z<.7 and not own: return f'static void u{i}() {{ {pr(c)} {nl} }}',f'u{i}();'
        if z<.6: return f'struct Z{i} {{ int {r.choice(own)}(int) {{ return 1; }} void go() {{ {pr(c)} {nl} }} }};',f'Z{i}{{}}.go();'
        if z<.65: return f'struct Z{i} : {r.choice([x[0] for x in s.cls if x[1]=="class"])} {{ void go() {{ {pr(c)} {nl} }} }};',f'Z{i}{{}}.go();'
        if z<.7: return f'static void u{i}() {{ int {r.choice(own)}(int); {pr(c)} {nl} }}',f'u{i}();'
        if z<.76: q=r.choice(s.done); return f'static void u{i}() {{ using {q}::{r.choice(s.names)}; {pr(c)} {nl} }}',f'u{i}();'
        if z<.8: q=r.choice(s.done); return f'static void u{i}() {{ using namespace {q}; {pr(c)} {nl} }}',f'u{i}();'
        if z<.85: return f'static void u{i}() {{ auto l = [](auto x) {{ return {re.sub("ref<[^()]*>[(][)]","x",c,count=1)}; }}; {pr("l(ref<"+r.choice(s.cls)[0]+">())")} {nl} }}',f'u{i}();'
        return f'static void u{i}() {{ {pr(c)} {nl} }}',f'u{i}();'
def valid(o,U,late):
    for _ in range(8):
        base=PRE.count('\n')+len(o); src='\n'.join([PRE.rstrip('\n')]+o+[a for a,b in U]+late+['int run() { '+' '.join(b for a,b in U)+' return 0; }'])
        e=subprocess.run(['clang++','-target','x86_64-pc-windows-msvc','-std=c++20','-w','-ferror-limit=0','-fsyntax-only','-x','c++','-'],input=src,capture_output=True,text=True)
        if e.returncode==0: return src
        bad=set(); rest=False
        for m in re.finditer(r'^<stdin>:(\d+):(\d+): (?:fatal )?error: (.*)',e.stderr,re.M):
            n=int(m.group(1))-base-1
            if 0<=n<len(U): bad.add(n)
            elif n<0 or n<len(U)+len(late): rest=True
            else:  # (in run: a name of a use that failed)
                for q in re.findall(r'[uZK]\d+',src.split('\n')[int(m.group(1))-1][int(m.group(2))-1:][:60])[:1]:
                    for k,(a,b) in enumerate(U):
                        if re.search(q+r'\b',b): bad.add(k)
        if rest and '-v' in sys.argv: print(e.stderr[:1500],file=sys.stderr)
        if rest or not bad: return None
        U=[u for i,u in enumerate(U) if i not in bad]
        if not U: return None
    return None
def main():
    seed,n=int(sys.argv[1]),int(sys.argv[2]); J=[(i,P(random.Random(seed*100003+i)).build()) for i in range(n)]
    with ThreadPoolExecutor(4) as e: R=list(e.map(lambda j: valid(*j[1]),J))
    print(f'// {sum(x is not None for x in R)} of {n}, {sum(x.count(" = 0; }") or len(re.findall("^(?:template|static|namespace|struct).*u[0-9]+[(]|^struct Z",x,re.M)) for x in R if x)} uses',file=sys.stderr)
    for (i,_),x in zip(J,R):
        if x: print(f'%% {seed}_{i}'); print(x)
main()
