# explicit_object.py SEED COUNT: C++23 functions that take their object as a parameter ("int f(this S&& s)"), beside
# ordinary members of the same name: which one each call picks, in constants and at run time, for objects of the class and of
# classes derived from it, of every value category.
import random, sys
seed, count = int(sys.argv[1]), int(sys.argv[2])
R = random.Random(seed)
HEAD = '''// C++23
extern "C" int printf(const char*, ...);
template<class T>struct K{enum{n=0};};template<class T>struct K<T&>{enum{n=1};};template<class T>struct K<T&&>{enum{n=2};};
template<class T>struct U{using t=T;};template<class T>struct U<T&>{using t=T;};template<class T>struct U<T&&>{using t=T;};
template<class T>constexpr int kind(){using V=typename U<T>::t;return K<T>::n*2+__is_const(V)+(sizeof(V)<<4);}
'''
PLAIN = False
FORMS = ['{C} s','{C} const s','{C}& s','{C} const& s','{C}&& s','{C} const&& s','S s','S& s','S const& s','S&& s','S const&& s','auto s','auto& s','auto const& s','auto&& s','M','Mc','M&','Mc&','M&&','Mc&&']
W = [4,1,3,5,3,1,3,2,2,5,1,1,1,1,4,2,3,1,1,1,1]
def fn(C, name, params, args_sum, ret, tag, cx):
    f = R.choices(FORMS, W)[0]
    # (clang does not ask a conversion function template what built-in operator an object is an operand of)
    while PLAIN and name in ('operator int', 'operator long', 'operator bool') and f[0] in 'Sa': f = R.choices(FORMS, W)[0]
    while name == 'operator Other' and f in ('S& s', 'auto& s'): f = R.choices(FORMS, W)[0]
    member = f[0] == 'M'
    con = 'operator ' not in name and R.random() < .15 and ('S' in f or 'auto' in f)
    cat = {'M':'','Mc':' const','M&':'&','Mc&':' const&','M&&':'&&','Mc&&':' const&&'}.get(f)
    obj = 'this->' if member else 's.'
    mut = f in ('{C} s','{C}& s','{C}&& s','S s','auto s','M&','M&&') and R.random() < .4
    body = ''
    if mut: body += f'{obj}v+={R.randint(1,5)};'
    tmpl = 'template<class S>' if f.startswith('S') else ''
    ty = '' if member else ('+kind<decltype(s)>()' )
    val = f'{obj}v*{R.randint(1,3)}+{tag}{ty}{args_sum}'
    if ret == 'int' : body += f'return {val};'
    else: body += f'return {ret}({val});'
    head = ('' if member else 'this '+f.replace('{C}', C)) 
    ps = ','.join(x for x in [head, params] if x)
    rt = '' if name.startswith('operator ') and name.split()[1] in ('int','long','bool','Other','int*') else ret + ' '
    ex = 'explicit ' if rt == '' and R.random() < .25 else ''
    req = ' requires (sizeof(S)>8)' if con and 'S' in f else ''
    sig = f'{f}|{params}' 
    return f'{tmpl}{cx}{ex}{rt}{name}({ps}){cat or ""}{req}{{{body}}}', sig, (f, params, bool(tmpl))
def compat(prev, new):
    # An object by value beside any other form is ambiguous most of the time.
    by_value = ('{C} s', '{C} const s', 'S s', 'auto s')
    if any(f in by_value or new[0] in by_value for (f, p, t) in prev): return False
    # members with and without ref-qualifiers, or alike, cannot be overloaded
    for (f, p, t) in prev:
        g, q, u = new
        if f == g: 
            return False
        if f[0] == 'M' and g[0] == 'M' and (('&' in f) != ('&' in g)): return False
        a = {'M':'{C}& s','Mc':'{C} const& s','M&':'{C}& s','Mc&':'{C} const& s','M&&':'{C}&& s','Mc&&':'{C} const&& s'}
        if a.get(f, f) == a.get(g, g): return False
        if a.get(f,f).replace('auto','S') == a.get(g,g).replace('auto','S'): return False
        if {f,g} == {'{C} s','{C} const s'}: return False
    return True
def group(C, name, params, args_sum, ret, tag, cx, n):
    out, prev = [], []
    for k in range(n):
        for _ in range(20):
            s, sig, key = fn(C, name, params, args_sum, ret, tag + k * 7, cx)
            if compat(prev, key): out.append(s); prev.append(key); break
    return out
