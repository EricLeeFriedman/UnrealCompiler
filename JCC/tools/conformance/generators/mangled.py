# mangled.py SEED COUNT: the names functions have in an object file: functions, members, operators, conversion functions and templates
# over random types (cv, references, arrays, pointers to functions and members, classes nested in templates, unnamed and local ones,
# vectors) and template arguments (numbers, enumerators, addresses, member pointers, class values, floating ones, templates, packs).
# Each function writes its own name, __FUNCDNAME__.
import random
import sys

R = random.Random(int(sys.argv[1]))
COUNT = int(sys.argv[2])

PRE = '''extern "C" int printf(const char*, ...);
typedef __typeof__(nullptr) null_type;
template <class T> struct bare { using type = T; }; template <class T> struct bare<T&> { using type = T; }; template <class T> struct bare<T&&> { using type = T; };
template <class T> struct plain { using type = T; }; template <class T> struct plain<const T> { using type = T; };
template <class T> struct plain<volatile T> { using type = T; }; template <class T> struct plain<const volatile T> { using type = T; };
alignas(64) unsigned char zeros[4096];
template <class T> T make() { return static_cast<T>(*(typename bare<T>::type*)(void*)zeros); }
template <> void make<void>() {}
#define SAY printf("%s\\n", __FUNCDNAME__)
struct S { int a; long long b; struct In { short s; enum E3 { e30, e31 = 7 }; }; template <class T> struct Mt { int t; }; int f(int) { return 0; } int g(char) const { return 0; } static int sf(int) { return 0; } };
union U { int i; float f; };
class K { public: int k; int m() volatile { return 0; } };
enum E1 { e10, e11 = -3, e12 = 70000 }; enum class E2 : unsigned char { a, b = 200 }; enum E4 : long long { e40 = -5000000000ll };
typedef struct { int q; } Named; struct { int r; } unnamed_var; typedef enum { ne0, ne1 = 4 } NamedE;
namespace n1 { struct S { char c; }; namespace n2 { struct T { S s; int S::*p; }; enum class E { x, y = 9 }; template <class T> struct Q { int t; }; } inline namespace v1 { struct L { long l; }; template <class A, class B = int> struct P { int a; }; } int var; int func(int) { return 0; } }
namespace { struct An { int a; }; template <class T> struct AnT { int t; }; }
template <class T> struct C1 { int t; struct In { int i; }; template <class V> struct Mt { int t; }; enum E { c0, c1 = 3 }; };
template <class T, class V> struct C2 { int t; }; template <class... T> struct Cp { int n; }; template <int N> struct Ni { int n; }; template <auto V> struct Na { int n; }; template <auto... V> struct Np { int n; };
template <template <class...> class T> struct Tt { int n; }; template <class T, T V> struct Tv { int n; }; template <class T, int... N> struct Tn { int n; }; template <unsigned long long V> struct Nu { int n; };
template <const int* P> struct Pi { int n; }; template <int& P> struct Ri { int n; }; template <int (*F)(int)> struct Pf { int n; }; template <int S::*M> struct Pm { int n; }; template <class... T> struct Np2 { template <T... V> struct In { int n; }; };
struct Lit { int a; char b; }; struct Lit2 { Lit l; const int* p; double d; int arr[3]; }; struct Str { char s[6]; constexpr Str(const char (&t)[6]) : s{} { for (int i = 0; i < 6; ++i) s[i] = t[i]; } }; struct LitB : Lit { E2 e; bool t; }; union LitU { int i; float f; }; struct LitM { int S::*m; int (S::*f)(int); int (*g)(int); };
template <Lit V> struct Nl { int n; }; template <Str V> struct Ns { int n; }; template <Lit2 V> struct Nl2 { int n; }; template <const Lit& V> struct Rl { int n; };
struct V1 { virtual int v(int) { return 0; } int d; }; struct V2 { virtual int w() { return 0; } int e; }; struct M2 : V1, V2 { int m; int mf(int) { return 0; } }; struct Vb : virtual V1 { int vb; int vf(int) { return 0; } };
int gi, ga[5]; extern const int gc = 4; static int gs; Lit gl; int gf(int) { return 0; } static int gsf(int) { return 0; } int gfn(int) noexcept { return 0; } constexpr Lit cl{1, 'x'}; S gS;
template <class T> void named() { SAY; }
inline auto local_class() { struct Lo { int l; }; return Lo(); }
'''

