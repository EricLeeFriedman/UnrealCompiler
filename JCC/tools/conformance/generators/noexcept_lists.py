# noexcept_lists.py SEED N: "noexcept" of expressions that make objects of random classes and aggregates from lists in braces (elements left out,
# braces left out, designators, default member initializers), of calls with default arguments, and of what ends in the expression.
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2]); out=''
PRE='''extern "C" int printf(const char*,...);
namespace std{template<class T>class initializer_list{const T*b;const T*e;public:constexpr initializer_list(const T*x,const T*y):b(x),e(y){} constexpr unsigned long long size()const{return e-b;}};}
int z(){return 1;} int q()noexcept{return 2;}
'''
for prog in range(N):
    R=random.Random(seed*100003+prog)
    src=''
    nx=lambda: R.choice(['noexcept','noexcept','','noexcept(false)'])
    def val(t,d=0):
        # an initializer for type t, as an element
        if t=='int': return R.choice(['1','q()','q()','z()','{}','{3}','int{q()}','2'] if d<3 else ['1','q()'])
        if t.endswith(']'):
            b,n=t[:-1].split('['); n=int(n); k=R.randint(1,n)
            return '{'+','.join(val(b,d+1) for _ in range(k))+'}'
        i=info[t]
        r=R.random()
        if r<.2: return t+lst(t,d+1)
        if r<.25: return 'o'+t
        if r<.3: return 'mk'+t+'()'
        return lst(t,d+1)
    def lst(t,d):
        i=info[t]
        if i[0]=='agg':
            m=i[1]; k=R.randint(0,len(m)) 
            if R.random()<.15 and i[2]==0:
                pick=[x for x in range(len(m)) if R.random()<.6]
                return '{'+','.join(f'.m{x}='+val(m[x][0],d) for x in pick)+'}'
            # elision sometimes: flat ints
            return '{'+','.join(val(x[0],d) for x in m[:k])+'}'
        c=R.choice(i[1])
        return '{'+','.join(val(x,d) for x in c)+'}'
    info={}
    n=R.randint(2,4)
    for k in range(n):
        nm=f'C{k}'; names=['int']+list(info)
        if R.random()<.55:
            mem=[]; body=''; b=0
            bases=[x for x in info if info[x][0]!='x']
            hd=f'struct {nm}'
            if bases and R.random()<.25:
                bs=R.choice(bases); hd+=f':{bs}'; mem.append((bs,)); b=1
            for j in range(R.randint(1,3)):
                t=R.choice(names)
                if R.random()<.2: 
                    ln=R.randint(1,3); body+=f'{t} m{j}[{ln}];'; mem.append((f'{t}[{ln}]',))
                else:
                    dm=''
                    if t=='int' and R.random()<.3: dm=R.choice(['=z()','=q()','=1','{z()}'])
                    body+=f'{t} m{j}{dm};'; mem.append((t,))
            info[nm]=('agg',mem,b)
            src+=hd+'{'+body+'};\n'
        else:
            cs=[()]; body=f'{nm}(){nx()}{{}}'
            seen={()}
            for j in range(R.randint(1,2)):
                ps=tuple(R.choice(names) for _ in range(R.randint(1,2)))
                if len(ps) in {len(c) for c in cs}: continue
                cs.append(ps); 
                decl=[]
                for x,p in enumerate(ps):
                    decl.append(('const '+p+'&' if p!='int' and R.random()<.5 else p))
                extra=R.choice(['',',char*p=nullptr']) if len(ps)==2 else ''
                body+=f'{nm}('+','.join(decl)+extra+f'){nx()}{{}}'
            cp=nx()
            body+=f'{nm}(const {nm}&){cp}{{}}'
            if R.random()<.3: body+=f'~{nm}(){R.choice(["noexcept(false)","",""])}{{}}'
            info[nm]=('cls',cs)
            src+=f'struct {nm}{{{body}}};\n'
        src+=f'extern {nm} o{nm};'; src+=f'{nm} mk{nm}(){nx()}{{return {nm}{{}};}}\n'
        src+=f'int f{nm}({R.choice([nm,"const "+nm+"&",nm+"&&"])}){R.choice(["noexcept","noexcept",""])}{{return 0;}}\n'
        if R.random()<.4: src+=f'int g{nm}(int,{nm}={val(nm)})noexcept{{return 0;}}\n'; info[nm]=info[nm]+('g',)
        if R.random()<.4: src+=f'int l{nm}(std::initializer_list<{nm}>)noexcept{{return 0;}}\n'; info[nm]=info[nm]+('l',)
    ex=[]
    for _ in range(5):
        t=R.choice(list(info)); r=R.random()
        if r<.3: e=t+lst(t,0)
        elif r<.65: e=f'f{t}({lst(t,0)})'
        elif r<.75 and 'g' in info[t][2:]: e=f'g{t}({R.choice(["1","z()","q()"])})'
        elif r<.85 and 'l' in info[t][2:]: e=f'l{t}({{{lst(t,0)},{lst(t,0)}}})'
        elif r<.92: e=f'new {t}{lst(t,0)}'
        elif r<.95: e=f'f{t}({t}{lst(t,0)})'
        else: e=f'f{t}(o{t})'
        ex.append(e)
    out+=f'%% {seed}_{prog}\n{PRE}{src}int main(){{\n'+''.join(f'{{constexpr int v=noexcept({e});printf("%d",v);}}\n' for e in ex)+'printf("\\n");}\n'
sys.stdout.write(out)
