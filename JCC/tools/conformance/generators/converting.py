# converting.py SEED COUNT: classes with one to three conversion functions and some operators, their objects used as numbers, pointers,
# conditions and arguments everywhere the language takes one: in a constant and at run time.
import random,sys
seed,count=int(sys.argv[1]),int(sys.argv[2]); R=random.Random(seed); INH=seed%2==0
def cls():
    o=[];have=[]
    q=lambda:R.choice([' const',' const',' const',' const&','&&','&',' const','']) 
    conv=[('int','v%s'),('bool','v>1'),('double','v+.5'),('const int*','p'),('long long','v*3ll'),('U','U(v&3)'),('unsigned char','(unsigned char)(v*50)')]
    for t,b in R.sample(conv,R.choice([1,1,1,2,2,3])):
        k=R.randint(1,9); have.append(t)
        b={'int':'v+%d'%k,'bool':'v>%d'%(k//2),'double':'v+.5','const int*':'p+%d'%(k%3),'long long':'v*%dll'%k,'U':'U((v+%d)&3)'%k,'unsigned char':'(unsigned char)(v*50)'}[t]
        o.append('constexpr %soperator %s()%s{return %s;}'%(R.choice(['','','','explicit ']),t,q(),b))
    for _ in range(R.choice([0,1,1,2,3])):
        op=R.choice(['+','-','*','==','<','|','==','<','%'])
        ret='bool' if op in('==','<') else R.choice(['int','C','long long'])
        k=R.randint(1,90); 
        form=R.randint(0,4)
        def body(a,b): 
            x='%s*%d+%s'%(a,R.randint(2,9),b)
            return '(%s)%%2==0'%x if ret=='bool' else 'C{%s+%d,p}'%(x,k) if ret=='C' and form<2 else 'C{%s+%d,nullptr}'%(x,k) if ret=='C' else x+'+%d'%k
        if form==0: s='constexpr %s operator%s(const C&o)const{return %s;}'%(ret,op,body('v','o.v'))
        elif form==1: s='constexpr %s operator%s(int o)const{return %s;}'%(ret,op,body('v','o'))
        elif form==2: s='friend constexpr %s operator%s(const C&a,const C&o){return %s;}'%(ret,op,body('a.v','o.v'))
        elif form==3: s='friend constexpr %s operator%s(C a,%s o){return %s;}'%(ret,op,R.choice(['int','double','long']),body('a.v','(int)o'))
        else: s='friend constexpr %s operator%s(int o,C a){return %s;}'%(ret,op,body('a.v','o'))
        o.append(s)
    if R.random()<.25: o.append('constexpr %s operator%s()const{return v+%d;}'%(R.choice(['int','bool','long']),R.choice(['-','!','~','+','*']),R.randint(20,60)))
    if R.random()<.15: o.append('constexpr C&operator+=(%s o){v=v*2+o;return *this;}'%R.choice(['int','const C&'][:1]))
    if R.random()<.15: o.append('constexpr C&operator++(){v+=20;return *this;}')
    if R.random()<.12: o.append('constexpr int operator[](int k)const{return v*k+5;}')
    if R.random()<.12: o.append('constexpr int operator()(int k)const{return v+k;}')
    R.shuffle(o)
    if INH and R.random()<.7:
        cut=R.randint(0,len(o)); lo=[x for x in o[:cut] if 'C' not in x.replace('const','')]; hi=[x for x in o[:cut] if x not in lo]+o[cut:]
        return 'struct B{int v;const int*p;'+''.join(lo)+'};struct C:B{constexpr C(int a,const int*b):B{a,b}{}constexpr C():B{0,nullptr}{}'+''.join(hi)+'};',have
    return 'struct C{int v;const int*p;'+''.join(o)+'};',have
obj=lambda:R.choice(['a','b','a','b','cc','C{%d,arr}'%R.randint(0,5),'static_cast<C&&>(a)','(b)','mk(%d)'%R.randint(0,4),'h.c','ca[1]','*pc','(i?a:b)','r'])
num=lambda:R.choice(['i','j','2','3','1ll','2.5','4u',"'\\3'",'true','x','ub','(short)5'])
def ex(d=0):
    k=R.randint(0,15)
    o=obj()
    if k<5: 
        l,r=R.choice([(o,num()),(num(),o),(o,obj())]); return '(%s%s%s)'%(l,R.choice('+ - * == != < > <= >= && || | & ^ << % +'.split()),r)
    if k==5: return '(%s%s)'%(R.choice('- ! ~ + *'.split()),o)
    if k==6: return '(%s?%s:%s)'%(R.choice([o,'i']),R.choice([num(),'a','2']),R.choice([num(),'b','3']))
    if k==7: return '%s(%s)'%(R.choice(['static_cast<int>','static_cast<double>','bool','int','static_cast<long long>','(short)','static_cast<unsigned char>','double','static_cast<U>']),o)
    if k==8: return '%s(%s)'%(R.choice(['ti','td','tl','tb','tcr','tuc','tov','tar','tu']),o)
    if k==9: return '(%s)'%R.choice(['arr[%s]'%o,'*(arr+%s)'%o,'*(%s+1)'%o,'(%s)[1]'%o,'%s-arr'%o,'%s==arr+1'%o,'%s!=nullptr'%o])
    if k==10: return '[](%s q){return %s;}(%s)'%(R.choice(['int','long long','bool','unsigned char','const int&','double','int&&']),R.choice(['q+1','q*2','q']),o)
    if k==11: return '[](auto q,auto&&w){return q%sw;}(%s,%s)'%(R.choice('+ - == < * |'.split()),o,R.choice([obj(),num()]))
    if k==12: return 'S1{%s}.k'%o
    if k==13: return 'S2(%s).k'%o
    if k==14 and d<2: return '(%s%s%s)'%(ex(d+1),R.choice('+ - * |'.split()),ex(d+1))
    return '(%s,%s)'%(o,ex(d+1)) if d<2 else '1'
def st():
    k=R.randint(0,13); o=obj()
    if k<4: return 'O(%s);'%ex()
    if k==4: return '%s x%s;O(y);'.replace('x','y')%(R.choice(['int','bool','double','long long','const int*','auto','unsigned char','U','const int&']),R.choice(['=%s','(%s)','{%s}'])%o)
    if k==5: return 'x%s=%s;O(x);'%(R.choice(['','+','-','*','|','<<']),o)
    if k==6: return 'if(%s)O(1);else O(2);'%R.choice([o,'!'+o,o+'&&i',o+'||j',o+'==2'])
    if k==7: return 'switch(%s){case 1:O(4);break;case 3:O(5);break;case 6:O(7);default:O(6);}'%o
    if k==8: return 'for(int k=0;k<%s&&k<4;++k)O(k);'%o
    if k==9: return 'd%s=%s;O(d);'%(R.choice(['','+','-','*']),o)
    if k==10: return 'int z[3]={%s,%s};O(z[0]+z[1]);'%(o,obj())
    if k==11: return 'pp=%s;O(*pp);'%o
    if k==12: return '%s;O(a);'%R.choice(['a+=%s'%num(),'++a','a=b','a=C{%s,arr}'%num()])
    return 'for(int k=0;%s;++k){if(k>2)break;O(k);--a.v;}'%R.choice(['a','a&&k<2','a!=k'])
for t in range(count):
    c,h=cls()
    print('%%%% o%d\nextern "C" int printf(const char*,...);\nenum U{ua=0,ub=1,uc=2,ud=3};constexpr int arr[]={3,1,4,1,5,9,2,6,5,3,5,8,9,7,9};'%t)
    print(c)
    print('struct H{int z;C c;};constexpr C mk(int k){return C{k,arr+1};}\nstruct S1{int k;};struct S2{int k;constexpr S2(int q):k(q+100){}constexpr S2(double q):k((int)(q*2)+200){}};\nconstexpr int ti(int q){return q*2;}constexpr double td(double q){return q*2;}constexpr long long tl(long long q){return q*3;}constexpr int tb(bool q){return q+10;}constexpr int tcr(const int&q){return q+1;}constexpr int tuc(unsigned char q){return q;}constexpr int tov(int){return 1;}constexpr int tov(double){return 2;}constexpr int tov(const int*){return 3;}constexpr int tar(const int*q){return q[1];}constexpr int tu(U q){return q;}')
    print('struct Hs{unsigned h=7;constexpr void operator()(long long q){h=h*31+(unsigned)q;}constexpr void operator()(int q){h=h*31+q*3;}constexpr void operator()(bool q){h=h*31+q*5+1;}constexpr void operator()(double q){h=h*31+(unsigned)(int)(q*8);}constexpr void operator()(const int*q){h=h*31+*q;}constexpr void operator()(const C&q){h=h*31+q.v*11;}};')
    n=R.choice([1,1,1,2])
    print('constexpr unsigned f(C a,C b,int i,int j){const C cc{4,arr};H h{1,{2,arr+2}};C ca[2]={{1,arr},{3,arr+3}};const C*pc=&cc;C&r=a;int x=5;double d=1.5;const int*pp=arr;Hs O;(void)h;(void)ca;(void)pc;(void)r;(void)x;(void)d;(void)pp;%s return O.h;}'%''.join('{%s}'%st() for _ in range(n)))
    print('template<unsigned V>struct I{static constexpr unsigned n=V;};\nint main(){volatile int one=1;printf("%u %u\\n",I<f(C{1,arr},C{2,arr+1},1,0)>::n,f(C{one,arr},C{one+1,arr+one},one,one-1));}')