BASIC = ['bool', 'char', 'signed char', 'unsigned char', 'short', 'unsigned short', 'int', 'unsigned', 'long', 'unsigned long', 'long long', 'unsigned long long', 'float', 'double', 'long double', 'wchar_t', 'char8_t', 'char16_t', 'char32_t', '__int128', 'unsigned __int128', 'null_type']
CLASSES = ['S', 'U', 'K', 'E1', 'E2', 'E4', 'Named', 'NamedE', 'S::In', 'S::In::E3', 'n1::S', 'n1::n2::T', 'n1::n2::E', 'n1::L', 'An', 'M2', 'Vb', 'Lit', 'Lit2', 'decltype(local_class())']
VALUES = ['0', '1', '9', '10', '-1', '-255', '2147483647', '(-2147483647 - 1)', 'true', 'false', "'a'", "L'b'", "u8'c'", '5u', '77ull', '18446744073709551615ull', '-9000000000ll', '(short)-4', '(unsigned char)255', 'e10', 'e11', 'e12', 'E2::b', 'e40', 'ne1', 'S::In::e31', 'n1::n2::E::y', '&gi', '&ga[2]', '&ga[0]', 'ga', '&gc', '&gs', '&gl.a', '&gl', '&gf', 'gf', '&gsf', '&gfn', '&n1::var', '&n1::func', '&S::a', '&S::b', '&S::f', '&S::g', '&S::sf', '&K::m', '&V1::d', '&V1::v', '&V2::w', '&M2::m', '&M2::mf', '&Vb::vb', '&Vb::vf', 'nullptr', '(int*)nullptr', '(int S::*)nullptr', '(int (S::*)(int))nullptr', '(int (*)(int))nullptr', '1.5', '-0.0', '2.5f', 'Lit{1, 2}', 'Lit{}', 'cl', "Lit{-3, 'z'}", 'LitB{{4, 5}, E2::b, true}', 'LitU{3}', 'LitU{.f = 1.5f}', 'LitM{&S::a, &S::f, &gf}', 'LitM{}', 'Lit2{{1, 2}, &gi, 2.5, {1, 2}}', 'Lit2{}', 'C1<int>::c1', '&gS.b', 'Str("hello")', '&zeros']
SEEN = []


def value():
    return R.choice(VALUES)


def temp(d):
    k = R.randrange(24)
    if k == 0: return f'C1<{ty(d - 1, True)}>'
    if k == 1: return f'C2<{ty(d - 1, True)}, {ty(d - 1, True)}>'
    if k == 2: return 'Cp<' + ', '.join(ty(d - 1, True) for _ in range(R.randrange(0, 4))) + '>'
    if k == 3: return f'Ni<{R.choice([0, 1, 10, -1, -77, 1000000])}>'
    if k in (4, 5, 6): return f'Na<{value()}>'
    if k == 7: return 'Np<' + ', '.join(value() for _ in range(R.randrange(0, 4))) + '>'
    if k == 8: return f'Tt<{R.choice(["C1", "C2", "Cp", "n1::n2::Q", "n1::P", "S::Mt", "C1<int>::Mt"])}>'
    if k == 9: return R.choice(['Tv<int, 5>', 'Tv<E1, e11>', 'Tv<E2, E2::b>', 'Tv<int S::*, &S::a>', 'Tv<int (S::*)(int), &S::f>', 'Tv<const int*, &gi>', 'Tv<int&, gi>', 'Tv<const Lit&, gl>', 'Tv<int (&)(int), gf>', 'Tv<Lit, Lit{3, 4}>', 'Tv<bool, true>', 'Tv<int (*)(int), gf>', 'Tv<null_type, nullptr>', 'Tv<int (&)[5], ga>', 'Tv<int (*)[5], &ga>', 'Tv<double, 0.5>', 'Tv<const int, 6>', 'Tv<int&, ga[3]>', 'Tv<int&, gl.a>'])
    if k == 10: return f'Tn<{ty(d - 1, True)}{"".join(", " + str(R.randrange(-3, 12)) for _ in range(R.randrange(4)))}>'
    if k == 11: return f'C1<{ty(d - 1, True)}>::In'
    if k == 12: return f'C1<{ty(d - 1, True)}>::Mt<{ty(d - 1, True)}>'
    if k == 13: return f'n1::n2::Q<{ty(d - 1, True)}>'
    if k == 14: return f'n1::P<{ty(d - 1, True)}{", " + ty(d - 1, True) if R.random() < .5 else ""}>'
    if k == 15: return f'AnT<{ty(d - 1, True)}>'
    if k == 16: return R.choice(['Pi<&gi>', 'Pi<nullptr>', 'Pi<&gc>', 'Pi<ga>', 'Pi<&ga[1]>', 'Ri<gi>', 'Ri<ga[1]>', 'Ri<gS.a>', 'Pf<gf>', 'Pf<nullptr>', 'Pf<gfn>', 'Pf<n1::func>', 'Pm<&S::a>', 'Pm<nullptr>', 'Rl<gl>', 'Rl<cl>'])
    if k == 17: return R.choice(['Nl<{1, 2}>', 'Nl<Lit{}>', 'Nl<cl>', 'Ns<"hello">', 'Ns<"a\\0b\\n?">', 'Nl2<{}>', 'Nl2<{{3, 4}, &ga[1], -1.0, {0, 0, 7}}>'])
    if k == 18: return f'C1<{ty(d - 1, True)}>::E'
    if k == 19: return f'S::Mt<{R.choice(BASIC[:-1])}>'
    if k == 20: return R.choice(['Np2<int, char>::In<5, 6>', 'Np2<>::In<>', 'Np2<E1, bool, const int*>::In<e12, true, &gi>'])
    if k == 21: return f'Nu<{R.choice([0, 10, 4294967296, 18446744073709551615])}ull>'
    return f'C1<{ty(d - 1, True)}>'


