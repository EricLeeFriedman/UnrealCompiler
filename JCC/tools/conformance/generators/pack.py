# pack.py SEED N: random programs of parameter packs
import tempfile, random, re, subprocess, sys, os
PRE='''extern "C" int printf(const char*, ...);
namespace std { using size_t = decltype(sizeof(0)); template <class T, T... I> struct integer_sequence { static constexpr size_t size() { return sizeof...(I); } }; template <size_t... I> using index_sequence = integer_sequence<size_t, I...>; template <size_t N> using make_index_sequence = __make_integer_seq<integer_sequence, size_t, N>; template <class... T> using index_sequence_for = make_index_sequence<sizeof...(T)>; }
struct S { int v; constexpr S(int x = 0) : v(x) { p(100); } constexpr S(const S& o) : v(o.v) { p(200); } constexpr S(S&& o) : v(o.v) { o.v = -1; p(300); } constexpr S& operator=(const S& o) { v = o.v; p(400); return *this; } constexpr S& operator=(S&& o) { v = o.v; o.v = -1; p(500); return *this; } constexpr ~S() { p(600); } constexpr void p(int n) const { if (!__builtin_is_constant_evaluated()) printf("%d.", n + v); } };
constexpr int val(const S& s) { return s.v; } constexpr int val(int v) { return v; } constexpr int val(char c) { return c; } constexpr int val(double d) { return (int)(d * 2); } constexpr int val(const char* s) { return *s; } constexpr int val(long long v) { return (int)v + 1; }
constexpr S operator+(const S& a, const S& b) { return S(a.v + b.v); } constexpr S operator+(const S& a, int b) { return S(a.v + b); }
int t(int n) { printf("t%d ", n); return n; }
template <class T> T&& fwd(__remove_reference_t(T)& x) { return static_cast<T&&>(x); }
template <class T> __remove_reference_t(T)&& mov(T&& x) { return static_cast<__remove_reference_t(T)&&>(x); }
template <class T> constexpr int id = 1; template <> constexpr int id<int> = 2; template <> constexpr int id<char> = 3; template <> constexpr int id<double> = 4; template <> constexpr int id<S> = 5; template <> constexpr int id<const char*> = 6; template <> constexpr int id<long long> = 7;
template <class T> constexpr int id<T&> = 10 + id<T>; template <class T> constexpr int id<T&&> = 20 + id<T>; template <class T> constexpr int id<const T> = 40 + id<T>;
template <class...> struct List {}; template <class... T> constexpr int id<List<T...>> = ((id<T> * 3) + ... + 1000);
template <int... I> struct Ints { static constexpr int sum = (I + ... + 0); };
template <int N, class T> struct Leaf { T x; }; 
template <class Seq, class... T> struct TupBase; template <std::size_t... I, class... T> struct TupBase<std::index_sequence<I...>, T...> : Leaf<I, T>... { template <class... U> TupBase(int, U&&... u) : Leaf<I, T>{fwd<U>(u)}... {} };
template <class... T> struct Tup : TupBase<std::index_sequence_for<T...>, T...> { using B = TupBase<std::index_sequence_for<T...>, T...>; template <class... U> Tup(U&&... u) : B(0, fwd<U>(u)...) {} };
template <int I, class T> T& get(Leaf<I, T>& l) { return l.x; } template <int I, class T> const T& get(const Leaf<I, T>& l) { return l.x; }
template <class... F> struct Over : F... { using F::operator()...; }; template <class... F> Over(F...) -> Over<F...>;
template <class F, class... T> struct Bind { F f; Tup<T...> t; template <std::size_t... I, class... U> int call(std::index_sequence<I...>, U&&... u) { return f(get<I>(t)..., fwd<U>(u)...); } template <class... U> int operator()(U&&... u) { return call(std::index_sequence_for<T...>{}, fwd<U>(u)...); } };
template <class T, class... R> constexpr int first(const T& a, const R&...) { return val(a); }
template <class T> constexpr int last(const T& a) { return val(a); } template <class T, class... R> constexpr int last(const T&, const R&... r) { return last(r...); }
void show() {} template <class T, class... R> void show(const T& a, const R&... r) { printf("%d ", val(a)); show(r...); }
template <template <class...> class... C> struct Tpl { template <class... T> static constexpr int n = (id<C<T...>> + ... + 0); };
template <class... T> int cvar(T... x) { return sizeof...(x); }'''
OPS=['+','-','*','&','|','^',',','&&','||','<','==']
def prog(R):
    decls=[];fs=[]
    vals=lambda: R.choice([lambda:str(R.randint(1,9)),lambda:f"'{R.choice('abc')}'",lambda:f'{R.randint(1,9)}.5',lambda:f'S({R.randint(1,9)})',lambda:f'"{R.choice("xyz")}q"',lambda:f'{R.randint(1,9)}LL',lambda:'s',lambda:'cs',lambda:'i'])()
    args=lambda lo=0,hi=5: ', '.join(vals() for _ in range(R.randint(lo,hi)))
    ty=lambda: R.choice(['int','char','double','S','const char*','long long','S&','const S&','int&','List<int, S>','List<>'])
    def elem(p='a'):   # an expression naming the pack a (of T) and maybe its types or indexes
        return R.choice([f'val({p})',f'val({p}) + id<T>',f'(int)sizeof(T)',f't(val({p}))',f'val({p}) * k',f'id<decltype({p})>',f'id<decltype(({p}))>',f'(val({p}) > 3 ? k : val({p}))',f'[&] {{ return val({p}) + k; }}()',f'[={R.choice(["",", &k"])}]() mutable {{ return val({p}) + ++{R.choice(["k","k"])}; }}()' if False else f'[=] {{ return val({p}) - k; }}()',f'[](const auto& q) {{ return val(q) + id<T>; }}({p})',f'first({p}, a...)',f'last(a..., {p})',f'(int)sizeof...(a) + val({p})',f'Ints<id<T>, (int)sizeof...(T)>::sum',f'[&](auto... z) {{ return (val(z) + ... + val({p})); }}(a...)'])
    def fold(e):
        o=R.choice(OPS); w='' 
        if o in '-*' and R.random()<.5: pass
        f=R.randint(0,3)
        init=R.choice(['k','1','t(7)'])
        if f==0 and o in(',','&&','||'): return f'(({e}) {o} ...)' if o!=',' else f'(({e}) , ... , 0)'
        if f==1 and o in(',','&&','||'): return f'(... {o} ({e}))' if o!=',' else f'(0 , ... , ({e}))'
        return f'(({e}) {o} ... {o} {init})' if f%2 else f'({init} {o} ... {o} ({e}))'
    n=16
    for q in range(n):
        P=R.choice(['T... a','T&&... a','const T&... a','T... a']); k='int k = 3;'; use='fwd<T>(a)' if '&&' in P else R.choice(['a','a','mov(a)'] if 'const' not in P else ['a'])
        kind=R.randint(0,27); H='template <class... T> '; call=None
        if kind<=3: body=f'{k} return {fold(elem())};'
        elif kind==4: body=f'{k} int arr[] = {{ 0, {elem()}... }}; int r = 0; for (int x : arr) r = r * 3 + x; return r;'
        elif kind==5: body=f'{k} auto l = [{R.choice(["...b = a","...b = "+use,"&...b = a","=, ...b = a","k, ...b = a"])}]{R.choice([""," mutable"]) if False else "()"} {{ return ({elem("b").replace("a...","b...").replace("k","3") } + ... + 0); }}; return l() + l();'
        elif kind==6: body=f'{k} Tup<T...> u({use}...); return [&]<std::size_t... I>(std::index_sequence<I...>) {{ return {fold(R.choice(["val(get<I>(u))","val(get<I>(u)) * (int)(I + 1)","t((int)I)","val(get<sizeof...(I) - 1 - I>(u))"]))}; }}(std::index_sequence_for<T...>{{}});'
        elif kind==7: body=f'{k} show({R.choice([use+"...", "a..., "+use+"...", elem()+"...","0, a...", "a..., 5"])}); return sizeof...(T);'
        elif kind==8:
            sz=R.randint(1,3); body=f'{k} auto o = Over{{ {", ".join(f"[&](const {x}& z) {{ return val(z) * {R.randint(2,5)} + k; }}" for x in R.sample(["int","char","double","S","const char*","long long"],6))} }}; return (o(a) + ... + 0);'
            body=body.replace('const const char*&','const char* const&')
        elif kind==9: body=f'{k} auto f = [&](const auto&... z) {{ return (val(z) + ... + k) * 10 + (int)sizeof...(z); }}; Bind<decltype(f), T...> b{{f, {{{use}...}}}}; return b({args(0,3).replace("cs","2").replace("s","3").replace("i","4") if True else ""});'
        elif kind==10: # pack of packs
            decls.append(f'template <class L> struct Un{q}; template <class... T> struct Un{q}<List<T...>> {{ template <class... U> static int go(U&&... u) {{ return ((id<T> * 7 + val(u)) + ... + 0); }} template <class... U> static constexpr int both = ((id<T> * 10 + id<U>) + ... + 0); }};')
            m=R.randint(1,4); ts=[ty() for _ in range(m)]
            fs.append(f'printf("%d %d ", Un{q}<List<{", ".join(ts)}>>::go({", ".join(vals() for _ in range(m))}), Un{q}<List<{", ".join(ts)}>>::both<{", ".join(ty() for _ in range(m))}>);'); continue
        elif kind==11:
            decls.append(f'template <class... T> struct Sp{q} {{ static constexpr int n = 1000; }}; template <class A, class... T> struct Sp{q}<A, T...> {{ static constexpr int n = id<A> + 2 * Sp{q}<T...>::n % 1009; }}; template <class A, class... T> struct Sp{q}<A&, T...> {{ static constexpr int n = 7 * sizeof...(T) + Sp{q}<T..., A>::n % 1013; }}; template <class... T, class... U> struct Sp{q}<List<T...>, List<U...>> {{ static constexpr int n = id<List<U..., T...>>; }}; template <> struct Sp{q}<> {{ static constexpr int n = 3; }};')
            fs.append(f'printf("%d %d ", Sp{q}<{", ".join(ty() for _ in range(R.randint(0,4)))}>::n, Sp{q}<List<{ty()}, {ty()}>, List<{ty()}>>::n);'); continue
        elif kind==12:
            a0=R.randint(0,3)
            decls.append(f'template <class... A, class... B> int two{q}(List<A...>, B&&... b) {{ int k = 2; int r = (id<A> + ... + 0) * 100; ((r = r * 3 + id<B>), ...); ((r += {R.choice(["val(b)","t(val(b))","id<decltype(b)>"])}), ...); return r + (int)sizeof...(A) * k; }} template <class... T, int... N> int arr{q}(const T (&...x)[N]) {{ return ((val(x[N - 1]) * N) + ... + 0); }}')
            fs.append(f'printf("%d ", two{q}(List<{", ".join(ty() for _ in range(a0))}>{{}}, {vals()}{"" if R.random()<.3 else ", "+vals()})); {{ int p[] = {{1, 2, 3}}; double d[] = {{1.5, 2.5}}; S z[] = {{4, 5}}; printf("%d ", arr{q}(p, d, z)); }}'); continue
        elif kind==13:
            nb=R.randint(1,3)
            decls.append(f'template <int N> struct Ba{q} {{ int m; Ba{q}(int x = 9) : m(x) {{ printf("b%d ", N * 10 + x); }} ~Ba{q}() {{ printf("e%d ", N); }} int f(Ints<N>) {{ return m * N; }} virtual int g() {{ return m + N; }} }}; template <int... N> struct De{q} : Ba{q}<N>... {{ using Ba{q}<N>::f...; template <class... A> De{q}(A... a) : Ba{q}<N>(a)... {{}} De{q}() : Ba{q}<N>(N + 1)... {{}} int all() {{ return {R.choice([f"(this->Ba{q}<N>::g() + ... + 0)",f"(static_cast<Ba{q}<N>*>(this)->g() + ... + 0)",f"(Ba{q}<N>::m + ... + 0)",f"(f(Ints<N>{{}}) + ... + 0)"])}; }} int g() override {{ return {R.randint(20,30)}; }} }};')
            ns=R.sample(range(1,6),nb); fs.append(f'{{ De{q}<{", ".join(map(str,ns))}> d{R.choice(["","("+", ".join(str(R.randint(1,9)) for _ in ns)+")"])}; printf("%d %d ", d.all(), d.f(Ints<{ns[-1]}>{{}})); }}'); continue
        elif kind==14: body=f'{k} int r = 0; {R.choice([f"((r = r * 3 + ({elem()})), ...);",f"(void)((val(a) > 4 ? false : (r += {elem()}, true)) && ...);",f"auto step = [&](const auto& z, auto... w) {{ r = r * 5 + val(z) + (w + ... + 0); return r; }}; (step(a, id<T>, k), ...);",f"([&] {{ r += {elem()}; }}(), ...);"])} return r;'
        elif kind==21: body=f'{k} auto l = [{R.choice(["...b = a","...b = "+use,"&...b = a","...b = val(a)","...b = a + 1" if False else "...b = val(a) * 1.5","&, ...b = a"])}](int x) {{ auto m = [{R.choice(["...c = b","&...c = b","...c = val(b) + 1","...c = id<decltype(b)>","&","b..."])}](int y) {{ return {R.choice(["(val(c) + ... + y)","((val(c) * y) - ... - 1)","(id<decltype(c)> + ... + y)"])}; }}; return m(x) + m(1); }}; return l(5) * 3 + l(2);'; body=body.replace('(int y) { return (val(c)','(int y) { return (val(b)').replace('((val(c) *','((val(b) *').replace('decltype(c)','decltype(b)') if '[&](int y)' in body or '[b...](int y)' in body else body
        # (Captures named, here and above, not "[=]": the order in which that copies them is not specified, and is not clang's here.)
        elif kind==22: body=f'{k} auto l = [{R.choice(["&","k, a...","...b = a, &a...","k, ...b = a, a...","&...b = a, &a..."])}](auto... j) {{ return {R.choice(["((val(a) + sizeof...(j)) + ... + 0) + (val(j) + ... + 0)","(val(a) + ... + (j * 2 + ... + 1))","([&](auto q) { return (val(a) * q + ... + 0); }(j) + ... + 0)","(0 + ... + [&] { return val(a) + (j + ... + 0); }())"])}; }}; return (int)(l(1, 2, 3) + l() + l(k));'
        elif kind==23: body=f'{k} return ([{R.choice(["c = a","c = "+use,"&c = a","&a, c = a","=, c = a"])}, k] {{ return {R.choice(["val(c) * k","val(c) + id<decltype(c)>","val(c) + id<T>","(int)sizeof(c) + id<T>"])}; }}() {R.choice(["+","-","|"])} ... {R.choice(["+","-"])[0:0]}{"" if False else ""}@ 1);'; body=body.replace('() + ... @','() + ... +').replace('() - ... @','() - ... -').replace('() | ... @','() | ... |')
        elif kind==24: body=f'{k} int r = 0; try {{ ((val(a) == {R.randint(1,9)} ? throw S(val(a)) : (r += {elem()}, 0)), ...); S z[] = {{ S(1), S(val(a))... }}; r += (int)sizeof(z) + z[sizeof...(T)].v; }} catch (const S& e) {{ r += e.v * 100; }} return r;'
        elif kind==25: body=f'{k} struct Ag {{ int n; S s; double d = 2.5; }}; Ag g[] = {{ {{0, 1}}, {R.choice(["{val(a), val(a) + 1}","Ag{id<T>, S(val(a))}","Ag{.n = val(a), .d = 1.0 * k}","{(int)sizeof(T)}"])}... }}; int r = 0; for (auto& x : g) r = r * 3 + x.n + x.s.v + (int)x.d; auto* q = new S[sizeof...(T) + 1]{{ S(k), S(val(a))... }}; r += q[sizeof...(T)].v; delete[] q; return r;'
        elif kind==26: body=f'{k} int (*fs[])(int) = {{ [](int x) {{ return x; }}, [](int x) {{ return x * id<T>; }}... }}; int r = 0; for (auto f : fs) r = r * 2 + f(k); using P = int (*)(T...); P pf = [](T... z) -> int {{ return (val(z) + ... + 0); }}; return r + (pf != nullptr) + (int)sizeof...(T);'
        elif kind==27: body=f'{k} auto z = [&]<std::size_t... I>(std::index_sequence<I...>) {{ return [&]<std::size_t... J>(std::index_sequence<J...>) {{ return {R.choice(["((int)((I * 3 + J) * (I + 1)) + ... + 0)","(((int)(I + 1) * val(a)) + ... + 0)","([&](auto... w) { return ((int)J + ... + (int)sizeof...(w)); }(I) + ... + 0)"])}; }}(std::make_index_sequence<sizeof...(I)>{{}}); }}; return z(std::index_sequence_for<T...>{{}});'
        elif kind==16: body=f'{k} return [&]<class... U>(List<U...>, const auto&... z) {{ int arr[] = {{ 0, {R.choice(["(id<U> + val(z))...","val(z)...","id<U>...","(int)sizeof...(U) * id<U>...","[&] { return val(z) + id<U>; }()..."])} }}; int r = {R.choice(["0","(val(z) + ... + 1)","((id<U> * 2) + ...)"])}; for (int x : arr) r = r * 3 + x; return r; }}(List<T...>{{}}, a...);'
        elif kind==17: body=f'{k} struct Lo {{ int v[sizeof...(T) + 1]; {R.choice(["T* p; int f() { return id<T>; }","int f() { return (id<T> + ... + 0); }"]) if False else "int f() { return (id<T> + ... + 0); }"} }}; Lo x{{{{ val(a)... }}}}; auto [...]() {{ }};'.replace('auto [...]() { };','int r = x.f(); for (int y : x.v) r = r * 3 + y; return r;')
        elif kind==18: body=f'{k} static_assert(sizeof...(T) == sizeof...(a)); constexpr int c[] = {{ id<T>..., 0 }}; int r = 0; for (int y : c) r = r * 3 + y; if constexpr (sizeof...(T) > {R.randint(0,3)}) return r + first(a..., 1); else return last(1, {use}...) - r;'
        elif kind==19: body=f'{k} auto h = [&](auto self, const auto& x, const auto&... y) -> int {{ if constexpr (sizeof...(y) == 0) return val(x); else return val(x) * {R.randint(2,4)} + self(self, y...); }}; return h(h, a..., {use}...);'
        else: body=f'{k} return Tpl<List, {R.choice(["List","List, List"])}>::template n<T...> + id<List<{R.choice(["T...","T..., int","T&...","const T..., T...","List<T>...","List<T, T...>..."])}>> + (int)sizeof(List<T...>);'
        decls.append(f'{H}int f{q}({P}) {{ {body} }}')
        x=args(0 if kind not in(4,) else 0,5)
        fs.append(f'printf("%d ", f{q}({x}));')
    funs=[f'void g{i}() {{ S s(4); const S cs(6); int i = 8; {f} printf("|\\n"); }}' for i,f in enumerate(fs)]
    return decls,funs
