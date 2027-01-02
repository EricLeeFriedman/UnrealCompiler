# templates_at_end.py SEED COUNT: what the body of a template finds before C++20, where clang-cl reads it at the end of the file
# (-fdelayed-template-parsing): functions, types, variables, enumerators, templates and namespaces declared before it, after it, or
# some of an overload set on each side; in function templates, members in and out of their class, constructors, destructors, operators, member
# templates, specializations, lambdas and local classes, beside the bodies that are read at once (constexpr, a deduced result, no template).
import random, sys

PRE = '''// C++17
extern "C" int printf(const char*, ...);
template <class T> struct Id { using type = T; };
struct Any { Any(...) {} };
'''
PARAMS = ['int', 'long', 'double', 'char', 'const char*', 'Any', '...', 'unsigned', 'short', 'bool', 'long long', 'const int&', 'S0', 'const S0&', 'S0*', 'T']
ARGS = {'1': 'int', '2L': 'long', "'c'": 'char', '2.5': 'double', 'true': 'bool', '3u': 'unsigned', '4ll': 'long long', '"s"': 'const char*', 's': 'S0', '&s': 'S0*', 'cs': 'S0',
        '(short)5': 'short', 'S0()': 'S0'}
TYPES = ['int', 'char', 'long', 'bool', 'short']  # what T is
NUMBERS = ['int', 'char', 'long', 'bool', 'short', 'double', 'unsigned', 'long long']


def rank(arg, param):
    """how well an argument fits a parameter: less is better, None not at all"""
    param = param.replace('const int&', 'int').replace('const S0&', 'S0')
    if param == 'T': return .5
    if arg == param: return 0
    if param == 'Any': return 4
    if param == '...': return 5
    if arg in NUMBERS and param in NUMBERS: return 1 if param == 'int' and arg in ('char', 'short', 'bool') else 2
    return 3 if param == 'bool' and '*' in arg else None


def takes(arg, params):
    """whether one of the functions with these parameters is the best"""
    fits = sorted(x for x in (rank(arg, p) for p in params) if x is not None)
    return bool(fits) and (len(fits) == 1 or fits[0] < fits[1])


