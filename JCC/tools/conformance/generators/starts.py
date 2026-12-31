# starts.py SEED COUNT: variables of static storage of many kinds, whose initializers call functions that write a line when they are run and
# not evaluated while compiling; an object made first reads those that hold values. So: what is there before the program starts, and in
# which order the rest is made and ended.
import random,sys
seed,count=int(sys.argv[1]),int(sys.argv[2]); R=random.Random(seed)
PRE='''extern "C" int printf(const char*,...);
constexpr bool ce(){return __builtin_is_constant_evaluated();}
constexpr int T(int n){if(!ce())printf("%d.",n);return n;}
int rt(int n){printf("rt%d.",n);return n;}
template<class X>constexpr X&id(X&x){T(1);return x;}
template<class X>constexpr X&&mv(X&x){T(2);return static_cast<X&&>(x);}
template<class X>constexpr X*ad(X&x){T(3);return &x;}
template<class X>constexpr X&at(X*x,int i){T(4);return x[i];}
struct S{int v;constexpr S(int x):v(T(x)){}constexpr S(const S&o):v(o.v+1){T(5);}constexpr int g()const{T(6);return v;}constexpr int&r(){T(7);return v;}constexpr S&me(){T(8);return *this;}constexpr operator int()const{T(9);return v;}};
struct E:S{int w=T(12);constexpr E(int x):S(x+1){}~E(){printf("~E%d.",v+w);}};
struct G{int a;S s;int b[2];int*p;constexpr int&el(int i){T(10);return b[i];}constexpr S&&gs()&&{T(11);return static_cast<S&&>(s);}};
struct V{int q=T(13);virtual int f()const{return q;}constexpr V(){}constexpr V(int x):q(x){}};struct W:V{int f()const override{return q*2;}constexpr W(int x):V(T(x)){}};
union U{int i;float f;constexpr U(int x):i(T(x)){}constexpr U(float x):f(x){}};
'''
def lit(c): return R.choice(c+[str(R.randint(1,99))])
def num(c,d=0):
    k=R.randint(0,13 if d<3 else 4)
    if k<2 or not c and k in(3,4): return str(R.randint(1,99))
    if k==2: return 'T(%d)'%R.randint(20,99)
    if k in(3,4): return R.choice(c)
    if k==5: return '(%s+%s)'%(num(c,d+1),num(c,d+1))
    if k==6: return 'S(%s).g()'%num(c,d+1)
    if k==7: return '(%s?%s:%s)'%(num(c,d+1),lit(c),lit(c))  # (clang runs both sides of one that it can fold and that is no constant)
    if k==8: return '[](int x){return x+%d;}(%s)'%(R.randint(1,9),num(c,d+1))
    if k==9: return '(T(14),%s)'%num(c,d+1)
    if k==10: return 'int(S{%s})'%num(c,d+1)
    if k==11: return 'E(%s).w'%num(c,d+1) if R.random()<.3 else 'V(%s).q'%num(c,d+1)
    if k==12: return '(ce()?%s:%s)'%(lit(c),lit(c))
    return 'rt(%d)'%R.randint(1,9) if R.random()<.4 else 'sizeof(int)*%s'%R.randint(1,5)
class P:
    def __init__(s): s.ints=[];s.objs=[];s.aggs=[];s.arrs=[];s.cons=[];s.shown=[];s.early=[]
    def place(s):
        o=[]
        if s.ints: x=R.choice(s.ints);o+=[x,'id(%s)'%x,'*ad(%s)'%x,'*&%s'%x]
        if s.objs: x=R.choice(s.objs);o+=[x+'.v',x+'.r()',x+'.me().v',x+'.me().r()','id(%s).v'%x,'mv(%s).r()'%x]
        if s.aggs: x=R.choice(s.aggs);o+=[x+'.a',x+'.s.r()',x+'.b[1]',x+'.el(%d)'%R.randint(0,1),'ad(%s)->a'%x,'id(%s).b[0]'%x,'at(%s.b,1)'%x,'ad(%s.s)->r()'%x]
        if s.arrs: x=R.choice(s.arrs);o+=[x+'[1]','*(%s+1)'%x,'at(%s,2)'%x,'ad(%s)[0][1]'%x,'%s[%s%%3]'%(x,R.choice(s.cons+['4']))]
        return R.choice(o) if o else None
    def obj(s):
        o=[]
        if s.objs: x=R.choice(s.objs);o+=[x,x+'.me()','id(%s)'%x,'*ad(%s)'%x]
        if s.aggs: x=R.choice(s.aggs);o+=[x+'.s','id(%s).s'%x,'%s.s.me()'%x]
        return R.choice(o) if o else None
