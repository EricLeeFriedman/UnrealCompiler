# traits.py SEED N: the compiler's built-in type traits of random classes, unions, closures, enumerations, arrays, references and functions:
# classes with special members that are defaulted, deleted, private, constrained, explicit or may throw, members and bases of other such
# classes, bit-fields, anonymous unions and initializers (no volatile objects, and none copied from a non-const one alone). Each line of what is printed is one trait of one type (or two or three types).
import random,sys
seed=int(sys.argv[1]); n=int(sys.argv[2])
ONE='''__is_trivially_copyable __is_trivial __is_pod __is_standard_layout __is_aggregate __is_empty __is_polymorphic __is_abstract __is_final __is_literal_type
__is_trivially_destructible __is_nothrow_destructible __is_destructible __has_virtual_destructor __has_unique_object_representations __is_class __is_union __is_enum
__has_trivial_destructor __has_trivial_constructor __has_trivial_copy __has_trivial_assign
__is_trivially_equality_comparable __is_trivially_relocatable
__is_bitwise_cloneable __is_scalar __is_object __is_signed __is_compound __is_const __is_volatile __is_scoped_enum sizeof alignof'''.split()
MADE=['__is_constructible','__is_nothrow_constructible','__is_trivially_constructible']
TWO=['__is_assignable','__is_nothrow_assignable','__is_trivially_assignable','__is_convertible_to','__is_nothrow_convertible','__is_convertible','__is_base_of','__is_layout_compatible','__is_pointer_interconvertible_base_of','__reference_binds_to_temporary','__reference_constructs_from_temporary','__reference_converts_from_temporary','__is_same']
PLAIN=['int','double','char','unsigned','E0','E1','S0','int*','const char*','void*','int[3]','S0[2]','int S0::*','int (S0::*)()','decltype(nullptr)','bool','float','long long']
PRE='''extern "C" int printf(const char*, ...);
struct S0 { int v; }; enum E0 { e0 }; enum class E1 : char { e1 };
template <int N> concept Is = N == 1;
'''
class P:
    def __init__(s,r): s.r=r; s.cls=[]; s.finals=set(); s.unions=set()
    def ty(s):
        r=s.r; x=r.choice(s.cls*3+PLAIN if s.cls else PLAIN)
        if '[' in x or '*' in x: return x
        return r.choice(['','','','','const '])+x+r.choice(['','','','','&','&&'])
    def body(s,c,i,union,bases,tmpl):
        r=s.r; o=[]
        some=lambda p: r.random()<p
        ne=lambda: r.choice(['','','','',' noexcept',' noexcept(false)',' noexcept(sizeof(int) == 4)'])
        cst=lambda: r.choice(['','','','','constexpr '])
        req=lambda: r.choice(['','','','','',' requires (sizeof(V) == 4)',' requires Is<sizeof(V)>']) if tmpl else ''
        def special(head,pure=''):
            k=r.random()
            if k<.35: return f'{head}{r.choice(["","",""," noexcept"])}{req()} = default;'
            if k<.5: return f'{head}{req()} = delete;'
            return f'{head}{ne()}{req()};'
        field=lambda k: r.choice([f'int m{k};',f'int m{k};',f'short m{k};',f'char m{k};',f'double m{k};',f'int m{k} : 5;','int : 0;','int : 3;',f'int m{k} = 1;',f'const int m{k};',f'int& m{k};',f'int* m{k};',f'mutable int m{k};',f'volatile int m{k};',
            f'int m{k}[2];',f'S0 m{k};',f'S0 m{k}[2];',f'E1 m{k};',f'bool m{k};',f'float m{k};',f'const int m{k} = 3;',f'union {{ int m{k}; float n{k}; }};',f'struct {{ int m{k}; char n{k}; }};',f'alignas(8) int m{k};',f'static int m{k};',f'static const int m{k} = 2;',f'[[msvc::no_unique_address]] S0 m{k};']
            +([f'{x} m{k};' for x in s.cls]+[f'{x} m{k}[2];' for x in s.cls]+[f'{x}& m{k};' for x in s.cls]+[f'const {x} m{k};' for x in s.cls]+[f'[[msvc::no_unique_address]] {x} m{k};' for x in s.cls])*(2 if s.cls else 1)+([f'V m{k};']*4 if tmpl else []))
        for k in range(r.choice([0,0,1,1,2,3])):
            if some(.12): o.append(r.choice(['private:','protected:','public:']))
            f=field(k)
            if union and ('&' in f): f=f'int m{k};'
            o.append(f)
        opts=[lambda: special(f'{cst()}{c}()'),lambda: special(f'{r.choice(["","","explicit "])}{c}(const {c}&)'),lambda: special(f'{c}({c}&&)'),lambda: special(f'{c}& operator=(const {c}&)'),lambda: special(f'{c}& operator=({c}&&)'),
              lambda: f'{c}& operator=({c}){ne()};',lambda: f'{c}& operator=(const {c}&) &{ne()};',
              lambda: special(f'{cst()}~{c}()'),lambda: special(f'~{c}()'),lambda: f'{c}(int, int = 0){ne()};',lambda: f'explicit {c}(int){ne()};',lambda: f'{c}({s.arg()}){ne()};',lambda: f'template <class W> {c}(W&&){ne()};',lambda: f'template <class W> {c}& operator=(W&&){ne()};',
              lambda: f'template <class... W> {r.choice(["explicit ",""])}{c}(W...){ne()};',lambda: f'{r.choice(["","","explicit "])}operator {s.conv()}() {r.choice(["","const","&","&&","const &"])}{ne()};',lambda: f'void operator=({s.arg()}){ne()};',
              lambda: f'bool operator==(const {c}&) const = default;',lambda: 'int f();',lambda: 'using type = int;',lambda: f'friend bool operator==(const {c}&, const {c}&);',lambda: f'void operator&();',lambda: f'void* operator new(decltype(sizeof 0)) = delete;',lambda: f'void operator delete(void*) = delete;']
        if not union: opts+=[lambda: 'virtual void v();',lambda: 'virtual void v() = 0;' if r.random()<.2 else 'virtual void v();',lambda: f'virtual ~{c}(){ne()};']
        if bases: opts+=[lambda: f'using {(b:=r.choice(bases))}::{b.split("<")[0]};',lambda: f'using {r.choice(bases)}::operator=;']
        seen=set()
        for f in r.choices(opts,k=r.choice([0,0,1,1,2,3,4])):
            if some(.1): o.append(r.choice(['private:','protected:','public:']))
            x=f(); a=x.replace('constexpr ','').replace('explicit ','').replace('virtual ','')
            key=a[:a.index(')')+1] if ')' in a else a
            if key.startswith('~'): key='~'
            if a.startswith('void v'): key='v'
            if 'operator=(' in a and not a.startswith('template'): key='='+a[a.index('operator=(')+10:a.index(')')]
            if 'operator==' in a: key='=='
            if key in seen: continue
            seen.add(key); o.append(x)
        return ' '.join(o)
    def arg(s):
        r=s.r; return r.choice(['int','double','S0','const S0&','S0&','S0&&','E0','int*','const char*','decltype(nullptr)','...']+[x+q for x in s.cls for q in ['','&','const&','&&']]).replace('const&',' const&')
    def conv(s):
        r=s.r; return r.choice(['int','bool','double','S0','S0&','const S0&','S0&&','int*','E0']+s.cls+[x+'&' for x in s.cls]+[x+'&&' for x in s.cls])
    def one(s,i):
        r=s.r; c=f'C{i}'; k=r.random()
        if k<.08 and s.cls:
            b=r.choice(s.cls); s.cls.append(c); s.finals.add(c)
            return r.choice([f'inline auto l{i} = [x = 1](int) {{ return x; }}; using {c} = decltype(l{i});',f'inline auto l{i} = [](int a) noexcept {{ return a; }}; using {c} = decltype(l{i});',f'inline int g{i}; inline auto l{i} = [&r = g{i}] {{ return r; }}; using {c} = decltype(l{i});'])
        union=r.random()<.12; tmpl=r.random()<.25
        can=[x for x in s.cls if x not in s.finals and x not in s.unions]
        bases=r.sample(can,min(len(can),r.choice([1,1,1,2]))) if not union and can and r.random()<.45 else []
        head=('union ' if union else r.choice(['struct ','struct ','struct ','class ']))+r.choice(['']*12+['alignas(16) '])+c
        if r.random()<.08 and not union: head+=' final'; fin=True
        else: fin=False
        if bases: head+=' : '+', '.join(r.choice(['','public ','public ','virtual ','private ','protected ','public virtual '])+b for b in bases)
        t=(f'template <class V> ' if tmpl else '')+head+' { '+r.choice(['public: ' if head.startswith('class') else '',''])+s.body(c,i,union,bases,tmpl)+' };'
        name=c
        if tmpl: name=f'{c}<{r.choice(["int","char","S0"]+s.cls)}>'; t+=f' using D{i} = {name};'; name=f'D{i}'
        s.cls.append(name)
        if fin: s.finals.add(name)
        if union: s.unions.add(name)
        # (Named by its own name as a base: a constructor taken over from D is named by the class template.)
        if tmpl: s.finals.add(name)
        return t
    def program(s):
        r=s.r; o=''
        for i in range(r.choice([3,4,5,6])): o+=s.one(i)+'\n'
        uses=[]
        def say(e): uses.append(f'printf("%s: %d\\n", "{e}", int({e}));')
        for c in s.cls:
            for t in r.sample(ONE,16): say(f'{t}({c})')
            for q in r.sample(['const C','C&','C&&','C[2]','const C&','C[]'],2): say(f'{r.choice(ONE[:-2])}({q.replace("C",c)})')
            for t in MADE:
                say(f'{t}({c})')
                for q in r.sample(['C','C&','const C&','const C'],2): say(f'{t}({c}, {q.replace("C",c)})')
                say(f'{t}({c}, {s.ty()})'); say(f'{t}({c}, {s.ty()}, {s.ty()})')
            for t in TWO[:3]:
                for q in r.sample(['C','C&','const C&'],2): say(f'{t}({c}&, {q.replace("C",c)})')
        for _ in range(60):
            t, to, given = r.choice(TWO+TWO[:6]), s.ty(), s.ty()
            # (clang keeps the const of a number given by value, "int&&" from a "const int", which Microsoft's tests of its library say has none.)
            if t.startswith('__reference_') and '&' not in given: given = given.replace('const ', '').replace('volatile ', '')
            say(f'{t}({to}, {given})')
        for _ in range(12): say(f'{r.choice(MADE)}({s.ty()}, {s.ty()})')
        return o+'int run() {\n'+'\n'.join(dict.fromkeys(uses))+'\nreturn 0; }\n'
for i in range(n):
    print(f'%% {seed}_{i}'); print(PRE+P(random.Random(seed*100003+i)).program())
