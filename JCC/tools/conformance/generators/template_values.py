# template_values.py SEED COUNT: templates whose arguments are values: numbers of every type, enumerators, addresses of variables, functions
# and members, objects of classes (aggregates, with bases, unions, arrays, classes made by a constructor, ones declared by a class template's
# name), "auto", references, packs of them, partial specializations and constraints on them. Every instance prints what it was given, and
# whether two arguments name one specialization or two.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
enum E : short { e0 = -3, e1, e2, e3 = 1000 }; enum class C : unsigned char { a, b, c = 200 };
struct M { int x; int y; int f() const { return x + 1; } int g() const { return y + 2; } };
int v0 = 10, v1 = 11, arr[4] = {20, 21, 22, 23}; M obj = {30, 31};
int fn0(int n) { return n + 100; } int fn1(int n) { return n + 200; }
constexpr int c0 = 7; constexpr long long c1 = -9; constexpr unsigned char c2 = 250;
struct Pt { int x, y; };
struct Bx { int n; };
struct Dv : Bx { short s; };
struct Ag { Pt p; int a[3]; char name[4]; };
struct Rf { int* p; int M::* m; int (*f)(int); double d; bool b; C c; };
union Un { int i; float f; };
struct Ct { int sum; int last; constexpr Ct(int a, int b = 5) : sum(a + b), last(b) {} constexpr bool operator==(const Ct&) const = default; };
template<class T> struct Wr { T v; constexpr Wr(T x) : v(x) {} };
template<class T, int N> struct Str { T c[N]; constexpr Str(const T (&s)[N]) : c{} { for (int i = 0; i < N; ++i) c[i] = s[i]; } };
template<class A, class B> struct Two { A a; B b; };
template<class A, class B> Two(A, B) -> Two<A, B>;
inline void show(int v) { printf("%d,", v); }
inline void show(bool v) { printf("b%d,", (int)v); }
inline void show(char v) { printf("c%d,", (int)v); }
inline void show(signed char v) { printf("sc%d,", (int)v); }
inline void show(unsigned char v) { printf("uc%d,", (int)v); }
inline void show(short v) { printf("s%d,", (int)v); }
inline void show(unsigned short v) { printf("us%d,", (int)v); }
inline void show(unsigned v) { printf("u%u,", v); }
inline void show(long v) { printf("l%d,", (int)v); }
inline void show(unsigned long v) { printf("ul%u,", (unsigned)v); }
inline void show(long long v) { printf("ll%lld,", v); }
inline void show(unsigned long long v) { printf("ull%llu,", v); }
inline void show(wchar_t v) { printf("w%d,", (int)v); }
inline void show(float v) { printf("f%g,", (double)v); }
inline void show(double v) { printf("d%g,", v); }
inline void show(E v) { printf("E%d,", (int)v); }
inline void show(C v) { printf("C%d,", (int)v); }
inline void show(decltype(nullptr)) { printf("null,"); }
inline void show(int* p) { printf("p%d,", p ? *p : -1); }
inline void show(const int* p) { printf("cp%d,", p ? *p : -1); }
inline void show(M* p) { printf("M%d,", p ? p->x : -1); }
inline void show(int (*f)(int)) { printf("fn%d,", f ? f(1) : -1); }
inline void show(int M::* m) { printf("m%d,", m ? obj.*m : -1); }
inline void show(int (M::*m)() const) { printf("mf%d,", m ? (obj.*m)() : -1); }
inline void show(const Pt& p) { printf("Pt%d.%d,", p.x, p.y); }
inline void show(const Bx& p) { printf("Bx%d,", p.n); }
inline void show(const Dv& p) { printf("Dv%d.%d,", p.n, p.s); }
inline void show(const Ag& p) { printf("Ag%d.%d.%d%d%d.%d%d,", p.p.x, p.p.y, p.a[0], p.a[1], p.a[2], p.name[0], p.name[1]); }
inline void show(const Rf& r) { printf("Rf("); show(r.p); show(r.m); show(r.f); show(r.d); show(r.b); show(r.c); printf("),"); }
inline void show(const Ct& c) { printf("Ct%d.%d,", c.sum, c.last); }
template<class T> void show(const Wr<T>& w) { printf("Wr(%d:", (int)sizeof(T)); show(w.v); printf("),"); }
template<class T, int N> void show(const Str<T, N>& s) { printf("Str%d.%d(", N, (int)sizeof(T)); for (int i = 0; i < N; ++i) printf("%d.", (int)s.c[i]); printf("),"); }
template<class A, class B> void show(const Two<A, B>& t) { printf("Two("); show(t.a); show(t.b); printf("),"); }
'''


class Gen:
    def __init__(self, seed):
        self.r = random.Random(seed)

    def pick(self, *xs):
        return self.r.choice(xs)

    def integer(self):
        return self.pick('0', '1', '-1', '7', '100', 'c0', 'c0 + 1', '3 - 3')

    # (parameter type, a function that writes an argument for it)
    def kinds(self):
        p, i = self.pick, self.integer
        num = lambda: p('0', '1', '2', '65', '127')
        return [
            ('int', i), ('bool', lambda: p('true', 'false')), ('char', lambda: p("'a'", "'\\0'", '65', "'z'")), ('signed char', num), ('unsigned char', lambda: p('0', '255', 'c2')),
            ('short', lambda: p('-2', '0', '300')), ('unsigned short', num), ('unsigned', lambda: p('0u', '4294967295u', '5')), ('long', num), ('unsigned long', num),
            ('long long', lambda: p('c1', '5000000000ll', '0')), ('unsigned long long', lambda: p('18446744073709551615ull', '1ull << 40', '2')), ('wchar_t', lambda: p("L'x'", '0')),
            ('float', lambda: p('1.5f', '0.0f', '-0.0f', '3.0f')), ('double', lambda: p('2.25', '0.0', '-0.0', '1e30')),
            ('E', lambda: p('e0', 'e1', 'e2', 'e3', 'E(5)', 'E{}')), ('C', lambda: p('C::a', 'C::c', 'C(7)', 'C{}')), ('decltype(nullptr)', lambda: p('nullptr', '{}')),
            ('int*', lambda: p('&v0', '&v1', 'arr', '&arr[0]', 'nullptr', '&arr[2]', '&obj.y', 'arr + 1')), ('const int*', lambda: p('&c0', '&v0', 'arr', 'nullptr')),
            ('M*', lambda: p('&obj', 'nullptr')), ('int (*)(int)', lambda: p('fn0', '&fn1', 'nullptr', '[](int n) { return n + 300; }')),
            ('int M::*', lambda: p('&M::x', '&M::y', 'nullptr')), ('int (M::*)() const', lambda: p('&M::f', '&M::g', 'nullptr')),
            ('Pt', lambda: p('Pt{1, 2}', 'Pt{}', 'Pt{2}', '{1, 2}', '{}', 'Pt{.y = 3}', f'Pt{{{i()}, {i()}}}')), ('Bx', lambda: p('Bx{4}', '{}', '{5}')),
            ('Dv', lambda: p('Dv{{1}, 2}', '{{3}, 4}', 'Dv{}', '{}', 'Dv{1, 2}')),
            ('Ag', lambda: p('Ag{{1, 2}, {3, 4, 5}, "ab"}', 'Ag{}', '{{1}, {2}}', '{1, 2, 3, 4, 5}', 'Ag{.a = {0, 1}}', 'Ag{.name = {\'q\'}}')),
            ('Rf', lambda: p('Rf{&v0, &M::x, fn0, 1.5, true, C::b}', 'Rf{}', 'Rf{nullptr, nullptr, nullptr, -0.0}', 'Rf{&arr[1], &M::y}', '{&v1}')),
            ('Ct', lambda: p('Ct{1}', 'Ct(1, 2)', '3', 'Ct{2, 5}', '{4, 4}')),
            ('Wr<int>', lambda: p('1', 'Wr<int>{2}', '{3}')), ('Two<int, char>', lambda: p('{1, 2}', "Two{3, 'a'}", '{}')),
        ]

    # Kinds of parameter whose type is found from the argument.
    def deduced(self):
        p, i = self.pick, self.integer
        scalar = lambda: p('1', "'a'", 'true', '2u', '3ll', '4ull', '-5', 'e1', 'C::c', '&v0', 'fn1', '&M::y', 'nullptr', 'c1', 'c2', 'sizeof(int)', "L'q'", "u'r'", "u8's'")
        return [
            ('auto', lambda: p(scalar(), scalar(), '1.5', 'Pt{1, 2}', 'Dv{{1}, 2}', 'Wr{1}', "Wr{'a'}", 'Str{"ab"}', "Two{1, 'x'}", '&M::f', 'arr', '1.5f', 'Ct{3}')),
            ('decltype(auto)', lambda: p('1', '(c0)', 'c0', "'x'", '&v0', '(v0)')),
            ('Wr', lambda: p(scalar(), scalar(), '1.5', 'Wr{2}', 'Wr<long long>{3}', "Wr<char>{'b'}", '2.5f')),
            ('Str', lambda: p('"a"', '""', '"hello"', 'L"wide"', 'u"x"', 'U"y"', 'u8"z"', 'Str{"ab"}')),
            ('Two', lambda: p("Two{1, 'a'}", 'Two{2ll, true}', 'Two{1.5, e2}')),
        ]


def program(seed):
    g = Gen(seed)
    r = g.r
    decls, body = [], []
    n = 0
    kinds, deduced = g.kinds(), g.deduced()
    for t in range(r.randint(5, 9)):
        type_, write = r.choice(kinds + deduced * 3)
        # "int (*)(int)" as a parameter is written through a name.
        if '*)' in type_:
            decls.append(f'using T{t} = {type_};')
            type_ = f'T{t}'
        shape = r.choice(['function', 'class', 'class', 'pack', 'default', 'variable', 'partial', 'member', 'through'])
        args = [write() for _ in range(r.randint(2, 5))]
        if r.random() < .6: args.append(r.choice(args))
        is_deduced = type_ in ('auto', 'decltype(auto)', 'Wr', 'Str', 'Two')
        if shape == 'function':
            decls.append(f'template<{type_} V> void* f{t}() {{ static char tag; show(V); return &tag; }}')
            uses = [f'f{t}<{a}>()' for a in args]
        elif shape in ('class', 'through', 'member'):
            decls.append(f'template<{type_} V> struct S{t} {{ static void* go() {{ static char tag; show(V); return &tag; }} static inline int id; }};')
            if shape == 'class': uses = [r.choice([f'S{t}<{a}>::go()', f'(show(0), (void*)&S{t}<{a}>::id)']) for a in args]
            elif shape == 'through':
                decls.append(f'template<{type_} V> void* t{t}() {{ return S{t}<V>::go(); }}')
                uses = [f't{t}<{a}>()' for a in args]
            else:
                decls.append(f'struct H{t} {{ template<{type_} V> void* at() {{ return S{t}<V>::go(); }} }};')
                uses = [f'H{t}().at<{a}>()' for a in args]
        elif shape == 'pack':
            decls.append(f'template<{type_}... Vs> void* p{t}() {{ static char tag; printf("%d:", (int)sizeof...(Vs)); (show(Vs), ...); return &tag; }}')
            uses = [f'p{t}<{", ".join(r.choice(args) for _ in range(r.randint(0, 3)))}>()' for _ in range(len(args))]
        elif shape == 'default':
            decls.append(f'template<{type_} V = {args[0]}> struct D{t} {{ static void* go() {{ static char tag; show(V); return &tag; }} }};')
            uses = [f'D{t}<>::go()'] + [f'D{t}<{a}>::go()' for a in args]
        elif shape == 'variable':
            decls.append(f'template<{type_} V> inline char w{t} = 1;')
            uses = [f'(show(0), (void*)&w{t}<{a}>)' for a in args]
        else:  # a partial and an explicit specialization
            special = args[0]
            if is_deduced:
                decls.append(f'template<{type_} V, int N> struct P{t} {{ static void* go() {{ static char tag; printf("any:"); show(V); return &tag; }} }};')
                decls.append(f'template<{type_} V> struct P{t}<V, 1> {{ static void* go() {{ static char tag; printf("one:"); show(V); return &tag; }} }};')
                uses = [f'P{t}<{a}, {r.randint(0, 2)}>::go()' for a in args]
            else:
                decls.append(f'template<{type_} V, int N = 0> struct P{t} {{ static void* go() {{ static char tag; printf("any:"); show(V); return &tag; }} }};')
                decls.append(f'template<int N> struct P{t}<{type_}({special}), N> {{ static void* go() {{ static char tag; printf("sp%d:", N); return &tag; }} }};'
                             if type_ in ('int', 'bool', 'char', 'E', 'C', 'unsigned', 'short', 'long') else
                             f'template<{type_} V> struct P{t}<V, 1> {{ static void* go() {{ static char tag; printf("one:"); show(V); return &tag; }} }};')
                uses = [f'P{t}<{a}, {r.randint(0, 2)}>::go()' for a in args]
        names = []
        for u in uses:
            n += 1
            body.append(f'    void* a{n} = {u}; printf(";");')
            names.append(f'a{n}')
        same = ', '.join(f'(int)({x} == {y})' for x, y in zip(names, names[1:])) or '0'
        body.append(f'    printf(" same {"%d" * max(len(names) - 1, 1)}\\n", {same});')
    return PRE + '\n'.join(decls) + '\nint run() {\n' + '\n'.join(body) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% v{seed}_{i}\n{program(seed * 100000 + i)}')