def filt(L,body,d):
    f=f'{d}/v.cpp'; base=PRE.split('\n'); ls=base+L+body
    for _ in range(12):
        open(f,'w').write('\n'.join(ls)+'\n')
        r=subprocess.run(['clang++','--target=x86_64-pc-windows-msvc','-std=c++20','-w','-ferror-limit=0','-fsyntax-only',f],capture_output=True,text=True).stderr
        eb={int(m.group(1)) for m in re.finditer(r'v\.cpp:(\d+):\d+: error',r)}
        if not eb: return ls
        bad={int(m.group(1)) for m in re.finditer(r'v\.cpp:(\d+):\d+: (?:error|note)',r)}
        fl=[i for i in bad if ls[i-1].startswith('void g')] or list(eb)
        fl=[i for i in fl if i>len(base)]
        if not fl: print(r[:600],file=sys.stderr); return None
        ls=[('' if i+1 in fl else l) for i,l in enumerate(ls)]
    return None
if __name__=='__main__':
    seed,n=int(sys.argv[1]),int(sys.argv[2]); d=tempfile.mkdtemp(); os.makedirs(d,exist_ok=True)
    for i in range(n):
        L,b=prog(random.Random(seed*100003+i)); ls=filt(L,b,d)
        if ls is None: continue
        fs=[re.match(r'void (g\d+)',l).group(1) for l in ls if l.startswith('void g')]
        print(f'%% {seed}_{i}'); print('\n'.join(ls)); print('int run() { '+' '.join(f'printf("{f} "); {f}();' for f in fs)+' return 0; }')
