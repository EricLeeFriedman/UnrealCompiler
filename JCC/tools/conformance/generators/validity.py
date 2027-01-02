# validity.py SEED N: whether something is valid, asked about a member f of classes where it is there, missing, private, static, data, a type,
# a template (with a pack, a parameter or a default left), overloaded or inherited from one or two bases. Asked by void_t, trailing decltype,
# default template arguments, sizeof of two functions (Unreal's TModels), requires-expressions, variable templates and a detector, of &C::f,
# c.f(), typename C::f and C::template f<X>. Each line says which answer each class got.
import random, re, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> T&& val() noexcept;
template <class...> struct make_void { using type = void; }; template <class... T> using void_t = typename make_void<T...>::type;
template <class P> void take(P); template <class T> T same(T);
struct Tag { int v; };
struct none { };
template <class D, class, template <class...> class Op, class... A> struct detector { static const int value = 0; using type = D; };
template <class D, template <class...> class Op, class... A> struct detector<D, void_t<Op<A...>>, Op, A...> { static const int value = 1; using type = Op<A...>; };
template <class C, class... A> struct Models {
    template <class D, class... B> static char (&resolve(decltype(&D::template Requires<B...>)*))[2];
    template <class D, class... B> static char (&resolve(...))[1];
    static const int value = sizeof(resolve<C, A...>(0)) == 2;
};
'''

RET = ['int', 'int', 'void', 'long', 'Tag', 'int*']


def member(r):
    ret = r.choice(RET)
    body = '{ }' if ret == 'void' else '{ return {}; }'
    q = r.choice(['', '', '', ' const', ' noexcept', ' const noexcept', ' &', ' &&'])
    return r.choice([
        [f'{ret} f(){q} {body}'], [f'{ret} f(int){q} {body}'], [f'static {ret} f() {body}'], [f'static {ret} f(int) {body}'], [f'int f;'], [f'static int f;'], [f'static constexpr int f = 3;'],
        [f'using f = int;'], [f'struct f {{ }};'], [f'template <class> struct f {{ }};'], [f'template <class V> using f = V*;'], [f'enum {{ f }};'], [f'int (*f)(int);'], [f'int f : 3;'],
        [f'template <class V> {ret} f(){q} {body}'], [f'template <class V> {ret} f(V){q} {body}'], [f'template <class V, class W> {ret} f(){q} {body}'], [f'template <class V, class W = int> {ret} f(){q} {body}'],
        [f'template <class V, class... W> {ret} f(){q} {body}'], [f'template <class... V> {ret} f(V...){q} {body}'], [f'template <class V = int> {ret} f(){q} {body}'], [f'template <int N> {ret} f(){q} {body}'],
        [f'template <class V, class W> {ret} f(V){q} {body}'], [f'template <class V> static {ret} f() {body}'], [f'template <class V> static {ret} f(V) {body}'], [f'template <class V> static V f;'],
        [f'template <class V> static constexpr int f = sizeof(V);'], [f'template <class V> decltype(V().x) f() {{ return 0; }}'], [f'template <class V> void f() requires (sizeof(V) > 4) {{ }}'],
        [f'{ret} f() = delete;'], [f'template <class V> {ret} f() = delete;'], [f'auto f() {{ return 1; }}'],
        [f'void f() {{ }}', f'void f(int) {{ }}'], [f'void f() {{ }}', f'static void f(int) {{ }}'], [f'void f() {{ }}', f'template <class V> void f() {{ }}'], [f'void f(int) {{ }}', f'template <class V> void f(V) {{ }}'],
        [f'template <class V> void f() {{ }}', f'template <int N> void f() {{ }}'], [f'void f() & {{ }}', f'void f() && {{ }}'], [f'void f() {{ }}', f'void f() const {{ }}'],
        [f'operator int() const {{ return 0; }}'], [],
    ])


def classes(r, count):
    text, names = [], []
    for i in range(count):
        c = f'C{i}'
        bases = r.sample(names, r.choice([1, 1, 2])) if len(names) >= 2 and r.random() < .35 else []
        virt = 'virtual ' if r.random() < .15 else ''
        head = f'struct {c}' + (' : ' + ', '.join(virt + r.choice(['', '', '', 'private ']) + b for b in bases) if bases else '')
        lines = member(r) if not bases or r.random() < .3 else []
        if len(bases) == 1 and r.random() < .15: lines.append(f'using {bases[0]}::f;')
        if lines and r.random() < .15: lines = ['private:'] + lines + ['public:']
        if r.random() < .1: lines.append('using x = int;')
        elif r.random() < .1: lines.append('int x;')
        text.append(head + ' { ' + ' '.join(lines) + ' };')
        names.append(c)
    text += ['struct Nn { };', 'union U { int f; };', 'using I = int;', 'struct X { int x; void f() { } };']
    return text, names + ['Nn', 'U', 'I', 'X']


# What is asked of class T (and type X), as expressions in a template of "class T, class X".
EXPRS = ['&T::f', 'val<T>().f()', 'val<T&>().f()', 'val<const T&>().f()', 'val<T>().f(1)', 'val<T&>().f(val<X>())', 'T::f', 'T::f()', 'T::f(1)', 'val<T&>().f', 'val<T*>()->f()', '&T::template f<X>',
         'val<T&>().template f<X>()', 'val<T&>().template f<X>(val<X>())', 'T::template f<X>()', 'T::template f<X>(val<X>())', 'T::template f<X>', '&T::template f<X, X>', 'val<T&>().template f<1>()', '&T::template f<1>',
         'take(&T::f)', 'same(&T::f)', 'static_cast<int (T::*)()>(&T::f)', 'static_cast<void (T::*)(int)>(&T::f)', 'static_cast<int (*)()>(&T::f)', 'sizeof(&T::f)', 'sizeof(T::f)', 'noexcept(val<T&>().f())', '+val<T&>().f()',
         '*val<T&>().f()', 'val<T&>().f().v', 'val<T&>().*(&T::f)', '(val<T&>().*(&T::f))()', 'val<T&>().T::f()', 'int{val<T&>().f()}', 'same<int>(val<T&>().f())', 'take<int(*)(int)>(val<T&>().f)', 'val<T&>()[val<T&>().f()]']
TYPES = ['typename T::f', 'typename T::template f<X>', 'typename T::f::type', 'typename T::x', 'decltype(&T::f)', 'decltype(T::f)']


def asker(r, i):
    """The text of question i, and how it is asked of class C and type X: an int."""
    kind = r.choice(['void_t', 'void_t', 'vartmpl', 'trailing', 'default', 'requires', 'models', 'models', 'detect', 'compound', 'concept_', 'fold', 'enable', 'member_of_class'])
    e = r.choice(EXPRS)
    t = r.choice(TYPES)
    probe = f'decltype({e})' if r.random() < .75 else t
    if kind == 'void_t':
        return (f'template <class T, class X, class = void> struct q{i} {{ static const int value = 0; }};\n'
                f'template <class T, class X> struct q{i}<T, X, void_t<{probe}>> {{ static const int value = 1; }};'), f'q{i}<C, A>::value'
    if kind == 'vartmpl':
        return (f'template <class T, class X, class = void> inline constexpr int q{i} = 0;\n'
                f'template <class T, class X> inline constexpr int q{i}<T, X, void_t<{probe}>> = 1;'), f'q{i}<C, A>'
    if kind == 'trailing':
        return (f'template <class T, class X> auto t{i}(int) -> decltype({e}, 1) {{ return 1; }}\n'
                f'template <class T, class X> int t{i}(long) {{ return 0; }}'), f't{i}<C, A>(0)'
    if kind == 'default':
        return (f'template <class T, class X, class = {probe}> char (&d{i}(int))[2];\n'
                f'template <class T, class X> char d{i}(...);'), f'int(sizeof(d{i}<C, A>(0)) - 1)'
    if kind == 'enable':
        return (f'template <class T, class X, int = sizeof(void_t<{probe}>*)> int en{i}(int) {{ return 1; }}\n'
                f'template <class T, class X> int en{i}(...) {{ return 0; }}'), f'en{i}<C, A>(0)'
    if kind in ('requires', 'compound', 'concept_'):
        if kind == 'requires':
            body = e if probe.startswith('decltype') else probe
            return f'template <class T, class X> inline constexpr int q{i} = requires {{ {body}; }};', f'q{i}<C, A>'
        if kind == 'compound':
            want = r.choice(['__is_convertible_to(decltype(({})), int)', '__is_same(decltype(({})), int)'])
            return f'template <class T, class X> concept c{i} = requires {{ {{ {e} }}; requires {want.replace("{}", e)}; }};', f'int(c{i}<C, A>)'
        return (f'template <class T, class X> concept c{i} = requires(T& t, X x) {{ {e.replace("val<T&>()", "t").replace("val<X>()", "x")}; }};\n'
                f'template <class T, class X> int o{i}() {{ return 0; }}\ntemplate <class T, class X> requires c{i}<T, X> int o{i}() {{ return 1; }}'), f'o{i}<C, A>()'
    if kind == 'models':
        shape = r.choice(['one', 'one', 'two', 'pack', 'left', 'deflt'])
        inner = e.replace('val<T&>()', 't').replace('val<X>()', 'x').replace('val<T*>()', '(&t)')
        req = {'one': f'template <class T, class X> auto Requires(T& t, X x) -> decltype({inner});',
               'two': f'template <class T, class X> auto Requires(T& t, X x) -> decltype({inner}, t, x);',
               'pack': f'template <class T, class... Xs, class X = int> auto Requires(T& t, X x) -> decltype({inner});',
               'left': f'template <class T, class X, class Y> auto Requires(T& t, X x) -> decltype({inner});',
               'deflt': f'template <class T, class X, class Y = int> auto Requires(T& t, X x) -> decltype({inner});'}[shape]
        args = 'C, A'
        return f'struct R{i} {{ {req} }};', f'Models<R{i}, {args}>::value'
    if kind == 'detect':
        return f'template <class T, class X> using op{i} = {probe};', f'detector<none, void, op{i}, C, A>::value'
    if kind == 'fold':
        return (f'template <class X, class... Ts> int fo{i}() {{ int r = 0; ((r = r * 3 + (requires {{ typename void_t<{probe.replace("T::", "Ts::").replace("<T", "<Ts").replace("(T::", "(Ts::")}>; }} ? 2 : 1)), ...); return r; }}'
                if False else f'template <class T, class X> inline constexpr int fq{i} = requires {{ {e}; }};\ntemplate <class X, class... Ts> int fo{i}() {{ int r = 0; ((r = r * 3 + fq{i}<Ts, X>), ...); return r; }}'), f'fo{i}<A, C, Nn, C>()'
    # a member template of a class that asks
    inner = re.sub(r'\bT\b', 'U', probe)
    return (f'template <class T> struct m{i} {{ template <class X, class U = T, class = void> struct in {{ static const int value = 0; }}; '
            f'template <class X, class U> struct in<X, U, void_t<{inner}>> {{ static const int value = 1; }}; }};'), f'm{i}<C>::template in<A>::value'


def program(seed):
    r = random.Random(seed)
    text, names = classes(r, r.randint(4, 9))
    body = []
    asks = [asker(r, i) for i in range(r.randint(8, 16))]
    for i, (decl, use) in enumerate(asks):
        text.append(decl)
        values = []
        arg = r.choice(['int', 'int', 'char', 'void*', 'Tag', 'I'])
        for c in names:
            values.append(use.replace('C,', f'{c},').replace('C>', f'{c}>').replace('A>', f'{arg}>').replace('A,', f'{arg},').replace('fo%d<%s, %s, Nn, %s>' % (i, arg, c, c), 'fo%d<%s, %s, Nn, %s>' % (i, arg, c, c)))
        body.append(f'    printf("{i} {"%d " * len(values)}\\n", {", ".join(values)});')
    return PRE + '\n'.join(text) + '\nint run() {\n' + '\n'.join(body) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% y{seed}_{i}\n{program(seed * 100000 + i)}')
