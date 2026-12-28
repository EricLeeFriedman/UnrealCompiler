# comparison.py SEED N: comparisons: defaulted and written <=>, ==, <, rewritten and reversed, of members, bases, arrays, templates, mixed types; values, categories and
# the order operators run in.
import re,random, sys
PRE='''extern "C" int printf(const char*, ...);
namespace std {
struct partial_ordering { signed char value; static const partial_ordering less, equivalent, greater, unordered;
#define REL(T) friend constexpr bool operator==(T a, int) { return a.value == 0; } friend constexpr bool operator<(T o, int) { return o.value == -1; } friend constexpr bool operator>(T o, int) { return o.value == 1; } friend constexpr bool operator<=(T o, int) { return o.value == 0 || o.value == -1; } friend constexpr bool operator>=(T o, int) { return o.value >= 0; } friend constexpr bool operator<(int, T o) { return o.value == 1; } friend constexpr bool operator>(int, T o) { return o.value == -1; } friend constexpr bool operator<=(int, T o) { return o.value >= 0; } friend constexpr bool operator>=(int, T o) { return o.value == 0 || o.value == -1; } friend constexpr T operator<=>(T o, int) { return o; } friend constexpr T operator<=>(int, T o) { return o.value == -128 ? o : T{(signed char)-o.value}; } friend constexpr bool operator==(T, T) = default;
 REL(partial_ordering) };
inline constexpr partial_ordering partial_ordering::less{-1}, partial_ordering::equivalent{0}, partial_ordering::greater{1}, partial_ordering::unordered{-128};
struct weak_ordering { signed char value; static const weak_ordering less, equivalent, greater; constexpr operator partial_ordering() const { return partial_ordering{value}; } REL(weak_ordering) };
inline constexpr weak_ordering weak_ordering::less{-1}, weak_ordering::equivalent{0}, weak_ordering::greater{1};
struct strong_ordering { signed char value; static const strong_ordering less, equal, greater, equivalent; constexpr operator partial_ordering() const { return partial_ordering{value}; } constexpr operator weak_ordering() const { return weak_ordering{value}; } REL(strong_ordering) };
inline constexpr strong_ordering strong_ordering::less{-1}, strong_ordering::equal{0}, strong_ordering::greater{1}, strong_ordering::equivalent{0};
}
constexpr bool ce() { return __builtin_is_constant_evaluated(); }
inline constexpr void T(int n) { if (!ce()) printf("%d.", n); }
constexpr int nm(std::partial_ordering o) { return 1000 + o.value; } constexpr int nm(std::weak_ordering o) { return 2000 + o.value; } constexpr int nm(std::strong_ordering o) { return 3000 + o.value; }
constexpr int nm(bool b) { return b; } constexpr int nm(int b) { return 7000 + b; }
enum Ea { ea0, ea1 }; enum class Eb : unsigned char { a, b = 200 };
'''
CATS=['std::strong_ordering','std::weak_ordering','std::partial_ordering']
def prog(R):
    L=[PRE]; cls=[]  # (name, {ctor value makers}, constexpr ok)
    tid=[10]
    def t(): tid[0]+=1; return tid[0]
    prim=[('int',['1','2','-3']),('unsigned',['1u','2u','4000000000u']),('char',["'a'","'b'"]),('double',['1.5','2.5','-0.5']),('float',['1.f','2.f']),('Ea',['ea0','ea1']),('Eb',['Eb::a','Eb::b']),('bool',['true','false']),('long long',['1ll','-9ll']),('unsigned char',['1','200']),('short',['3','-4'])]
    if R.random()<.5: prim.append(('double',['__builtin_nan("")','1.0']))
    n=R.randint(3,6)
    for i in range(n):
        nme=f'C{i}'; tm=R.random()<.3
        mem=[];vals=[]
        base=None
        cand=[c for c in cls]
        if cand and R.random()<.4: base=R.choice(cand)
        def one():
            if cand and R.random()<.45:
                c=R.choice(cand); return c[0], lambda c=c:c[1]()
            p=R.choice(prim); return p[0], lambda p=p:R.choice(p[1])
        body=[]
        gens=[]
        if base: gens.append(lambda b=base:b[1]())
        for m in range(R.randint(0 if base else 1,3)):
            ty,g=one()
            if R.random()<.25:
                k=R.randint(1,3); body.append(f'{ty} m{m}[{k}];'); gens.append(lambda g=g,k=k:'{'+', '.join(g() for _ in range(k))+'}')
            else: 
                body.append(f'{ty} m{m};'); gens.append(g)
        ok=[c for c in CATS]
        if any(re.search(r'(double|float|C\d) ',x) for x in body) or base: ok=ok[2:] if R.random()<.8 else ok
        first=None
        self=nme
        cat=R.choice(['auto','auto']+ok)
        form=R.choice(['spc','spc','spceq','eq','cust','custeq','lt','frspc','defrel','ref','none' if i<n-1 else 'spc'])
        ops=[]
        key=t()
        cx='constexpr '
        if form in('spc','spceq'): ops.append(f'{cx}{cat} operator<=>(const {self}&) const = default;')
        if form=='spceq': ops.append(f'{cx}bool operator==(const {self}& o) const {{ T({key}); return {R.choice(["true","false"])}; }}')
        if form=='frspc': ops.append(f'friend {cx}{cat} operator<=>(const {self}&, const {self}&) = default;')
        if form=='eq': ops.append(R.choice([f'{cx}bool operator==(const {self}&) const = default;',f'friend {cx}bool operator==({self}, {self}) = default;',f'friend {cx}bool operator==(const {self}&, const {self}&) = default;']))
        if form=='cust' or form=='custeq':
            cc=R.choice(CATS); v=R.choice(['less','greater','equivalent'])
            ops.append(R.choice([f'{cx}{cc} operator<=>(const {self}&) const {{ T({key}); return {cc}::{v}; }}',f'friend {cx}{cc} operator<=>(const {self}& a, const {self}& b) {{ T({key}); return &a < &b ? {cc}::{v} : {cc}::equivalent; }}']) if R.random()<1 else '')
            if 'a < &b' in ops[-1]: ops[-1]=ops[-1].replace('&a < &b ? ','false ? ')
        if form=='custeq': ops.append(f'{cx}bool operator==(const {self}&) const {{ T({key}+100); return {R.choice(["true","false"])}; }}')
        if form=='custeq' and R.random()<.4: ops.append(f'{cx}bool operator<(const {self}&) const {{ T({key}+200); return {R.choice(["true","false"])}; }}')
        if form=='lt': ops+= [f'{cx}bool operator<(const {self}& o) const {{ T({key}); return {R.choice(["true","false"])}; }}',f'{cx}bool operator==(const {self}& o) const {{ T({key}+100); return {R.choice(["true","false"])}; }}']
        if form=='defrel': ops+= [f'{cx}{cat} operator<=>(const {self}&) const = default;',f'{cx}bool operator{R.choice(["<",">","<=",">=","!="])}(const {self}&) const = default;']
        if form=='ref': ops+= [f'{cx}{R.choice(CATS)} operator<=>(const {self}&) const = default;']
        # mixed
        if R.random()<.5: 
            ty=R.choice(['int','double','Eb']); cc=R.choice(CATS); k2=t()
            ops.append(R.choice([f'{cx}{cc} operator<=>({ty} v) const {{ T({k2}); return {cc}::{R.choice(["less","greater"])}; }}',f'friend {cx}{cc} operator<=>({ty} v, const {self}&) {{ T({k2}); return {cc}::{R.choice(["less","greater"])}; }}']))
            if R.random()<.6: ops.append(R.choice([f'{cx}bool operator==({ty} v) const {{ T({k2}+100); return {R.choice(["true","false"])}; }}',f'friend {cx}bool operator==({ty} v, const {self}&) {{ T({k2}+100); return {R.choice(["true","false"])}; }}']))
        R.shuffle(ops)
        L.append((f'template <class Z> ' if tm else '')+f'struct {nme}{"t" if tm else ""}{" : "+base[0] if base else ""} {{ '+' '.join(body+ops).replace(self,self+'t' if tm else self)+' };'+(f' using {nme} = {nme}t<int>;' if tm else ''))
        cls.append((nme,lambda gens=gens:'{'+', '.join(g() for g in gens)+'}'))
    L.append('template <class A, class B> void all(const A& a, const B& b) {')
    for o in ['==','!=','<','>','<=','>=','<=>']:
        L.append(f'  if constexpr (requires {{ a {o} b; }}) printf("{o}:%d ", nm(a {o} b)); else printf("{o}:no ");' if o!='<=>' or 1 else '')
    L.append('  printf("| "); }')
    R2=[]
    for k in range(4):
        for c in cls:
            a,b=c[1](),c[1]()
            if R.random()<.35: b=a
            R2.append(f'{{ const {c[0]} a{a}, b{b}; all(a, b); }}')
    for c in cls:
        a=c[1]()
        R2.append(f'{{ {c[0]} a{a}; all(a, 1); all(2, a); all(a, 1.5); all(Eb::b, a); }}')
        d=R.choice(cls); R2.append(f'{{ {c[0]} a{a}; {d[0]} b{d[1]()}; all(a, b); all(b, a); }}')
        if R.random()<.8:
            g=R.choice(['<','==','<=','!=','>='])
            b=c[1]()
            L.append(f'constexpr {c[0]} x{c[0]}{a}, y{c[0]}{b}; template <class A> constexpr int k{c[0]}(const A& a, const A& b) {{ if constexpr (requires {{ a {g} b; }}) return nm(a {g} b); else return -1; }}')
            R2.append(f'{{ constexpr int k = k{c[0]}(x{c[0]}, y{c[0]}); printf("k%d ", k); }}')
    L.append('int run() {\n '+'\n '.join(R2)+'\n return 0; }')
    return '\n'.join(L)+'\n'
seed,n=int(sys.argv[1]),int(sys.argv[2])
for i in range(n): print(f'%% {seed}_{i}'); print(prog(random.Random(seed*100003+i)),end='')
