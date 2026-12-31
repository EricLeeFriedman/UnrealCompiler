# op_builtin.py SEED COUNT: enumerations, and classes that convert to numbers, enumerations and pointers, under operators for which the
# program has functions and templates of its own beside the built-in ones: which of them each expression calls, or that it may not be
# written ("requires").
import random,sys
seed,count=int(sys.argv[1]),int(sys.argv[2]); R=random.Random(seed)
PRE='''extern "C" int printf(const char*,...);
template<int N>struct K{static constexpr int n=N;};
template<int N>int own(){return N;}
template<class T>int show(T){return sizeof(T)==1?-1:sizeof(T)==2?-2:sizeof(T)==4?-4:-8;}
template<int N>int show(K<N>){return N;}
'''
ENUMS=['enum class A{z,y,x};','enum B{p,q,r};','enum C:unsigned char{c0,c1};','enum class D:short{d0,d1};']
CMP=['==','!=','<','>','<=','>=']; ARITH=['+','-','*','&','|','^','<<']; LOGIC=['&&','||']; ASSIGN=['+=','-=','|=','&=','<<=','*=']; UNARY=['!','~','-','+','*']
def param(t):
    return R.choice([t,'const %s&'%t,t,t+'&','const '+t,t+'&&'])
for case in range(count):
    out=[PRE]+ENUMS
    conv=R.sample(['int','A','B','C','double','char*','const char*','bool','D','long long','void*'],R.randint(1,2))
    out.append('struct S{%s};'%''.join('%soperator %s()const{return %s;}'%(R.choice(['','','','explicit ']),c,'{}' if c in 'ABCD' else '0') for c in conv))
    if R.random()<.35:
        # (A conversion function template beside them. Not "operator T*()" beside a pointer: clang takes "const volatile char*" for one too; nor beside a scoped enumeration.)
        extra=R.choice((['template<class T>operator T*()const{return nullptr;}'] if not any(x in out[-1] for x in ('*()const','operator A','operator D')) else [])+
                       ['struct Z{};template<class T,class=T>operator Z()const{return {};}','template<class T>explicit operator T()const{return T{};}'])
        out[-1]=out[-1][:-2]+extra+'};'
    out.append('struct M{M(%s){}%s};'%(R.choice(['int','A','B','double','const char*']),R.choice(['','operator int()const{return 1;}','operator B()const{return p;}'])))
    ops=R.sample(CMP,2)+R.sample(ARITH,2)+R.sample(LOGIC,1)+R.sample(ASSIGN,1); types=['A','B','C','D','S','M']; n=10
    signs=R.sample(UNARY,2)
    for op in signs:
        for _ in range(R.randint(0,2)):
            n+=1; k=R.randint(0,3)
            out.append(('template<class T>K<%d> operator%s(%s){return {};}'%(n,op,param('T'))) if k==0 else 'K<%d> operator%s(%s){return {};}'%(n,op,param(R.choice(types))))
    for op in ops:
        for _ in range(R.randint(1,3)):
            n+=1; k=R.randint(0,7); own=R.choice(['A','B','C','D','S','M']); other=R.choice(types+['int','double','unsigned','const char*','bool'])
            ret,val='K<%d>'%n,'{}'
            if k==0: out.append('template<class T>%s operator%s(T,T){return %s;}'%(ret,op,val))
            elif k==1: out.append('template<class T>%s operator%s(const T&,const T&){return %s;}'%(ret,op,val))
            elif k==2: out.append('template<class T>%s operator%s(%s,%s){return %s;}'%(ret,op,param(own),param('T'),val))
            elif k==3: out.append('template<class T>%s operator%s(%s,%s){return %s;}'%(ret,op,param('T'),param(own),val))
            elif k==4: out.append('template<class T,class U>%s operator%s(%s,%s){return %s;}'%(ret,op,param('T'),param('U'),val))
            else:
                a,b=param(own),param(other)
                if R.random()<.5: a,b=b,a
                out.append('%s operator%s(%s,%s){return %s;}'%(ret,op,a,b,val))
    vals=['a','b','c','d','s','m','cs','ca','cb','1','2.5','true','nullptr','p0','A::y','r','S{}']
    out.append('A a{};B b{};C c{};D d{};S s{};M m{%s};const S cs{};const A ca{};const B cb{q};char*p0=nullptr;'%'{}')
    body=[];tests=[]
    for i in range(26):
        op=R.choice(ops+[R.choice(CMP+ARITH+LOGIC+ASSIGN)]); x,y=R.choice(vals),R.choice(vals)
        if x in('1','2.5','true','nullptr') and y in('1','2.5','true','nullptr'): x=R.choice(['a','b','s'])
        tests.append((x,op,y))
    for i,(x,op,y) in enumerate(tests):
        out.append('template<class X,class Y>int t%d(X&&x,Y&&y){if constexpr(requires{static_cast<X&&>(x)%sstatic_cast<Y&&>(y);})return show(static_cast<X&&>(x)%sstatic_cast<Y&&>(y));else return -100;}'%(i,op,op))
        body.append('printf("t%d=%%d ",t%d(%s,%s));'%(i,i,x,y))
    for i in range(26,34):
        op,x=R.choice(signs+[R.choice(UNARY)]),R.choice(vals)
        out.append('template<class X>int t%d(X&&x){if constexpr(requires{%sstatic_cast<X&&>(x);})return show(%sstatic_cast<X&&>(x));else return -100;}'%(i,op,op))
        body.append('printf("t%d=%%d ",t%d(%s));'%(i,i,x))
    print('%%%% b%d'%case); print('\n'.join(out)); print('int run(){%sreturn 0;}'%''.join(body))