def cv():
    return R.choice(['', '', '', 'const ', 'volatile ', 'const volatile '])


def params(d, most=3):
    p = [ty(d - 1) for _ in range(R.randrange(0, most + 1))]
    if p and R.random() < .1: p.append('...')
    return ', '.join(p)


# A type; one of an argument of a template may be a function or an array too.
def ty(d, argument=False):
    if SEEN and R.random() < .2:
        t = R.choice(SEEN)
        if argument or not t[1]: return t[0]
    t, only = made(d, argument)
    if len(t) < 120: SEEN.append((t, only))
    return t


ALIASES = []
REFERENCES = set()


def alias(text, reference=False):
    name = f'A{len(ALIASES)}'
    ALIASES.append(text.replace('@', name))
    if reference: REFERENCES.add(name)
    return name


def made(d, argument):
    k = R.randrange(32)
    if d <= 0 or k < 5: return R.choice(BASIC), False
    if k < 9: return R.choice(CLASSES), False
    if k < 15: return temp(d), False
    if k < 18: return f'__typeof__({cv()}{point(d - 1)}*{R.choice(["", "", "", " const", " volatile", " __restrict"])})', False
    if k < 21:
        t = f'__typeof__({cv()}{point(d - 1)}{R.choice(["&", "&", "&&"])})'
        REFERENCES.add(t)
        return t, False
    if k < 24:
        c = R.choice(['', '', '', '__vectorcall ', '__stdcall '])
        p = params(d)
        return alias(f'using @ = {result(d - 1)} ({"" if "..." in p else c}*{R.choice(["", "", "const"])})({p}){R.choice(["", "", " noexcept"])};'), False
    if k < 25: return alias(f'using @ = {point(d - 1)} (*)[{R.randrange(1, 12)}];'), False
    if k < 26: return alias(f'using @ = {point(d - 1)} (&)[{R.randrange(1, 12)}]{R.choice(["", "", "[3]"])};', True), False
    if k < 27: return alias(f'using @ = {cv()}{point(d - 1)} {R.choice(["S", "n1::S", "C1<int>", "M2", "Vb", "K"])}::*;'), False
    if k < 28: return alias(f'using @ = {result(d - 1)} ({R.choice(["S", "n1::S", "C1<int>", "M2", "Vb", "K"])}::*)({params(d)}){R.choice(["", "", " const", " &", " const &&", " volatile", " noexcept", " const noexcept"])};'), False
    if argument:
        t = R.choice([f'{result(d - 1)}({params(d)}){R.choice(["", "", " noexcept", " const", " &"])}', f'{cv()}{point(d - 1)}[{R.randrange(1, 12)}]', f'{point(d - 1)}[]', f'{R.choice(["const", "volatile", "const volatile"])} {point(d - 1)}', 'void', 'const void'])
        return alias(f'using @ = {t};'), True
    return f'__typeof__({cv()}void*)', False


# What may be pointed to: no reference.
def point(d):
    for _ in range(20):
        t = ty(d)
        if t not in REFERENCES: return t
    return 'int'


def result(d):
    return 'void' if R.random() < .2 else ty(d)


UNARY = ['+', '-', '*', '&', '~', '!', '++', '--']
BINARY = ['+', '-', '*', '/', '%', '^', '&', '|', '<', '>', '+=', '-=', '*=', '/=', '%=', '^=', '&=', '|=', '<<', '>>', '>>=', '<<=', '==', '!=', '<=', '>=', '<=>', '&&', '||', ',', '->*']
MEMBER = ['=', '()', '[]']


