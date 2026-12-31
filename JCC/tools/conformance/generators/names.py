# names.py SEED COUNT: two files of one program that must agree on symbol names: each declaration of a header is defined in
# one file and used by the other, with random parameter types and template arguments. A name that differs does not link; an
# instantiation whose name differs has its own static and counts wrong.
import random, sys

PRE = '''typedef unsigned long long u64;
typedef __SIZE_TYPE__ size_t;
typedef float V4 __attribute__((__vector_size__(16)));
extern "C" int printf(const char*, ...);
'''

# Left out: a null pointer to a member for an "auto" parameter (we write its type into the name, "$MPEQG@@H0?0", as for
# other values; clang writes "$0?0") and the address of a member of a virtual base (not generated yet).

# What the arguments are made of.
DECLS = '''namespace n1 { struct S { int a; struct In { int b; }; enum E { e0, e1 = -5, e2 = 1000 }; }; union U { int i; float f; };
  enum class C : short { x, y = -300 }; template<class A, class B = int> struct T { A a; struct In {}; }; template<int N> struct I {}; inline namespace n2 { struct Q {}; } }
struct G { int m; long long l; void f() {} int g(int) const { return 1; } static int s(int x) { return x; } };
struct H : G {};
struct VB { int v; }; struct VD : virtual VB { int w; virtual void z() {} };
struct Un;
struct Two : G, n1::S {};
inline int gi = 3; inline int ga[4] = {1, 2, 3, 4}; inline const int gc = 9; inline G gg{}; inline int gf(int x) { return x + 1; }
template<class... X> struct Pack {};
template<template<class...> class TT> struct TakesT {};
template<template<int> class TT> struct TakesI {};
'''

BASE = ['int', 'char', 'signed char', 'unsigned char', 'short', 'unsigned short', 'unsigned', 'long', 'unsigned long', 'long long',
        'unsigned long long', 'bool', 'wchar_t', 'char8_t', 'char16_t', 'char32_t', 'float', 'double', 'long double', 'decltype(nullptr)',
        '__int128', 'V4', 'G', 'H', 'n1::S', 'n1::S::In', 'n1::S::E', 'n1::U', 'n1::C', 'n1::Q', 'n1::T<int>', 'n1::T<G, n1::S>::In', 'n1::I<-1>', 'Un*', 'VD']


def gtype(r, depth, obj=True):
    """A type that can stand as a pointee or a template argument."""
    if depth >= 3 or r.random() < .35:
        return r.choice(BASE)
    k = r.randrange(16)
    sub = lambda: gtype(r, depth + 1)
    if k == 0: return f'__typeof__({sub()})*'
    if k == 1: return f'const __typeof__({sub()})*'
    if k == 2: return f'volatile __typeof__({sub()})*'
    if k == 3: return f'__typeof__({sub()})* const*'
    if k == 4: return f'__typeof__({sub()})(*)[{r.choice([1, 3, 10, 11, 1000])}]'
    if k == 5:
        cc = r.choice(['', '', '__vectorcall ', '__stdcall '])
        args = ', '.join(sub() for _ in range(r.randint(0, 3)))
        ne = r.choice(['', '', ' noexcept'])
        var = ', ...' if r.random() < .1 and args and not cc else ''
        return f'{r.choice(["void", "int", sub()])} ({cc}*)({args}{var}){ne}'
    if k == 6:
        cv = r.choice(['', ' const', ' volatile', ' const volatile', ' &', ' &&', ' const&', ' noexcept', ' const noexcept'])
        return f'{r.choice(["void", "int"])} ({r.choice(["G", "H", "Two", "VD", "Un"])}::*)({sub() if r.random() < .5 else ""}){cv}'
    if k == 7: return f'{r.choice(["int", "const char", "G*"])} {r.choice(["G", "H", "Two", "VD", "Un"])}::*'
    if k == 8: return f'n1::T<{sub()}, {sub()}>'
    if k == 9: return f'Pack<{", ".join(sub() for _ in range(r.randint(0, 3)))}>'
    if k == 10: return f'TakesT<{r.choice(["Pack", "n1::T"])}>' if r.random() < .5 else 'TakesI<n1::I>'
    if k == 11: return f'const __typeof__({sub()})'  if False else f'n1::T<const __typeof__({sub()})>'
    if k == 12: return f'n1::T<__typeof__({sub()})&>'
    if k == 13: return f'n1::T<__typeof__({sub()})&&>'
    if k == 14: return f'n1::T<__typeof__({sub()})[]>'
    return f'Pack<{sub()}, {sub()}, {sub()}>'


