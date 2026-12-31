# detection.py SEED N: which expressions are valid for a type: random classes (members const, deleted, private, explicit, ambiguous, static, by
# reference qualifier), enumerations, pointers, arrays and functions under expressions of every kind, asked by a requires-expression, a
# partial specialization with void_t, an overload whose return type is the expression's, a default template argument or a concept. Each line
# of what is printed is one question and its answers.
import random,re,sys
seed=int(sys.argv[1]); n=int(sys.argv[2])
PRE='''extern "C" int printf(const char*, ...);
template <class T> T&& val() noexcept;
template <class...> struct make_void { using type = void; }; template <class... T> using void_t = typename make_void<T...>::type;
template <class T, class U> inline constexpr bool same = false; template <class T> inline constexpr bool same<T, T> = true;
void* operator new(decltype(sizeof 0), void* p) noexcept;
'''
# expressions of a (T&&), b (U&&), T and U
EXPR=['a.m()','a.m(b)','a.m(1)','a.m(b, 1)','a.x','a.x = 1','a.x = b','++a.x','&a.x','T::x','T::m()','T::m(b)','T::s','&T::x','&T::m','a.*(&T::x)','a.template t<int>()','a.template t<U>(b)','a.t(b)',
 'a.b','a.B::x','a.B::m()','typename T::type()','typename T::type(b)','typename T::template tt<U>()','a = b','a = 1','a = {}','a = {1}','a = {b}','a += b','a += {}','a += {b}','a -= {1}','a[{}]','a[{b}]','a({})','a({b})','a({}, 1)','a == b','a != b','a < b','a <=> b','a + b','a + 1','a - b',
 'a && b','a || true','!a','-a','+a','~a','*a','&a','a->x','a->m()','a[0]','a[b]','a(b)','a()','a(1, 2)','++a','a++','--a','a << b','a, b','a ? 1 : 2','true ? a : b','false ? a : 1','true ? a : throw 1',
 'T(b)','T{b}','T()','T{}','T(1)','T{1}','T{1, 2}','T(1, 2)','T{{}}','T{b, b}','T{1.5}','(T)b','(T)1','static_cast<T>(b)','static_cast<T>(1)','static_cast<U>(a)','static_cast<U&>(a)','static_cast<const T&>(b)','static_cast<U*>(&a)','static_cast<T&&>(b)','static_cast<void>(a)',
 'const_cast<T&>(b)','const_cast<U&>(a)','reinterpret_cast<U&>(a)','reinterpret_cast<long long>(a)','reinterpret_cast<T>(b)','dynamic_cast<U&>(a)','dynamic_cast<void*>(&a)',
 'new T','new T()','new T(b)','new T{b}','new T[3]','new T[2]{}','::new (nullptr) T(b)','delete &a','delete a','delete[] a','a.~T()','sizeof(T)','sizeof(a.x)','alignof(T)','throw a','typeid(int), a.x','noexcept(a.m())',
 'f(a)','f(b)','f(a, b)','g(a)','g(a, 1)','h<T>(a)','h<U>(a)','h(a, b)','h<T>(b)','k(a)','k({})','k({b})','k(T{})','[](T x) { return 0; }(b)','[](const U& x) { return 0; }(a)','[](U& x) { return 0; }(a)','val<T&>().m()','val<const T&>().m()','val<const T&>() = b',
 'val<T*>()->x','val<const T>().x = 1','val<T U::*>()','a.*val<U T::*>()','(a.m)','(&a)->m()','T::operator()','a.operator()(b)','a.operator U()','static_cast<int (T::*)()>(&T::m)','static_cast<int (T::*)(int) const>(&T::m)','static_cast<int (*)()>(&T::m)',
 'val<T(&)[2]>()[0]','val<T(*)(U)>()(b)','val<U(*)(T)>()(b)','val<void(*)(T&)>()(a)','val<void(*)(T&)>()(b)','val<void(*)(U&)>()(static_cast<U&&>(b))','val<void(*)(T, ...)>()(b, a)','val<void(*)(const char*)>()(a)','val<int(*)(int)>()(a)']
