# template_template.py SEED N: random programs of template template parameters
import random, sys
PRE='''extern "C" int printf(const char*, ...);
template <class T> constexpr int id = 1; template <> constexpr int id<int> = 2; template <> constexpr int id<char> = 3; template <> constexpr int id<double> = 5; template <class T> constexpr int id<T*> = 7 + id<T>; template <class T> constexpr int id<const T> = 11 + id<T>;
template <class... T> struct List {}; template <class T, class I> T dep(I) { return T(); }
'''
TY=['int','char','double','int*','const int','List<int, char>','char*']
def prog(R):
    out=[]; lib=[]; runs=[]
    plist=lambda: R.choice([['class'],['class','class'],['class','class=char'],['class...'],['class','class...'],['int'],['auto'],['class','int'],['class','auto'],['class','int=4'],['auto...'],['int...'],['class','class','class=int'],['class','int...'],['TT'],['TT','class'],['int','int=2'],['class=int']])
    def spell(ps,names,pre):  # a parameter list
        o=[];
        for i,p in enumerate(ps):
            b,_,d=p.partition('='); nm=f'{pre}{i}' if names else ''
            if b=='TT': s=f'template <class> class {nm}'
            else: s=f'{b} {nm}'.strip()
            o.append(s+(f' = {d}' if d else ''))
        return ', '.join(o)
    def value(ps,pre):
        o=[]
        for i,p in enumerate(ps):
            b=p.partition('=')[0]; nm=f'{pre}{i}'
            o.append({'class':f'id<{nm}>','class...':f'((id<{nm}> * 3) + ... + 1)','int':nm,'auto':f'(int){nm}','int...':f'(({nm} * 2) + ... + 1)','auto...':f'(((int){nm} * 2) + ... + 1)','TT':f'{nm}<char>::n'}[b]+f' * {i*17+1}')
        return ' + '.join(o) or '0'
    def uses(ps): return ', '.join(f'{ "A%d"%i }' + ('...' if p.endswith('...') else '') for i,p in enumerate(ps))
    singles=['One']; out.append('template <class T> struct One { static constexpr int n = 100 + id<T>; };')
    lib.append(('One',['class']))
    for k in range(R.randint(4,7)):
        ps=plist(); nm=f'L{k}'
        if R.random()<.2 and lib:
            t,q=R.choice(lib); out.append(f'template <{spell(q,True,"A").replace("...","...",1)}> using {nm} = {t}<{uses(q)}>;'); lib.append((nm,q))
        else:
            out.append(f'template <{spell(ps,True,"A")}> struct {nm} {{ static constexpr int n = {R.randint(1,9)*1000} + {value(ps,"A")}; }};'); lib.append((nm,ps))
        if ps in(['class'],['class','class=char'],['class','int=4'],['class=int']): singles.append(nm)
    def args(ps):
        o=[]
        for i,p in enumerate(ps):
            b,_,d=p.partition('=')
            if d and R.random()<.5: break
            if b=='class': o.append(R.choice(TY))
            elif b in('int',): o.append(str(R.randint(0,9)))
            elif b=='auto': o.append(R.choice(['3',"'a'",'7u','5LL']))
            elif b=='TT': o.append(R.choice(singles))
            else: o+=[R.choice(TY) if b=='class...' else str(R.randint(0,9)) for _ in range(R.randint(0,3))]
        return ', '.join(o)
    def inst():
        t,p=R.choice(lib); return f'{t}<{args(p)}>'
    use=lambda ps,c: f'{c}<{args(ps)}>::n'
    wrap=lambda e,i: f'[](auto i) {{ if constexpr (requires {{ {e}; }}) return {e}; else return -1; }}({i})'
    q=0
    for _ in range(R.randint(5,8)):
        q+=1; k=R.randint(0,6)
        if k==0: # explicit argument, overloads
            for r in range(R.randint(1,4)):
                ps=[plist() for _ in range(R.choice([1,1,1,2]))]
                out.append(f'template <{", ".join(f"template <{spell([x.partition(chr(61))[0] for x in y],False,chr(66))}> class C{j}" for j,y in enumerate(ps))}{R.choice(["",", class U = int"])}> constexpr int g{q}({R.choice(["int","long","double","char"])}) {{ return {r+1}00000 + {"0" if any("..." in x for x in ps[0]) else use([x.partition("=")[0] for x in ps[0]],"C0")}; }}')
            for r in range(3):
                n=R.choice([1,1,1,2]); runs.append(wrap(f'g{q}<{", ".join(R.choice(lib)[0] for _ in range(n))}>(i)',R.choice(['1',"'a'",'2L','2.5'])))
        elif k==1: # deduced
            for r in range(R.randint(1,4)):
                ps=[x.partition('=')[0] for x in plist()]
                if 'TT' in ps: ps=['class']
                u=', '.join(f'A{i}'+('...' if x.endswith('...') else '') for i,x in enumerate(ps))
                out.append(f'template <template <{spell(ps,False,"B")}> class C, {spell(ps,True,"A")}> constexpr int h{q}({R.choice(["C<%s>","C<%s>","const C<%s>&","C<%s>*"])%u}{R.choice(["",", int = 0"])}) {{ return {r+1}00000 + {value(ps,"A")}; }}')
            for r in range(4): x=inst(); runs.append(wrap(f'h{q}({R.choice(["dep<%s>(i)","dep<%s>(i)","dep<%s*>(i)"])%x})','0'))
        elif k in(2,3): # partial specializations
            out.append(f'template <class T> struct S{q} {{ static constexpr int k = -5; }};')
            for ps in R.sample([['class'],['class','class'],['class','int'],['auto'],['class','class','class'],['int...'],['auto','auto']],R.randint(1,4)) if k==2 else [['class...']]+R.sample([['auto...'],['class','int']],1):
                u=', '.join(f'A{i}'+('...' if x.endswith('...') else '') for i,x in enumerate(ps))
                out.append(f'template <template <{spell(ps,False,"B")}> class C, {spell(ps,True,"A")}> struct S{q}<C<{u}>> {{ static constexpr int k = {len(ps)}0000 + {value(ps,"A")}; {"template <class... B> using to = C<B...>;" if ps==["class..."] else ""} }};')
            for r in range(3): runs.append(f'S{q}<{inst()}>::k')
        elif k==4: # a pack of templates
            out.append(f'template <template <class...> class... C> struct M{q} {{ template <class T> static constexpr int all = ((C<T>::n % 1009) + ... + 0); template <class... T> static constexpr int both = ((C<T>::n % 1013) + ... + 0); static constexpr int n = sizeof...(C); }};')
            m=R.randint(0,3); s=[R.choice(singles) for _ in range(m)]
            runs.append(f'M{q}<{", ".join(s)}>::template all<{R.choice(TY)}>'); runs.append(f'M{q}<{", ".join(s)}>::template both<{", ".join(R.choice(TY) for _ in s)}>')
        elif k==5: # a member template, and a default
            out.append(f'template <class T, template <class> class C = {R.choice(singles)}> struct D{q} {{ template <class U> struct In {{ static constexpr int n = id<T> * 100 + id<U>; }}; template <template <class> class E> static constexpr int via = E<T>::n + C<T>::n; static constexpr int n = C<U{q}<T>>::n; }};'.replace(f'U{q}<T>','T'))
            a=R.choice(TY); runs.append(f'D{q}<{a}>::n + D{q}<{R.choice(TY)}, {R.choice(singles)}>::n'); runs.append(f'D{q}<{a}>::template via<D{q}<{R.choice(TY)}>::template In>')
        else: # constrained by what a template takes
            ps=[x.partition('=')[0] for x in plist()]
            out.append(f'template <template <{spell(ps,False,"B")}> class C> constexpr bool t{q}(int) {{ return true; }} template <class> constexpr bool t{q}(int) {{ return false; }} template <int> constexpr bool t{q}(int) {{ return false; }}')
            for r in range(3):
                t=R.choice(lib)[0]; runs.append(f'(int)[](auto i) {{ return requires {{ t{q}<{t}>(i); }}; }}(0)')
    return PRE+'\n'.join(out)+'\nint run() { '+' '.join(f'printf("%d ", {r});' for r in runs)+' printf("\\n"); return 0; }\n'
if __name__=='__main__':
    seed,n=int(sys.argv[1]),int(sys.argv[2])
    for i in range(n): print(f'%% {seed}_{i}'); print(prog(random.Random(seed*1000+i)))
