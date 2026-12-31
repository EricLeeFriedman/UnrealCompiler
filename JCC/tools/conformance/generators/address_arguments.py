# address_arguments.py SEED N: addresses of variables, elements and members in constant expressions: as template arguments written in many ways,
# compared, read and moved in "if constexpr", array bounds and constexpr variables, and held by constexpr pointers and tables
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
struct B { int x, y; }; struct S { int m; int a[3]; B in; }; struct D : B { int z; S s; };
constexpr int ca[4] = {1, 2, 3, 4}, cb[4] = {1, 2, 3, 4}, cn = 5; constexpr int cr[2][3] = {{1, 2, 3}, {4, 5, 6}};
constexpr S cs = {6, {1, 2, 3}, {4, 5}}, ct = {6, {1, 2, 3}, {4, 5}}, cv[2] = {{1, {2, 3, 4}, {5, 6}}, {2, {3, 4, 5}, {6, 7}}}; constexpr D cd = {{7, 8}, 9, {1, {2, 3, 4}, {5, 6}}};
int va[4] = {1, 2, 3, 4}, vn = 5; static int sa[3] = {7, 8, 9}; S vs = {6, {1, 2, 3}, {4, 5}}, vv[2] = {{1, {2, 3, 4}, {5, 6}}, {2, {3, 4, 5}, {6, 7}}}; D vd = {{7, 8}, 9, {1, {2, 3, 4}, {5, 6}}};
template <class T> struct H { static int h; static int l[3]; }; template <class T> int H<T>::h = sizeof(T); template <class T> int H<T>::l[3] = {4, 5, sizeof(T)};
template <const int* P> int rd() { return P ? *P : -1; }
template <const int& R> int rf() { return R; }
template <const S* P> int rs() { return P ? P->m * 10 + P->a[1] : -2; }
template <auto P> int au() { return P ? *P : -3; }
template <const int* P> struct Kept { static constexpr const int* p = P; const int* q = P; static int get() { return p ? *p : -4; } };
template <const int* P, int I> int at() { return rd<P + I>() * 10 + rd<&P[I]>() + (rd<P + I> == rd<&P[I]>) * 1000 + rf<P[I]>() * 100000; }
template <const S* P> int parts() { return rd<&P->m>() + rd<P->a>() * 10 + rd<P->a + 2>() * 100 + rf<P->in.y>() * 1000 + rf<(*P).a[1]>() * 10000 + rd<&P->in.x>() * 100000; }
'''
# (places: how written, elements from there on, whether what is there is constant)
INT=[('ca',4,1),('cb',4,1),('&cn',1,1),('cr[1]',3,1),('cs.a',3,1),('ct.a',3,1),('&cs.m',1,1),('&cv[1].in.y',1,1),('cv[0].a',3,1),('&cd.y',1,1),('&cd.z',1,1),('cd.s.a',3,1),
     ('va',4,0),('&vn',1,0),('sa',3,0),('vs.a',3,0),('&vs.m',1,0),('vv[1].a',3,0),('&vv[0].in.x',1,0),('&vd.x',1,0),('&vd.s.a[1]',1,0),('H<int>::l',3,0),('&H<int>::h',1,0),('&H<char>::h',1,0)]
OBJ=[('&cs',1,1),('&ct',1,1),('cv',2,1),('&cd.s',1,1),('&vs',1,0),('vv',2,0),('&vd.s',1,0)]
def gen(R):
    o=[PRE]; run=[]; held={'i':[],'s':[]}
    def place(k,depth=0):
        """An expression for a constant pointer, how many elements it and what is after it has, and whether what it points to is constant."""
        if held[k] and R.random()<.35 and depth<3:
            b,n,c=R.choice(held[k])
        else:
            b,n,c=R.choice(INT if k=='i' else OBJ)
        i=R.randrange(n); w=R.randrange(7); simple=not b.startswith('&')
        if w==0 and i==0: return b,n,c
        if w==1: return f'{b} + {i}',n-i,c
        if w==2 and simple: return f'&{b}[{i}]',n-i,c
        if w==3: return f'{i} + ({b})',n-i,c
        if w==4: return f'&*({b} + {i})',n-i,c
        if w==5: return f'({b} + {n-1}) - {n-1-i}',n-i,c
        if w==6 and simple: return f'&*&{b}[{i}]',n-i,c
        return b,n,c
    T={'i':'const int*','s':'const S*'}
    for i in range(R.randint(3,7)):
        k=R.choice('iis'); e,n,c=place(k); how=R.randrange(4)
        if how==0: o.append(f'constexpr {T[k]} p{i} = {e};'); held[k].append((f'p{i}',n,c))
        elif how==1:
            f,m,d=place(k); g,_,_=place(k)
            o.append(f'constexpr {T[k]} t{i}[] = {{{e}, {f}, nullptr, {g}}};'); held[k]+=[(f't{i}[0]',n,c),(f't{i}[1]',m,d),(f'*(t{i} + 1)',m,d) if False else (f't{i}[1]',m,d)]
        elif how==2:
            f,m,d=place(k)
            o.append(f'constexpr {T[k]} g{i}(int n) {{ return n == 0 ? {e} : n == 1 ? {f} : nullptr; }}'); held[k]+=[(f'g{i}(0)',n,c),(f'g{i}(1)',m,d)]
        else:
            o.append(f'struct R{i} {{ int n; {T[k]} p; }}; constexpr R{i} r{i} = {{{R.randrange(9)}, {e}}};'); held[k].append((f'r{i}.p',n,c))
    for i in range(R.randint(2,4)):
        k=R.choice('iis'); body=[]
        for j in range(R.randint(2,5)):
            e,_,_=place(k); body.append(R.choice([f'if constexpr (P == {e}) r += {1<<j};',f'if constexpr ({e} != P) r += {1<<j};',f'constexpr bool b{j} = P == {e}; r += b{j} * {1<<j};']))
        body.append(R.choice(['if constexpr (P) r += 100;','if constexpr (P == nullptr) r += 200;','if constexpr (!P) r += 300;','constexpr bool n = P != nullptr; r += n * 400;']))
        extra=''
        if R.random()<.5: extra=f' template <{T[k]} P, bool C> int v{i}() {{ int r = w{i}<P>(); if constexpr (C) {{ constexpr int c = {"*P" if k=="i" else "P->a[1]"}; char s[{"*P" if k=="i" else "P->m"}]; r += c * 1000 + sizeof s * 10000; if constexpr ({"P[0]" if k=="i" else "P->in.x"} > 3) r += 100000; }} return r; }}'
        o.append(f'template <{T[k]} P> int w{i}() {{ int r = 0; {" ".join(body)} return r; }}'+extra)
        for j in range(R.randint(1,4)):
            e,_,c=place(k) if R.random()<.9 else ('nullptr',1,0)
            run.append(f'printf("%d ", w{i}<{e}>());' if not extra else f'printf("%d ", v{i}<{e}, {"true" if c else "false"}>());')
    for i in range(R.randint(3,8)):
        w=R.randrange(9); e,n,c=place('i'); s,m,d=place('s')
        if w==0: run.append(f'printf("%d ", rd<{e}>());')
        elif w==1: run.append(f'printf("%d ", rf<*({e})>());' if R.random()<.5 else f'printf("%d ", rf<({e})[{R.randrange(n)}]>());')
        elif w==2: run.append(f'printf("%d ", rs<{s}>());')
        elif w==3: run.append(f'printf("%d ", au<{e}>());')
        elif w==4: run.append(f'printf("%d %d ", Kept<{e}>::get(), *Kept<{e}>().q);')
        elif w==5: run.append(f'printf("%d ", at<{e}, {R.randrange(n)}>());')
        elif w==6: run.append(f'printf("%d ", parts<{s}>());')
        elif w==7: f,_,_=place('i'); run.append(f'{{ constexpr const int* q = {e}; if constexpr (q == {f}) printf("eq "); constexpr bool b = q != {f}; printf("%d %d ", b, *q); }}')
        elif c: run.append(f'{{ constexpr const int* q = {e}; char s[*q], u[*({e}) + 1]; enum {{ E = *q }}; printf("%d %d %d ", (int)sizeof s, (int)sizeof u, E); switch (E) {{ case *q: printf("c "); }} }}')
    return '\n'.join(o)+'\nint run() {\n'+'\n'.join(run)+'\nprintf("\\n"); return 0; }'
for i in range(N): print(f'%% {seed}_{i}\n'+gen(random.Random(seed*7919+i)))