TYPES=['int','bool','char','double','long long','unsigned','void*','int*','const int*','const char*','E0','S0','int[3]','int()','int(int)','decltype(nullptr)']
class P:
    def __init__(s,r): s.r=r; s.cls=[]
    def cls_text(s,i):
        r=s.r; c=f'C{i}'; o=[]; bases=[]
        if s.cls and r.random()<.5:
            bases=r.sample(s.cls,min(len(s.cls),r.choice([1,1,1,2])))
        head=f'struct {c}'+(' final' if r.random()<.08 else '')+(' : '+', '.join(r.choice(['','','','virtual ','private ','protected '])+b for b in bases) if bases else '')
        t=lambda: r.choice(['int','int','short','double','const char*','E0','S0','void*']+s.cls[:i]+[x+'&' for x in s.cls]+['const '+x+'&' for x in s.cls])
        q=lambda: r.choice(['','','','','const','const','&','&&','const &','volatile'])
        end=lambda: r.choice([' = delete;']+[';']*9)
        ret=lambda: r.choice(['int','int','int','void',f'{c}&','bool','S0'])
        opts=[
         lambda: f'{ret()} m() {q()}{end()}', lambda: f'{ret()} m({t()}) {q()}{end()}', lambda: f'static {ret()} m({t()}){end()}', lambda: f'static {ret()} m(){end()}', lambda: f'template <class V> {ret()} m(V&&, int = 0) {q()}{end()}',
         lambda: r.choice(['int','const int','mutable int','int&','short','static int',f'static const {c}','int* const','double'])+' x;', lambda: f'static constexpr int s = {r.randrange(5)};', 
         lambda: f'using type = {t()};', lambda: 'template <class V> struct tt { };', lambda: 'template <class V> using tt = typename V::type;', lambda: 'struct B { int x; };',
         lambda: f'template <class V> {ret()} t() {q()}{end()}', lambda: f'template <class V> {ret()} t(V) {q()}{end()}', lambda: f'template <class V> {ret()} t({t()}) {q()}{end()}',
         lambda: f'{r.choice(["explicit ","",""])}{c}({t()}){end()}', lambda: f'{c}(){r.choice([";",";"," = default;"," = delete;"])}', lambda: f'{c}(int, int){end()}', lambda: f'{c}(const {c}&){r.choice([";"," = default;"," = delete;"])}', lambda: f'{c}({c}&&){r.choice([";"," = default;"," = delete;"])}', lambda: f'template <class V> {r.choice(["explicit ",""])}{c}(V){end()}',
         lambda: f'~{c}(){r.choice([";"," = default;"," = delete;"])}', lambda: f'virtual ~{c}();', lambda: f'virtual int v(){r.choice([";"," = 0;"])}',
         lambda: f'{c}& operator=(const {c}&){r.choice(["",""," &"])}{r.choice([";"," = default;"," = delete;"])}', lambda: f'{ret()} operator=({t()}) {q()}{end()}',
         lambda: f'{r.choice(["explicit ","",""])}operator {r.choice(["int","bool","double","const char*","E0","S0","int*","long long"]+s.cls)}() {q()}{end()}',
         lambda: f'{ret()} operator{r.choice(["+","-","==","!=","<","<<","&&","||",",","+=","[]"])}({t()}) {q()}{end()}', lambda: f'{ret()} operator{r.choice(["!","-","+","~","*","&","++","--","()"])}() {q()}{end()}', lambda: f'{ret()} operator()({t()}) {q()}{end()}',
         lambda: f'{c}* operator->() {q()};', lambda: f'friend {ret()} operator{r.choice(["+","==","<","-"])}(const {c}&, {t()}){end()}', lambda: f'friend {ret()} operator{r.choice(["!","-","*","~"])}({r.choice(["","const "])}{c}&){end()}',
         lambda: f'friend {ret()} {r.choice("fg")}({r.choice(["","const "])}{c}{r.choice(["","&","&&"])}){end()}', lambda: f'bool operator==(const {c}&) const = default;', lambda: f'int operator<=>(const {c}&) const{end()}',
         lambda: f'void* operator new(decltype(sizeof 0)){end()}', lambda: f'void operator delete(void*){end()}', lambda: 'private:', lambda: 'protected:', lambda: 'public:']
        if bases: opts+=[lambda: f'using {(b:=r.choice(bases))}::{b};']
        seen=set()
        for f in r.choices(opts,k=r.choice([0,1,2,3,4,6,8])):
            x=f(); key=re.sub(r'.* (x|s|type|tt)( =.*| \{ \})?;$',r'\1',x)
            # (Functions of one name and the same parameters, whatever else they are declared with, are left out.)
            if '(' in x: key=re.sub(r'\)[^()]*$',')',re.sub(r'^(explicit |static |friend |virtual )?(\S+( \S+)* )?(?=(m|t|v|operator\S*|f|g|~?C\d)\()','',x))
            if 'using type' in x or 'struct tt' in x or ' using tt' in x: key='type' if 'using type' in x else 'tt'
            if key in seen and not x.endswith(':'): continue
            seen.add(key); o.append(x)
        s.cls.append(c)
        return f'{head} {{ {" ".join(dict.fromkeys(o))} }};'
    def ask(s,k,e):
        r=s.r; z=r.randrange(6); 
        w=re.sub(r'(?<![\w.])a(?!\w)','val<T>()',re.sub(r'(?<![\w.])b(?!\w)','val<U>()',e))
        if z==0: return f'template <class T, class U> constexpr bool q{k} = requires(T&& a, U&& b) {{ {e}; }};'
        if z==1: return f'template <class T, class U, class = void> constexpr bool q{k} = false; template <class T, class U> constexpr bool q{k}<T, U, void_t<decltype({w})>> = true;'
        if z==2: return f'template <class T, class U> auto t{k}(int) -> decltype({w}, char()); template <class T, class U> long long t{k}(...); template <class T, class U> constexpr bool q{k} = sizeof(t{k}<T, U>(0)) == 1;'
        if z==3: return f'template <class T, class U, class = decltype({w})> char t{k}(int); template <class T, class U> long long t{k}(...); template <class T, class U> constexpr bool q{k} = sizeof(t{k}<T, U>(0)) == 1;'
        if z==4: return f'template <class T, class U> concept q{k} = requires {{ {w}; }};'
        return f'template <class T, class U> constexpr int q{k} = [] {{ if constexpr (requires {{ requires noexcept({w}); }}) return 2; else if constexpr (requires {{ {w}; }}) return 1; else return 0; }}();'
    def program(s):
        r=s.r; o='struct S0 { int v; }; enum E0 { e0 };\n'
        for i in range(r.choice([2,3,4,5])): o+=s.cls_text(i)+'\n'
        for x in ['f','g','k']:
            o+=f'{r.choice(["int","void"])} {x}({r.choice(s.cls+["int","S0","const char*"])}{r.choice(["","","&","&&"])}{r.choice([""," , int = 0"])}); '
        o+=r.choice(['template <class V> int f(V*); ','template <class V, class W> int f(V, W); ',''])
        o+=r.choice(['template <class V> int h(V); ','template <class V> int h(V&); ','template <class V> int h(const V&, V); '])+r.choice(['','template <class V, class W = typename V::type> int h(V, int = 1); '])+'\n'
        es=r.sample(EXPR,14); uses=[]
        for k,e in enumerate(es): o+=s.ask(k,e)+'\n'
        def ty():
            x=r.choice(s.cls+s.cls+s.cls+TYPES)
            if '(int' in x or '()' in x or '[' in x: return x
            return r.choice(['','','','const '])+x+r.choice(['','','','&','&&'])
        for k,e in enumerate(es):
            for _ in range(8):
                t,u=ty(),ty()
                uses.append(f'printf("%s: %d\\n", "{e}  T={t} U={u}", int(q{k}<{t}, {u}>));')
        return o+'int run() {\n'+'\n'.join(uses)+'\nreturn 0; }\n'
for i in range(n):
    print(f'%% {seed}_{i}'); print(PRE+P(random.Random(seed*100003+i)).program())