def var(p,n,where):
    k=R.randint(0,17) if where!='ct' else R.choice([0,3,4,5,6,7,13,14,15]); x='x%d'%n; c=p.cons
    pre={'ns':R.choice(['','','static ','inline ']),'fn':'static ','cl':'static inline ','ct':'static inline '}[where]
    if k==0: p.ints.append(x);p.shown.append(x);p.early.append(x);return pre+'int %s%s;'%(x,R.choice(['=%s','{int(%s)}','(%s)'] if where[0]!='c' else ['=%s','{int(%s)}'])%num(c))
    if k in(1,2): (p.cons.append(x) if (p.shown.append(x) or 1) else 0);return pre+'const int %s=%s;'%(x,num(c))
    if k in(3,4): p.objs.append(x);p.shown.append(x+'.v');p.early.append(x+'.v');return pre+'%s %s%s;'%('S',x,R.choice(['{int(%s)}','=S(%s)'])%num(c))
    if k==5: p.shown.append(x+'.v');p.shown.append(x+'.w');p.early.append(x+'.v');p.objs.append(x);return pre+'E %s{int(%s)};'%(x,num(c))
    if k==6:
        q=p.place();p.aggs.append(x);p.shown+=[x+'.a',x+'.s.v',x+'.b[1]',x+'.p?*%s.p:-1'%x];p.early+=[x+'.a',x+'.s.v',x+'.b[1]']
        return pre+'G %s={int(%s),S(%s),{int(%s),int(%s)},%s};'%(x,num(c),num(c),num(c),num(c),'&'+q if q else 'nullptr')
    if k==7: p.arrs.append(x);p.shown+=[x+'[0]',x+'[2]'];p.early+=[x+'[0]',x+'[2]'];return pre+'int %s[3]={int(%s),int(%s),%s};'%(x,num(c),num(c),R.choice(['7','int(%s)'%num(c)]))
    if k in(8,9):
        q=p.place()
        if q:
            p.shown.append(x);t=R.choice(['int&','const int&','auto&','int&&','const int&&'])
            if '&&' in t: q=R.choice(['mv(%s)','static_cast<int&&>(%s)'])%q
            else: p.ints.append(x) if 'const' not in t else 0
            return pre+'%s %s=%s;'%(t,x,q)
    if k==10:
        q=p.place()
        if q: p.shown.append('*'+x);p.ints.append('*'+x) if 0 else 0;return pre+'int*%s%s=%s;'%(R.choice(['','const ']),x,R.choice(['&%s','ad(%s)'])%q)
    if k==11:
        q=p.obj()
        if q: p.shown.append(x+'.v');t=R.choice(['S&','const S&','auto&&']);p.objs.append(x) if t!='const S&' else 0;return pre+'%s %s=%s;'%(t,x,q)
    if k==12: p.shown.append(x);return pre+'const int&%s=%s;'%(x,num(c))
    if k==13: p.shown.append(x+'.f()');p.early.append(x+'.q');return pre+'W %s{int(%s)};'%(x,num(c))
    if k==14: p.shown.append(x+'.i');p.early.append(x+'.i');return pre+'U %s{int(%s)};'%(x,num(c))
    if k==15 and p.objs+p.aggs: q=p.obj();p.shown.append(x+'.v');p.early.append(x+'.v');return pre+'S %s=%s;'%(x,q)
    if k==16 and where[0]!='c' and p.arrs+p.aggs:
        pre='static ' if where=='fn' else R.choice(['','static ']);a=R.choice(p.arrs) if p.arrs else None
        if a:
            p.shown+=[x+'b',x+'c'];return pre+'auto%s[%sa,%sb,%sc]=%s;'%(R.choice(['','&','&&']),x,x,x,R.choice([a,'id(%s)'%a]))
    if k==17 and where=='ns': p.shown.append(x+'<3>');return 'template<int K>%sint %s=%s+K;'%(R.choice(['','static ','inline ']),x,num(c))
    p.shown.append(x+'()');return pre+'constexpr auto %s=[]{return %s;};'%(x,num([])) 
for i in range(count):
    print('%%%% s%d\n%s'%(i,PRE)); n=0; p=P(); out=[]
    for _ in range(R.randint(3,8)):
        n+=1;out.append(var(p,n,'ns'))
    for j in range(R.choice([0,0,1,1,1,2])):
        m='M%d'%j; q=P();q.cons=list(p.cons);q.ints=list(p.ints);q.objs=list(p.objs);q.aggs=list(p.aggs);q.arrs=list(p.arrs)
        # (A class, a template, one given anew for int; and one with a class in it, or that nothing names.)
        kind=R.choice(['','','template','template','anew','anew','within'])
        b='';
        for _ in range(R.randint(1,4)): n+=1;b+=var(q,n,'ct' if kind=='template' else 'cl')  # (a template's constants are made before its others)
        if kind in('within','anew') and R.random()<.6:
            inner=P();c=''
            for _ in range(R.randint(1,3)): n+=1;c+=var(inner,n,'cl')
            b=R.choice(['%s struct I{%s};'%(b,c),'struct I{%s};%s'%(c,b)])
        head={'':'','within':'','template':'template<class X>','anew':'template<class X>struct %s;template<>'%m}[kind]
        out.append('%sstruct %s{%sstatic void show(){%s}};'%(head,m+('<int>' if kind=='anew' else ''),b,''.join('printf("%%d ",int(%s));'%e for e in q.shown)))
        if R.random()<.75: p.shown.append('(%s%s::show(),0)'%(m,'<int>' if kind in('template','anew') else ''))
        if R.random()<.5: n+=1;out.append(var(p,n,'ns'))
    for j in range(R.randint(1,2)):
        q=P();q.cons=list(p.cons);q.ints=list(p.ints);q.objs=list(p.objs);q.aggs=list(p.aggs);q.arrs=list(p.arrs);b=''
        for _ in range(R.randint(1,4)): n+=1;b+=var(q,n,'fn')
        t=R.randint(0,2)
        out.append(['','inline ','template<int K>'][t]+'int fn%d(){%s%sreturn 0;}'%(j,b,''.join('printf("%%d ",int(%s));'%e for e in q.shown)))
        c='fn%d%s()'%(j,'<1>' if t==2 else '');p.shown+=[c,c]
    ex=[]
    print('void early();struct First{First(){early();}}first;')
    print('\n'.join(out))
    print('void early(){%sprintf("|");}'%''.join('printf("%%d ",int(%s));'%e for e in p.early))
    print('int main(){printf("\\n");%sprintf("\\n");return 0;}'%''.join('printf("%%d ",int(%s));'%e for e in p.shown))