def case(n):
    cx = 'constexpr ' if R.random() < .7 else ''
    nontrivial = R.random() < .5
    o = f'%% x{n}\n{HEAD}'
    o += 'struct Other{int v;constexpr explicit Other(int a):v(a){}};\n'
    ctor = ''
    if nontrivial:
        ctor = 'int c=0;constexpr C0(int a):v(a){}constexpr C0(C0 const&o):v(o.v),c(o.c+1){}constexpr C0(C0&&o):v(o.v),c(o.c+10){o.v=-1;}constexpr ~C0(){}'
    m = []
    calls = []
    def add(name, params, asum, ret, call, n):
        m.extend(group('C0', name, params, asum, ret, R.randint(1, 40), cx, n)); calls.append((call, ret))
    global PLAIN
    kinds = R.sample(['f','g','call','sub','plus','conv','convl','convb','star','arrowless','inc','neg','other','eq'], R.randint(3, 6))
    PLAIN = any(k in kinds for k in ('convb', 'neg', 'arrowless', 'star', 'plus', 'eq', 'sub', 'inc'))
    for k in kinds:
        c = R.choice([1, 1, 2, 2, 3])
        if k == 'f': add('f', 'int a', '+a', 'int', 'X.f(5)', c)
        if k == 'g': add('g', '', '', 'int', 'X.g()', c)
        if k == 'call': add('operator()', 'int a,int b=3', '+a*b', 'int', 'X(4)', c)
        if k == 'sub': add('operator[]', 'int a', '+a', 'int', 'X[6]', c)
        if k == 'plus': add('operator+', 'int a', '+a', 'int', '(X+7)', c)
        if k == 'conv': add('operator int', '', '', 'int', R.choice(['int(X)','static_cast<int>(X)','take(X)']), c)
        if k == 'convl' and 'conv' not in kinds: add('operator long', '', '', 'int', R.choice(['long(X)','takel(X)','int(X)']), c)
        if k == 'convb': add('operator bool', '', '', 'int', R.choice(['bool(X)','(X?3:4)','!X']), c)
        if k == 'star': add('operator*', '', '', 'int', '*X', c)
        if k == 'arrowless': add('operator~', '', '', 'int', '~X', c)
        if k == 'inc': add('operator++', 'int', '', 'int', 'X++', c)
        if k == 'neg': add('operator-', '', '', 'int', '-X', c)
        if k == 'other': add('operator Other', '', '', 'Other', R.choice(['Other(X).v','static_cast<Other>(X).v']), c)
        if k == 'eq': add('operator==', 'int a', '+a', 'int', '(X==2)', c)
    o += f'struct C0{{int v;{ctor}\n' + '\n'.join(m) + '};\n'
    if nontrivial: o += 'struct C1:C0{int w[2]={1,2};using C0::C0;};struct C2:C1{int z=3;using C1::C1;};\n'
    else: o += 'struct C1:C0{int w[2]={1,2};constexpr C1(int a):C0{a}{}};struct C2:C1{int z=3;constexpr C2(int a):C1(a){}};\n'
    init = lambda t: f'{t}{{{R.randint(1, 9)}}}'
    o += 'constexpr int take(int a){return a;}constexpr int takel(long a){return (int)a;}\n'
    objs = [('C0&','a0'),('C0 const&','a0'),('C0&&','static_cast<C0&&>(a0)'),('C0 const&&','static_cast<C0 const&&>(a0)'),('C1&','a1'),('C1 const&','a1'),('C1&&','static_cast<C1&&>(a1)'),('C2&','a2'),('C2 const&','a2'),('C2&&','static_cast<C2&&>(a2)')]
    body = 'int a=0;'
    fns = ''
    for i, (c, r) in enumerate(calls):
        # by a template, in which a call nothing takes, or that is ambiguous, is told
        fns += f'template<class T>constexpr int t{i}(T&&x){{if constexpr(requires{{{c.replace("X","static_cast<T&&>(x)")}; }})return (int)({c.replace("X","static_cast<T&&>(x)")});else return -7;}}\n'
        fns += f'template<class T>constexpr int p{i}(){{if constexpr(requires{{{c.replace("X","T(3)")}; }})return (int)({c.replace("X","T(3)")});else return -8;}}\n'
    o += fns
    run = ''; checks = ''
    for t in ('C0','C1','C2'):
        run += f'{t} a{t[1]}{{{R.randint(1,9)}}};'
    k = 0
    seq = []
    for i in range(len(calls)):
        for (t, e) in R.sample(objs, 5):
            seq.append(f't{i}<{t}>({e})')
        seq.append(f'p{i}<{R.choice(["C0","C1","C2"])}>()')
    R.shuffle(seq)
    fold = ''.join(f'h=h*31+(unsigned)({e});' for e in seq)
    prints = ''.join(f'printf("%d ",{e});' for e in seq) + 'printf("%d %d %d\\n",a0.v,a1.v,a2.v);'
    o += f'{cx}unsigned all(){{unsigned h=1;{run}{fold}return h+a0.v+a1.v*3+a2.v*5;}}\n'
    if cx: o += 'template<unsigned N>struct I{static constexpr unsigned n=N;};\n'
    last = ' printf("%u\\n",I<all()>::n);' if cx else ''
    o += f'int main(){{{run}{prints}printf("%u\\n",all());{last}}}\n'
    return o
print(''.join(case(i) for i in range(count)), end='')