def program(n):
    ALIASES.clear()
    SEEN.clear()
    REFERENCES.clear()
    decls = []
    calls = []

    def call(name, args, front=''):
        return f'{front}{name}({", ".join("make<" + a + ">()" for a in args)});'

    def types(m=4):
        return [ty(3) for _ in range(R.randrange(0, m + 1))]
    for i in range(12):
        k = R.randrange(12)
        ts = types()
        dots = ', ...' if ts and R.random() < .06 else ''
        r = result(2)
        body = f'{{ SAY; return make<{r}>(); }}'
        p = ', '.join(ts) + dots
        if k < 4:
            space = R.choice(['', '', 'q1', 'q1::q2', 'q3', 'namespace'])
            how = R.choice(['', '', '', 'static ', 'inline ', 'extern "C++" '])
            text = f'{how}{r} {"" if "..." in dots else R.choice(["", "", "", "__vectorcall "])}f{i}({p}){R.choice(["", "", " noexcept"])} {body}'
            decls.append(f'inline namespace q4 {{ {text} }}' if space == 'namespace' else f'namespace {space} {{ {text} }}' if space else text)
            calls.append(call((space + '::' if space and space != 'namespace' else '') + f'f{i}', ts))
        elif k < 7:
            q = R.choice(['', '', ' const', ' volatile', ' &', ' const &', ' &&', ' const volatile'])
            head = R.choice(['', '', 'template <class T> ', 'template <auto V> '])
            virt = 'virtual ' if not head and R.random() < .3 and '&' not in q else ''
            access = R.choice(['', 'static ', virt])
            if access == 'static ': q = ''
            inst = ''
            if head: inst = f'<{ty(2, True)}>' if 'class' in head else f'<{value()}>'
            decls.append(f'{head}struct X{i} {{ {access}{r} m({p}){q} {body} }};')
            obj = f'X{i}{inst}'
            calls.append(call('m', ts, f'make<{obj}&&>().' if '&&' in q else f'make<{obj}&>().') if access != virt or not virt else call(f'{obj}::m', ts, f'make<{obj}&>().'))
        elif k < 9:
            args = [ty(2, True) for _ in range(R.randrange(1, 4))]
            form = R.randrange(4)
            if form == 0:
                decls.append(f'template <class... T> {r} t{i}({p}) {body}')
                calls.append(call(f't{i}<{", ".join(args)}>', ts))
            elif form == 1:
                decls.append(f'template <auto... V> {r} t{i}({p}) {body}')
                calls.append(call(f't{i}<{", ".join(value() for _ in args)}>', ts))
            elif form == 2:
                decls.append(f'template <class T, int N = 3, bool B = true> {r} t{i}(T*, Ni<N>{", " + p if p else ""}) {body}')
                one = point(2)
                calls.append(call(f't{i}<{one}>', [f'__typeof__({one}*)', 'Ni<3>'] + ts))
            else:
                decls.append(f'template <template <class...> class T, class... V> {r} t{i}(T<V...>*{", " + p if p else ""}) {body}')
                calls.append(call(f't{i}', [f'__typeof__(Cp<{", ".join(args)}>*)'] + ts))
        elif k < 10:
            op = R.choice(UNARY + BINARY + MEMBER)
            if op in UNARY and R.random() < .5:
                decls.append(f'struct O{i} {{ {r} operator{op}() {body} }};')
                calls.append(f'make<O{i}&>().operator{op}();')
            elif op in ('~', '!', '++', '--'):
                decls.append(f'struct O{i} {{ {r} operator{op}() const {body} }};')
                calls.append(f'make<const O{i}&>().operator{op}();')
            elif op in MEMBER or R.random() < .5:
                t = ty(2)
                decls.append(f'struct O{i} {{ {r} operator{op}({t}) {body} }};')
                calls.append(f'make<O{i}&>().operator{op}(make<{t}>());')
            else:
                t = ty(2)
                decls.append(f'struct O{i} {{ int o; }}; {r} operator{op}(O{i}, {t}) {body}')
                calls.append(f'operator{op}(make<O{i}>(), make<{t}>());')
        elif k < 11:
            t = ty(3)
            decls.append(f'struct W{i} {{ operator {t}(){R.choice(["", " const"])} {{ SAY; return make<{t}>(); }} W{i}() = default; W{i}({", ".join(ts)}{", " if ts else ""}W{i}*) {{ SAY; }} ~W{i}() {{ SAY; }} }};')
            calls.append(f'make<W{i}&>().operator {t}();')
            calls.append(f'{{ W{i} v({"".join("make<" + a + ">(), " for a in ts)}(W{i}*)0); }}')
        else:
            v = point(2)
            decls.append(f'struct H{i} {{ friend {r} h{i}(H{i}{", " + p if p else ""}) {body} }}; inline {r} l{i}({p}) {{ struct Lo {{ {v}* p; }}; named<Lo>(); return make<{r}>(); }}')
            calls.append(call(f'h{i}', [f'H{i}'] + ts))
            calls.append(call(f'l{i}', ts))
        # (The names for types that this one needed go before it.)
        decls[-1:] = ALIASES[program.named:] + decls[-1:]
        program.named = len(ALIASES)
    return PRE + '\n'.join(decls) + '\nint run() {\n    ' + '\n    '.join(calls) + '\n    return 0;\n}\n'


for n in range(COUNT):
    program.named = 0
    print(f'%% {n}')
    print(program(n), end='')
