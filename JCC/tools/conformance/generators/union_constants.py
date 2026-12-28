# union_constants.py SEED N: random unions (named, unnamed, nested, in arrays and bases) worked on in constexpr functions; the generator keeps
# the member each one has, so that only that is read.
import random,sys
seed=int(sys.argv[1]); N=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
constexpr int f(int k) { return ce() ? k * 2 + 1 : k; }
struct P { short a; int b; }; struct Q { char c; double d; P p; }; struct R3 { int k[3]; };
struct K { int v, w; constexpr K(int x = 4) : v(x), w(f(x)) {} };
constexpr void add(unsigned& h, long long v) { h = h * 31u + (unsigned)v; }
'''
SC={'int':'%d','char':'char(%d)','double':'%d.5','long long':'%d * 3000000000ll','bool':'(%d & 1) != 0','float':'%d.25f'}
CL={'P':'P{%d, 3}','Q':'Q{2, %d.5, {1, %d}}','R3':'R3{{%d, 2, 1}}','K':'K(%d)'}
def rd(t,e):
    if t in SC: return [e if t!='double' and t!='float' else f'(long long)({e} * 4)']
    return {'P':[f'{e}.a',f'{e}.b'],'Q':[f'{e}.c',f'(long long)({e}.d * 2)',f'{e}.p.b'],'R3':[f'{e}.k[0]',f'{e}.k[2]'],'K':[f'{e}.v',f'{e}.w']}[t]
def gen(R):
    o=[PRE]; us=[]
    def val(t):
        k=R.randrange(1,60); e=(SC.get(t) or CL[t]); return e.replace('%d',str(k)) if R.random()<.7 or '.5' in e or '.25' in e else e.replace('%d',f'f({k})')
    for u in range(R.randint(1,3)):
        ms=[]
        for i in range(R.randint(2,4)):
            t=R.choice(list(SC)+list(CL)); ms.append([f'm{u}{i}',t,R.choice([0,0,0,2]) if t in SC else 0,-1])
        style=R.choice(['agg','ctor','anon'])
        if style=='agg' and all(True for _ in ms):
            pass
        name=f'U{u}'; body=' '.join(f'{t} {n}'+(f'[{a}]' if a else '')+';' for n,t,a,_ in ms)
        if style=='anon': nested=R.random()<.4; body='int head; union { '+(('union { '+' '.join(body.split(';')[0:1])+'; }; '+';'.join(body.split(';')[1:])) if nested else body)+' }; int tail; '
        s=('struct ' if style=='anon' else 'union ')+name+' { '+body
        if style!='agg':
            for i,(n,t,a,_) in enumerate(ms):
                iv='{'+val(t)+', '+val(t)+'}' if a else '('+val(t)+')'
                s+=f' constexpr {name}(R3*, {"int"+"*"*(i)} ) : '+('head(f(1)), ' if style=='anon' else '')+n+iv+(', tail(6)' if style=='anon' else '')+' {}'
        o.append(s+' };'); us.append((name,ms,style))
    def make(u):
        name,ms,style=u; i=R.randrange(len(ms)); n,t,a,_=ms[i]
        if style!='agg':
            return f'{name}((R3*)nullptr, '+(f'({"int"+"*"*i})nullptr' if i else '0')+')',i
        if i==0 or True: return f'{name}{{.{n} = '+('{'+val(t)+', '+val(t)+'}' if a else val(t))+'}',i
    def reads(u,e,i):
        n,t,a,_=u[1][i]; r=[]
        if u[2]=='anon': r+=[f'{e}.head',f'{e}.tail']
        if a: r+=rd(t,f'{e}.{n}[0]')+rd(t,f'{e}.{n}[1]')
        else: r+=rd(t,f'{e}.{n}')
        return ' '.join(f'add(h, {x});' for x in r)
    fs=[]
    for k in range(R.randint(2,4)):
        b=['unsigned h = 7;']; vs=[]
        for v in range(R.randint(1,3)):
            u=R.choice(us); m,i=make(u)
            if R.random()<.3:
                m2,i2=make(u); b.append(f'{u[0]} v{v}[2] = {{{m}, {m2}}};'); vs+= [[u,f'v{v}[0]',i],[u,f'v{v}[1]',i2]]
            elif R.random()<.3: b.append(f'struct W{v} {{ int z; {u[0]} u; int y; }}; W{v} v{v} = {{1, {m}, 2}};'); vs.append([u,f'v{v}.u',i])
            else: b.append(f'{u[0]} v{v} = {m};'); vs.append([u,f'v{v}',i])
        for st in range(R.randint(2,9)):
            x=R.choice(vs); c=R.random(); u=x[0]
            if c<.4:
                i=R.randrange(len(u[1])); n,t,a,_=u[1][i]
                if a:
                    b+= [f'{x[1]}.{n}[{j}] = {val(t)};' for j in (0,1)]
                else: 
                    if t=='K' and x[2]!=i: continue   # a class with a constructor is not started by an assignment
                    b.append(f'{x[1]}.{n} = {val(t)};')
                x[2]=i
            elif c<.6:
                y=R.choice(vs)
                if y[0] is u and y is not x: b.append(f'{x[1]} = {y[1]};'); x[2]=y[2]
            elif c<.7:
                m,i=make(u); b.append(f'{x[1]} = {m};'); x[2]=i
            elif c<.8:
                n,t,a,_=u[1][x[2]]; e=f'{x[1]}.{n}'+('[1]' if a else '')
                if t in SC and t!='bool': b.append(f'{{ {t}& r = {e}; r = r + 1; {t}* p = &{e}; *p = {val(t)}; }}')
            else: b.append(reads(*[u,x[1],x[2]]))
        for x in vs: b.append(reads(*x))
        fs.append(f'constexpr unsigned g{k}() {{ '+' '.join(b)+' return h; }')
        fs.append(f'constexpr unsigned c{k} = g{k}();')
    o+=fs; main=[f'printf("%u %u ", c{k}, g{k}());' for k in range(len(fs)//2)]
    for k in range(3):
        u=R.choice(us); m,i=make(u); wh=R.random()<.5
        if wh: o.append(f'constexpr {u[0]} s{k} = {m};')
        main.append(('' if wh else f'constexpr {u[0]} s{k} = {m}; ')+f'{{ unsigned h = 1; '+reads(u,f's{k}',i)+' printf("%u ", h); }')
    o.append('int run() { '+'\n '.join(main)+' printf("\\n"); return 0; }')
    return '\n'.join(o)
for i in range(N): print(f'%% {seed}_{i}\n'+gen(random.Random(seed*100003+i)))
