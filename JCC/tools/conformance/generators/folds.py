# folds.py SEED COUNT: fold expressions of each form over numbers, enumerations and objects with operators or conversion functions of
# their own: the value and the type of each, in a constant and at run time.
import random,sys
seed,count=int(sys.argv[1]),int(sys.argv[2]); NF=1; R=random.Random(seed)
PRE='''extern "C" int printf(const char*,...);
struct N{int v;constexpr operator int()const{return v;}};
struct K{int v;constexpr operator int()&&{return v+7;}constexpr operator int()const&{return v;}constexpr operator int()&{return v+3;}};
struct M{int v;constexpr operator int()const{return v;}constexpr operator bool()const{return v>1;}constexpr operator double()const{return v+.5;}};
struct D{int v;friend constexpr D operator+(D a,const D&b){return D{a.v*3+b.v};}constexpr D operator-(int k)const{return D{v*5-k};}friend constexpr D operator-(int k,const D&b){return D{b.v*7+k};}friend constexpr D operator*(const D&a,const D&b){return D{a.v-b.v*2};}constexpr operator int()const{return v;}};
struct X{int v;constexpr explicit operator bool()const{return v&1;}friend constexpr X operator^(X a,X b){return X{a.v*2+b.v};}};
enum U{ua=1,ub=2,uc=5};enum class E:unsigned char{a=3,b=200,c=9};constexpr E operator|(E a,E b){return E((int(a)*2+int(b))&255);}
template<class T>constexpr long long val(const T&t){if constexpr(requires{t.v;})return t.v;else return (long long)(t*4);}constexpr long long val(E e){return int(e);}constexpr long long val(U e){return int(e);}
template<class T>struct is{static constexpr int n=9;};template<>struct is<int>{static constexpr int n=1;};template<>struct is<long long>{static constexpr int n=2;};template<>struct is<bool>{static constexpr int n=3;};template<>struct is<double>{static constexpr int n=4;};template<>struct is<D>{static constexpr int n=5;};
template<long long V>struct I{static constexpr long long n=V;};
'''
num=[lambda:str(R.randint(1,6)),lambda:"'\\%d'"%R.randint(1,7),lambda:'%dll'%R.randint(1,9),lambda:'%du'%R.randint(1,9),lambda:R.choice(['true','false']),lambda:'(short)%d'%R.randint(-4,9),lambda:'(unsigned char)%d'%R.randint(200,255)]
flt=[lambda:'%d.5'%R.randint(0,4),lambda:'%d.25f'%R.randint(1,4)]
obj=[lambda:'N{%d}'%R.randint(1,5),lambda:'K{%d}'%R.randint(1,5)]
kinds={'num':num,'flt':num+flt,'n':[obj[0]],'mix':num+obj,'k':[obj[1]],'m':[lambda:'M{%d}'%R.randint(0,4)],'d':[lambda:'D{%d}'%R.randint(1,5)],'di':[lambda:'D{%d}'%R.randint(1,5),num[0]],'x':[lambda:'X{%d}'%R.randint(0,5)],'u':[lambda:R.choice(['ua','ub','uc'])],'un':[lambda:R.choice(['ua','ub','uc']),num[0]],'e':[lambda:R.choice(['E::a','E::b','E::c'])]}
ops={'num':'+ - * & | ^ && || == < , <= !=','flt':'+ - * / && || < ,','n':'+ - * & | ^ && || == < ,','mix':'+ - * & | ^ && || ,','k':'+ - * | && ,','m':'&& || ,','d':'+ * ,','di':'* + ,','x':'^ && || ,','u':'+ - * | & && || == ,','un':'+ - * | == < ,','e':'| ,'}
pats={'num':['n','n+1','(n*2)','-n','T(n)','static_cast<T&&>(n)'],'x':['n','T(n)','static_cast<T&&>(n)'],'d':['n','T(n)','(n+n)'],'k':['n','T(n)','static_cast<T&&>(n)','static_cast<const T&>(n)'],'m':['n','T(n)'],'e':['n','T(n)'],'di':['n','T(n)'],'flt':['n','-n','(n*2)'],'n':['n','T(n)','n+1','-n','static_cast<T&&>(n)']}
for t in range(count):
    out='%%%% f%d\n'%t+PRE; calls=[]
    for i in range(NF):
        k=R.choice(list(kinds)); op=R.choice(ops[k].split()); pat=R.choice(pats.get(k,['n','(n)','T(n)']))
        if any(c in pat for c in '+*-') and not pat.startswith('(') and '<' not in pat: pat='('+pat+')'
        if 'static_cast' in pat or pat=='T(n)': pat='('+pat+')'
        init=R.choice(kinds[k])(); f=R.randint(0,3); n=R.randint(1,4) if f<2 or R.random()<.8 else 0
        fold=['(%s%s...)'%(pat,op),'(...%s%s)'%(op,pat),'(%s%s...%s%s)'%(pat,op,op,init),'(%s%s...%s%s)'%(init,op,op,pat)][f]
        args=','.join(R.choice(kinds[k])() for _ in range(n))
        form=R.randint(0,1) if '&&>' in pat else R.randint(0,2)
        body='auto r=%s;return val(r)*10+is<decltype(r)>::n;'%fold
        if form==0: out+='template<class...T>constexpr long long f%d(T...n){%s}\n'%(i,body); c='f%d(%s)'%(i,args)
        elif form==1: out+='constexpr auto f%d=[]<class...T>(T...n)->long long{%s};\n'%(i,body); c='f%d(%s)'%(i,args)
        else: out+='template<class...T>constexpr long long f%d(const T&...n){%s}\n'%(i,body); c='f%d(%s)'%(i,args)
        calls+=['I<%s>::n'%c,c]
    out+='int main(){%s}\n'%''.join('printf("%d:%%lld %%lld\\n",(long long)%s,(long long)%s);'%(i,calls[2*i],calls[2*i+1]) for i in range(NF))
    print(out,end='')