VALUES = ['0', '1', '-1', '10', '11', '-128', '255u', '1ll << 40', '-(1ll << 62)', '~0ull', 'true', 'false', "'a'", "'\\\\0'", "L'x'", "u8'y'",
          'n1::S::e1', 'n1::C::y', 'n1::C::x', '&gi', '&ga[2]', '&ga', '&gg.m', '&gg', '&gf', '&G::m', '&G::l', '&G::f', '&G::g', '&G::s',
          'nullptr', '(int*)nullptr', '1.5f', '-2.5', '0.0', 'W{3, 4}', 'W{-1, 0}', 'X{&gi, {1, 2}}', 'n1::I<2>{}', '(short)-7', '&H::m', '(int H::*)&G::m', '&Two::a']


def prog(seed):
    r = random.Random(seed)
    common = [DECLS, 'struct W { int p; int q; }; struct X { const int* p; int a[2]; };']
    a, b, main = [], [], []

    def sometype():
        return gtype(r, 0)

    for k in range(r.randint(8, 14)):
        side, other = (a, b) if r.random() < .5 else (b, a)
        shape = r.randrange(8)
        use = a if other is a else b
        if shape == 0:  # a function by its parameter types (repeated: back references)
            types = [sometype() for _ in range(r.randint(1, 4))]
            types += [r.choice(types) for _ in range(r.randint(0, 3))]
            ps = ', '.join(f'__typeof__({t})*' for t in types)
            ret = sometype()
            fn = f'f{k}'
            ns = r.choice(['', 'n1', 'n1'])
            decl = f'__typeof__({ret})* {fn}({ps});'
            common.append(f'namespace {ns} {{ {decl} }}' if ns else decl)
            side.append(f'__typeof__({ret})* {ns + "::" if ns else ""}{fn}({ps}) {{ printf("{fn} "); return nullptr; }}')
            use.append(f'void u{k}() {{ {ns + "::" if ns else ""}{fn}({", ".join("nullptr" for _ in types)}); }}')
        elif shape in (1, 2):  # a template's static, one for the program
            types = [sometype() for _ in range(r.randint(1, 3))]
            common.append(f'template<class... X> inline int ct{k}() {{ static int s; return ++s; }}')
            for f, tag in ((side, 'x'), (other, 'y')):
                f.append(f'void {tag}{k}() {{ printf("t{k}{tag} %d ", ct{k}<{", ".join(types)}>()); }}')
            common.append(f'void x{k}(); void y{k}();')
            main.append(f'x{k}(); y{k}();')
            continue
        elif shape in (3, 4):  # the same with values
            vals = [r.choice(VALUES) for _ in range(r.randint(1, 3))]
            common.append(f'template<auto... V> struct cv{k} {{ static inline int s; static int get() {{ return ++s; }} }};')
            common.append(f'template<auto... V> inline int cf{k}() {{ static int s; return ++s; }}')
            for f, tag in ((side, 'x'), (other, 'y')):
                f.append(f'void {tag}{k}() {{ printf("v{k}{tag} %d %d ", cv{k}<{", ".join(vals)}>::get(), cf{k}<{", ".join(vals)}>()); }}')
            common.append(f'void x{k}(); void y{k}();')
            main.append(f'x{k}(); y{k}();')
            continue
        elif shape == 5:  # an explicit specialization, and members of a class template's specialization
            t = sometype()
            common.append(f'template<class X> struct sp{k} {{ int m(X*); static int s; template<class Y> int n(Y*, X*); }};')
            common.append(f'template<> int sp{k}<__typeof__({t})>::m(__typeof__({t})*);')
            common.append(f'template<> int sp{k}<__typeof__({t})>::s;')
            common.append(f'template<> template<> int sp{k}<__typeof__({t})>::n<int>(int*, __typeof__({t})*);')
            side.append(f'template<> int sp{k}<__typeof__({t})>::m(__typeof__({t})*) {{ return {k}; }} template<> int sp{k}<__typeof__({t})>::s = {k + 1}; template<> template<> int sp{k}<__typeof__({t})>::n<int>(int*, __typeof__({t})*) {{ return {k + 2}; }}')
            use.append(f'void u{k}() {{ sp{k}<__typeof__({t})> v; printf("sp %d %d %d ", v.m(nullptr), sp{k}<__typeof__({t})>::s, v.n((int*)nullptr, nullptr)); }}')
        elif shape == 6:  # operators, conversions and literals
            t = sometype()
            op = r.choice(['+', '-', '*', '/', '%', '^', '&', '|', '<<', '>>', '==', '!=', '<', '>', '<=', '>=', '<=>', '&&', '||', '+=', '-=', '*=', '/=', '%=', '^=', '&=', '|=', '<<=', '>>=', '=', '[]', '()', '->*', ','])
            ret = 'int' if op != '<=>' else 'int'
            common.append(f'using Conv{k} = __typeof__({t})*; struct Op{k} {{ {ret} operator{op}(__typeof__({t})*); operator Conv{k}(); Op{k}(__typeof__({t})*, int); ~Op{k}(); int operator!(); int operator~(); int operator++(); int operator--(int); void* operator new(size_t, __typeof__({t})*); void operator delete(void*); }};')
            side.append(f'{ret} Op{k}::operator{op}(__typeof__({t})*) {{ return {k}; }} Op{k}::operator Conv{k}() {{ return nullptr; }} Op{k}::Op{k}(__typeof__({t})*, int) {{ printf("c "); }} Op{k}::~Op{k}() {{ printf("d "); }} int Op{k}::operator!() {{ return 1; }} int Op{k}::operator~() {{ return 2; }} int Op{k}::operator++() {{ return 3; }} int Op{k}::operator--(int) {{ return 4; }} void* Op{k}::operator new(size_t, __typeof__({t})*) {{ alignas(16) static char room[64]; return room; }} void Op{k}::operator delete(void*) {{ printf("del "); }}')
            call = f'v[(__typeof__({t})*)nullptr]' if op == '[]' else (f'v((__typeof__({t})*)nullptr)' if op == '()' else f'v.operator{op}((__typeof__({t})*)nullptr)')
            use.append(f'void u{k}() {{ Op{k}* p = new ((__typeof__({t})*)nullptr) Op{k}(nullptr, 0); Op{k}& v = *p; int q = {call}; __typeof__({t})* c = v.operator Conv{k}(); printf("o %d %d %d %d %d %d ", q, !v, ~v, ++v, v--, c == nullptr); delete p; }}')
        else:  # a variable and a variable template by name
            t = sometype()
            common.append(f'namespace n1 {{ extern __typeof__({t})* var{k}; }} template<class X> inline X* vt{k} = nullptr; extern const int cvar{k};')
            side.append(f'__typeof__({t})* n1::var{k} = nullptr; const int cvar{k} = {k};')
            use.append(f'void u{k}() {{ printf("var %d %d %d ", n1::var{k} == nullptr, cvar{k}, vt{k}<__typeof__({t})> == nullptr); }}')
        common.append(f'void u{k}();')
        main.append(f'u{k}();')
    body = '\n'.join(common)
    text = PRE + body + '\n%%A\n' + '\n'.join(a) + '\n%%B\n' + '\n'.join(b) + '\nint main() { ' + ' '.join(main) + ' printf("\\n"); return 0; }\n'
    return text


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% s{i}')
        print(prog(seed * 100000 + i))


if __name__ == '__main__':
    main()
