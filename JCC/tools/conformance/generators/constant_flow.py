# constant_flow.py SEED COUNT: functions full of statements (if, switch, the loops, each with what it may declare) around objects whose
# constructors and destructors write to a hash: in a constant and at run time.
import random,sys
seed,count=int(sys.argv[1]),int(sys.argv[2]); R=random.Random(seed)
n=[0]
def nm(p):
    n[0]+=1; return p+str(n[0])
def num(v):
    k=R.randint(0,9)
    a=R.choice(v)
    return [a,a,str(R.randint(0,4)),'%s+%d'%(a,R.randint(1,3)),'(%s&3)'%a,'t(h,%s)'%a,'D{h,%s}.k'%a,'((void)(h=h*3+1),%s)'%a,'%s%%5'%a,'(%s?%s:%d)'%(a,R.choice(v),R.randint(0,3))][k]
def body(d,v,loop,sw):
    v=list(v); s='{'
    for _ in range(R.randint(1,3)):
        s+=st(d+1,v,loop,sw)
    return s+'}'
def jump(loop,sw):
    o=['return h%1000;']
    if loop: o+=['continue;','continue;']
    if loop or sw: o+=['break;','break;']
    return R.choice(o)
def st(d,v,loop,sw):
    k=R.randint(0,17) if d<5 else R.randint(0,6)
    if k==0:
        x=nm('o'); y=num(v); v.append(x+'.k'); return 'D %s{h,%s};'%(x,y)
    if k==1:
        x=nm('i'); y=num(v); v.append(x); return 'int %s=%s;'%(x,y)
    if k==2: return 'h=h*31+(%s);'%num(v)
    if k==3: return 't(h,%s);'%num(v)
    if k==4:
        x=nm('r'); y=num(v); v.append(x+'.k'); return '%s %s=D{h,%s};'%(R.choice(['const D&','D&&','auto&&']),x,y)
    if k==5: return 'if(%s)%s'%(num(v),jump(loop,sw))
    if k==6: return 'u(D{h,%s},t(h,%s));'%(num(v),num(v))
    if k==7: return body(d,v,loop,sw)
    if k in(8,9):
        a='';w=list(v)
        if R.random()<.4:
            x=nm('o'); a='D %s{h,%s};'%(x,num(w)); w.append(x+'.k')
        if R.random()<.4:
            x=nm('i'); c='int %s=%s'%(x,num(w)); w.append(x)
        else: c=num(w)
        return 'if(%s%s)%s%s'%(a,c if R.random()<.7 or 'int' in c else 'D %s{h,%s}'%(nm('o'),c),body(d,w,loop,sw),'else '+body(d,w,loop,sw) if R.random()<.5 else '')
    if k in(10,11,12):
        a='';w=list(v)
        if R.random()<.4:
            x=nm('o'); a=R.choice(['D %s{h,%s};','const D&%s=D{h,%s};'])%(x,num(w)); w.append(x+'.k')
        r=R.random()
        if r<.3:
            x=nm('i'); c='int %s=%s'%(x,num(w)); w.append(x)
        elif r<.45:
            x=nm('o'); c='D %s{h,%s}'%(x,num(w)); w.append(x+'.k')
        else: c=num(w)
        s=''; ls=R.sample(range(6),R.randint(1,4)); 
        if R.random()<.6: ls.insert(R.randint(0,len(ls)),None)
        for l in ls:
            s+='default:' if l is None else 'case %d:'%l
            if R.random()<.25: continue
            s+=body(d,w,loop,True) if R.random()<.7 else 'h=h*7+%s;'%num(w)
            if R.random()<.6: s+=jump(loop,True)
        return 'switch(%s%s){%s;}'%(a,c,s)
    if k==13:
        x=nm('i'); w=v+[x]; return 'for(int %s=0;%s<%d;++%s)%s'%(x,x,R.randint(1,3),x,body(d,w,True,False))
    if k==14:
        x=nm('i'); y=nm('i'); w=v+[x,y]; return 'for(int %s=%d;int %s=%s;--%s)%s'%(x,R.randint(1,3),y,x,x,body(d,w,True,False))
    if k==15:
        x=nm('i'); w=v+[x]; return '{int %s=0;do%swhile(++%s<%d%s);}'%(x,body(d,w,True,False),x,R.randint(1,3),R.choice(['','&&t(h,1)','&&D{h,1}.k']))
    if k==16:
        x=nm('x'); w=v+[x+'.k']; return 'for(%s %s:%s)%s'%(R.choice(['D','const D&','auto&&','auto']),x,R.choice(['A{D{h,1},D{h,2}}','A{D{h,D{h,p}.k},D{h,2}}.d','{D{h,D{h,p}.k},D{h,1}}','A{{{h,%s},{h,3}}}'%num(v)]),body(d,w,True,False))
    x=nm('a'); v.append(x+'[1].k'); return 'D %s[2]={{h,%s},{h,%s}};'%(x,num(v[:-1]),num(v[:-1]))
for q in range(count):
    n[0]=0
    b=''.join(st(1,(vv:=['p'] if j==0 else vv),False,False) for j in range(R.randint(1,2) if seed%2==0 else R.randint(2,4)))
    print('%%%% z%d\nextern "C" int printf(const char*,...);'%q)
    print('namespace std{template<class E>class initializer_list{const E*a,*b;public:constexpr const E*begin()const{return a;}constexpr const E*end()const{return b;}};}struct D{unsigned&h;int k;constexpr D(unsigned&g,int q):h(g),k(q){h=h*31+k+1;}constexpr D(const D&o):h(o.h),k(o.k+1){h=h*31+7;}constexpr ~D(){h=h*31+k+3;}constexpr operator int()const{return k&3;}};')
    print('struct A{D d[2];constexpr const D*begin()const{return d;}constexpr const D*end()const{return d+2;}};')
    print('constexpr int t(unsigned&h,int q){h=h*31+q+11;return q&3;}constexpr void u(D a,int q){a.h=a.h*31+a.k+q;}')
    print('constexpr unsigned g(unsigned&h,int p){%s return 5;}'%b)
    print('constexpr unsigned f(int p){unsigned h=1;unsigned r=g(h,p);return h*31+r;}')
    print('template<unsigned V>struct I{static constexpr unsigned n=V;};')
    print('int main(){volatile int z=0;printf("%u %u %u\\n",I<f(0)>::n,I<f(1)>::n,I<f(2)>::n);printf("%u %u %u\\n",f(z),f(z+1),f(z+2));}')