class Gen:
    def __init__(self, r):
        self.r, self.early, self.late, self.n = r, [], [], 0
        self.first, self.any = [], []  # the expressions that name what is declared early, and all of them

    def value(self):
        self.n += 1
        return self.n

    def put(self, early, text): (self.early if early else self.late).append(text)

    def name(self, early, text):
        if early: self.first.append(text)
        self.any.append(text)

    def functions(self, f, space):
        r, seen, sides = self.r, set(), ([], [])
        for early, count in zip((True, False), r.choice([(1, 1), (1, 2), (2, 1), (2, 2), (0, 2), (2, 0)])):
            for _ in range(count):
                p = r.choice(PARAMS)
                key = p.replace('const int&', 'int').replace('const S0&', 'S0')
                if key in seen: continue
                seen.add(key)
                sides[not early].append(p)
                text = f'{r.choice(["", "inline ", "static "])}int {f}({p}) {{ return {self.value()}; }}'
                if p == 'T': text = f'template <class T> int {f}({r.choice(["T", "const T&", "T, int = 1"])}) {{ return {self.value()}; }}'
                self.put(early, f'namespace {space} {{ {text} }}' if space else text)
        q = f'{space}::{f}' if space else f
        both = sides[0] + sides[1]
        for arg, type in ARGS.items():
            for name in (q, '::' + q):
                if takes(type, sides[0]): self.first.append(f'{name}({arg})')
                if takes(type, both): self.any.append(f'{name}({arg})')
        if all(takes(type, both) for type in TYPES): self.any += [f'{q}(t)'] * 4

    def entities(self):
        r = self.r
        self.early.append(f'struct S0 {{ int z = {self.value()}; }};')
        for i in range(r.randint(2, 4)): self.functions(f'f{i}', r.choice(['', '', 'N0', 'N1']))
        for i in range(r.randint(3, 6)):
            early, v = r.random() < .3, self.value()
            k = r.randrange(9)
            if k == 0:
                self.put(early, f'{r.choice(["int", "const int", "constexpr int", "static int", "inline int"])} v{i} = {v};')
                self.name(early, f'v{i}')
            elif k == 1:
                self.put(early, f'enum E{i} {{ a{i} = {v}, b{i} }};')
                self.name(early, f'a{i}'); self.name(early, f'(int)E{i}::b{i}'); self.name(early, f'int(E{i}(3))')
            elif k == 2:
                self.put(early, f'struct C{i} {{ int m; C{i}(int a = {v}) : m(a) {{}} static int st(int) {{ return {self.value()}; }} enum {{ k = {self.value()} }}; operator int() const {{ return m + 1; }} using type = short; }};')
                for e in (f'C{i}().m', f'C{i}{{3}}.m', f'C{i}(4)', f'C{i}::st(1)', f'(int)C{i}::k', f'(new C{i}(6))->m', f'(int)sizeof(C{i})', f'(int)sizeof(typename Id<C{i}>::type)', f'static_cast<int>(static_cast<C{i}>(8))', f'(int)sizeof(C{i}::type)', f'((C{i}&)*new C{i}).m'): self.name(early, e)
            elif k == 3:
                self.put(early, f'template <class T, int N = {v}> struct D{i} {{ T t; static int w() {{ return N; }} enum {{ k = N + sizeof(T) }}; }};')
                for e in (f'D{i}<int>::w()', f'D{i}<T>::w()', f'(int)D{i}<char, 3>::k', f'(int)sizeof(D{i}<T>)', f'D{i}<int>{{7}}.t'): self.name(early and 'T' not in e, e)
                if early: self.first.append(f'D{i}<T>::w()')
            elif k == 4:
                self.put(early, f'template <class T> {r.choice(["constexpr int", "inline const int", "int"])} w{i} = {v} + sizeof(T);')
                self.name(early, f'w{i}<int>'); self.name(early, f'w{i}<T>')
            elif k == 5:
                self.put(early, f'template <class T> int g{i}(T) {{ return {v} + sizeof(T); }}')
                self.name(early, f'g{i}<char>(1)'); self.name(early, f'g{i}(2.5)'); self.name(early, f'g{i}(t)'); self.name(early, f'g{i}<T>(t)')
            elif k == 6:
                self.put(early, f'namespace M{i} {{ int u{i} = {v}; struct Q {{ int q = {self.value()}; }}; namespace in {{ inline int h(int) {{ return {self.value()}; }} }} }}')
                for e in (f'M{i}::u{i}', f'M{i}::Q().q', f'M{i}::in::h(1)'): self.name(early, e)
            elif k == 7:
                self.put(early, f'using A{i} = {r.choice(["short", "long long", "char", "S0"])}; template <class T> using B{i} = T;')
                self.name(early, f'(int)sizeof(A{i})'); self.name(early, f'B{i}<int>(5)')
            else:
                self.put(True, f'struct I{i}; int operator+(I{i}&, long); I{i}& i{i}();')
                self.put(False, f'struct I{i} {{ int j = {v}; }}; int operator+(I{i}&, long) {{ return {self.value()}; }} I{i}& i{i}() {{ static I{i} x; return x; }} {r.choice(["", f"int operator+(I{i}&, int) {{ return {self.value()}; }}"])}')
                self.name(False, f'i{i}().j'); self.name(False, f'(i{i}() + 1)'); self.name(True, f'(i{i}() + 2L)')

    def expr(self, late, depth=2):
        r, pool = self.r, self.any if late else self.first
        e = r.choice(pool or ['1'])
        x = r.random()
        if depth and x < .3: return f'({self.expr(late, depth - 1)} {r.choice("+-*")} {self.expr(late, depth - 1)})'
        if depth and x < .36: return f'(t ? {self.expr(late, depth - 1)} : {self.expr(late, depth - 1)})'
        return e

    def body(self, late):
        r, out = self.r, ['S0 s; const S0 cs{}; int r = 0; (void)s; (void)cs;']
        for k in range(r.randint(1, 3)):
            e, x = self.expr(late), r.randrange(13)
            if x == 0: out.append(f'auto l{k} = [&](auto y) {{ return (int)({e}) + (int)y; }}; r += l{k}(1);')
            elif x == 1: out.append(f'auto l{k} = [=] {{ return (int)({e}); }}; r += l{k}();')
            elif x == 2: out.append(f'struct L{k} {{ int m(T t) {{ S0 s; const S0 cs{{}}; (void)s; (void)cs; return (int)({e}); }} }}; r += L{k}().m(t);')
            elif x == 3: out.append(f'if (int c{k} = (int)({e}); c{k} > 3) r += c{k}; else r -= {self.expr(late)};')
            elif x == 4: out.append(f'static int st{k} = (int)({e}); r += st{k}++;')
            elif x == 5: out.append(f'try {{ throw (int)({e}); }} catch (int x{k}) {{ r += x{k}; }}')
            elif x == 6: out.append(f'for (int i = 0; i < 2; ++i) r += (int)({e}) + i;')
            elif x == 7: out.append(f'auto d{k} = {e}; r += (int)d{k}; r += sizeof(decltype({self.expr(late)}));')
            elif x == 8: out.append(f'int a{k}[] = {{(int)({e}), (int)({self.expr(late)})}}; for (int v : a{k}) r = r * 3 + v;')
            elif x == 9: out.append(f'if constexpr (sizeof({e}) == 4) r += 1; else r += (int)({self.expr(late)});')
            else: out.append(f'r += (int)({e});')
        return ' '.join(out) + ' return r;'

    def templates(self):
        r, decls, calls = self.r, [], []
        for i in range(r.randint(3, 6)):
            k, arg = r.randrange(12), r.choice(['1', "'x'", '2L', 'true', '(short)3'])
            b = lambda late=True: '{ ' + self.body(late) + ' }'
            if k == 0: decls.append(f'template <class T> int t{i}(T t) {b()}'); calls.append(f't{i}({arg})')
            elif k == 1: decls.append(f'template <class T> constexpr int t{i}(T t) {{ return (int)({self.expr(False)}); }}'.replace('(s)', '(1)').replace('(&s)', '(1)').replace('(cs)', '(1)')); calls.append(f't{i}({arg})')
            elif k == 2: decls.append(f'template <class T> auto t{i}(T t) {b(False)}'); calls.append(f't{i}({arg})')
            elif k == 3: decls.append(f'template <class T> auto t{i}(T t) -> {r.choice(["int", "decltype(t + 1)", "typename Id<int>::type"])} {b()}'); calls.append(f'(int)t{i}({arg})')
            elif k == 4:
                decls.append(f'''template <class T> struct X{i} {{ T t; int r0; X{i}(T t) : t(t), r0((int)({self.expr(True)})) {{ S0 s; const S0 cs{{}}; (void)s; (void)cs; r0 += (int)({self.expr(True)}); }}
  int m() {b()} int o(); static int s(T t) {b()} template <class U> int mt(U) {b()} template <class U> int mo(U); operator int() {b()} int operator()(int) {b()} struct In {{ T t; int n() {b()} int no(); }}; friend int fr{i}(X{i}& x) {{ T t = x.t; {self.body(True)} }} }};'''.replace(f'r0((int)({""}', f'r0((int)({""}'))
                decls[-1] = decls[-1].replace('X%d(T t) : t(t), r0(' % i, f'X{i}(T t, S0 s = S0(), const S0 cs = S0()) : t(t), r0(', 1).replace('{ S0 s; const S0 cs{}; (void)s; (void)cs; r0 +=', '{ r0 +=', 1)
                decls.append(f'template <class T> int X{i}<T>::o() {b()} template <class T> template <class U> int X{i}<T>::mo(U) {b()} template <class T> int X{i}<T>::In::no() {b()}')
                if r.random() < .4: decls.append(f'template <> int X{i}<char>::o() {{ char t = 1; using T = char; {self.body(False)} }}')
                x = f'X{i}<{r.choice(["int", "char", "long"])}>'
                calls += [f'{x}(1).r0', f'{x}(1).m()', f'{x}(1).o()', f'{x}::s(1)', f'{x}(1).mt(1)', f'{x}(1).mo(2.5)', f'(int){x}(1)', f'{x}(1)(2)', f'typename Id<{x}>::type::In{{1}}.n()'.replace('typename ', ''), f'{x}::In{{1}}.no()']
            elif k == 5:
                decls.append(f'template <class T> struct Y{i} {{ static int p(T t) {b()} }}; template <class T> struct Y{i}<T*> {{ static int p(T* t) {b()} }}; template <> struct Y{i}<char> {{ static int p(char t) {{ using T = char; {self.body(False)} }} }};')
                calls += [f'Y{i}<int>::p(1)', f'Y{i}<int*>::p(nullptr)', f'Y{i}<char>::p(1)']
            elif k == 6:
                decls.append(f'template <class T> int z{i}(T t) {b()} template <> int z{i}(char t) {{ using T = char; {self.body(False)} }} template <class T> int z{i}(T* t) {b()}')
                calls += [f'z{i}(1)', f'z{i}((char)1)', f'z{i}((int*)nullptr)']
            elif k == 7:
                decls.append(f'struct P{i} {{ template <class T> int m(T t) {b()} template <class T> int o(T t); int plain(int t) {{ using T = int; {self.body(False)} }} template <class T> static int st(T t) {b()} }}; template <class T> int P{i}::o(T t) {b()}')
                calls += [f'P{i}().m({arg})', f'P{i}().o({arg})', f'P{i}().plain(1)', f'P{i}::st({arg})']
            elif k == 8:
                decls.append(f'template <class T> struct V{i} {{ T t = 1; virtual int v() {b()} virtual ~V{i}() {{}} }}; template <class T> struct W{i} : V{i}<T> {{ int v() override {{ T t = 2; {self.body(True)} }} }};')
                calls += [f'((V{i}<int>*)new W{i}<int>)->v()', f'V{i}<char>().v()']
            elif k == 9: decls.append(f'template <class... T0> int k{i}(T0... u) {{ using T = int; T t = sizeof...(u); int q = 0; ((q += (int)({self.expr(True)}) + (int)u), ...); return q; }}'.replace('int q = 0;', 'int q = 0; S0 s; const S0 cs{}; (void)s; (void)cs;')); calls.append(f'k{i}({arg}, 2)')
            elif k == 10: decls.append(f'namespace N0 {{ template <class T> int t{i}(T t) {b()} }}'); calls.append(f'N0::t{i}({arg})')
            else: decls.append(f'template <class T, class U = T> inline int t{i}(const T& t, U u = U()) noexcept {b()}'); calls.append(f't{i}({arg})')
        return decls, calls

    def program(self):
        self.entities()
        decls, calls = self.templates()
        cut = self.r.randint(0, len(self.late))
        self.r.shuffle(calls)
        return PRE + '\n'.join(self.early + decls + self.late) + '\nint run() {\n' + ''.join(f'  printf("%d ", {c});\n' for c in calls) + '  return 0;\n}\n'


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d\n%s' % (seed, i, Gen(random.Random(seed * 1000 + i)).program()))


main()
