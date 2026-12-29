# ranking.py SEED N: random programs of overload sets whose parameters are plain types (numbers, enums, pointers, arrays, references, member pointers,
# functions, ellipses, lists) and of members with qualifiers: which function each call takes, or none, asked in "requires" and by calling it.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
namespace std { template <class T> class initializer_list { const T* b; const T* e; public: constexpr unsigned long long size() const { return e - b; } constexpr const T* begin() const { return b; } }; }
enum E { e0, e1 }; enum F : char { f0 }; enum H : unsigned long long { h0 }; enum B : bool { b0 }; enum class S { s0 }; enum class C : char { c0 };
struct Base { int m; int fn(int) { return m; } }; struct Mid : Base { int k; }; struct Der : Mid { int n; }; struct Other { int o; };
struct V : virtual Base { };
struct ToInt { operator int() const { return 1; } }; struct ToRef { operator int&() const { static int i; return i; } operator long long() { return 2; } };
struct ToPtr { operator Der*() const { return nullptr; } }; struct FromInt { FromInt(int) { } }; struct FromPtr { FromPtr(const void*) { } };
struct Agg { int a; double b; }; struct FromList { FromList(std::initializer_list<int>) { } FromList(double, double) { } };
struct Bits { unsigned u : 3; int i : 7; E e : 2; unsigned long long w : 40; unsigned long long x : 20; bool b : 1; const int c : 4 = 1; };
int plain(int) { return 1; } int quiet(int) noexcept { return 1; } int two(int) { return 1; } int two(char) { return 2; } void none() { }
Base gb; Mid gm; Der gd; const Der gcd = {}; Other go; V gv; ToInt gti; ToRef gtr; const ToRef gctr = {}; ToPtr gtp; Bits gbits; const Bits gcbits = {};
int gi = 3; const int gci = 4; volatile int gvi = 5; int* gp = &gi; const int* gcp = &gi; int* const* gpp = &gp; int garr[3] = {1, 2, 3}; const int gcarr[2] = {1, 2}; int gmat[2][3];
short gs; char gc; signed char gsc; unsigned char guc; wchar_t gw; char16_t g16; char32_t g32; char8_t g8; bool gbo; unsigned gu; long gl; unsigned long gul; long long gll; unsigned long long gull;
float gf; double gdd; long double gld; E ge; F gff; H gh; B gbe; S gss; C gcc; void* gvp; const void* gcvp; int** gip2; Der* gdp = &gd; const Mid* gmp = &gm;
template <class T> T&& as() { static __remove_cvref(T) x; return static_cast<T&&>(x); }
'''
SCALARS = ['bool', 'char', 'signed char', 'unsigned char', 'wchar_t', 'char16_t', 'char32_t', 'char8_t', 'short', 'unsigned short', 'int', 'unsigned', 'long',
           'unsigned long', 'long long', 'unsigned long long', 'float', 'double', 'long double', 'E', 'F', 'H', 'B', 'S', 'C', 'decltype(nullptr)']
CLASSES = ['Base', 'Mid', 'Der', 'Other', 'V', 'ToInt', 'ToRef', 'FromInt', 'FromPtr', 'Agg', 'FromList']
POINTED = ['int', 'const int', 'volatile int', 'void', 'const void', 'const volatile void', 'Base', 'const Base', 'Mid', 'const Mid', 'Der', 'const Der', 'char', 'const char', 'int*', 'const int*', 'int* const', 'const int* const', 'int[3]', 'int[]', 'const int[3]']
FUNCS = ['int (*)(int)', 'int (*)(int) noexcept', 'int (*)(char)', 'void (*)()', 'int (&)(int)', 'int (*const&)(int)', 'int (*&&)(int) noexcept']
MEMBERS = ['int Base::*', 'int Mid::*', 'int Der::*', 'const int Der::*', 'const int Base::*', 'int (Base::*)(int)', 'int (Der::*)(int)']
ARGS = ['0', '1', '0u', '1LL', '0ull', '1.0', '1.0f', '1.0L', "'a'", "L'a'", "u'a'", "u8'a'", 'true', 'false', 'nullptr', '"abc"', 'L"abc"', 'e0', 'E::e1', 'f0', 'h0', 'b0', 'S::s0', 'C::c0',
        'gb', 'gm', 'gd', 'gcd', 'go', 'gv', 'gti', 'gtr', 'gctr', 'gtp', 'Der()', 'Mid()', 'static_cast<Der&&>(gd)', 'static_cast<const Der&&>(gcd)',
        'gi', 'gci', 'gvi', 'gp', 'gcp', 'gpp', 'garr', 'gcarr', 'gmat', '&garr', '&gmat', '&gi', '&gci', 'gs', 'gc', 'gsc', 'guc', 'gw', 'g16', 'g32', 'g8', 'gbo', 'gu', 'gl', 'gul', 'gll', 'gull',
        'gf', 'gdd', 'gld', 'ge', 'gff', 'gh', 'gbe', 'gss', 'gcc', 'gvp', 'gcvp', 'gip2', 'gdp', 'gmp', '&gd', '&gcd', '&gv', 'static_cast<int&&>(gi)', 'static_cast<const int&&>(gci)', 'static_cast<int(&&)[3]>(garr)',
        'gbits.u', 'gbits.i', 'gbits.e', 'gbits.w', 'gbits.x', 'gbits.b', 'gbits.c', 'gcbits.u', 'gcbits.w', '+gbits.w', '+gs', '+ge', '+gff', '+gbe', '+gc', '+g16', '+g32', '+gw', '-gbo', '~guc', 'gc + gc', 'gs * gu', 'gi + gl', 'gu + gl', 'gll + gul', 'ge + 1', 'gff + gff',
        '(gbo ? gs : gc)', '(gbo ? gi : gu)', '(gbo ? e0 : e1)', '(gbo ? nullptr : gp)', '(gbo ? gp : gcp)', '(gbo ? 0 : gp)', '(gbo ? gdp : gmp)', '(gbo ? gi : gci)', '(gbo ? gd : gcd)', '(gbo ? gvp : gp)', '(gbo ? static_cast<Base&>(gd) : gb)',
        'plain', 'quiet', '&plain', '&quiet', 'two', '&two', '*plain', 'none', '&Base::m', '&Der::m', '&Der::n', '&Base::fn', '&Der::fn', 'gd.m', 'gcd.m', 'gd.*&Base::m',
        '{}', '{0}', '{1}', '{1.0}', '{gi}', '{gs}', '{1, 2}', '{1, 2.0}', '{gd}', '{nullptr}', '{"abc"}', '{e0}', '{gc}', '{1, 2, 3}', '{{1}}', '{{1, 2}}', '{gll}', '{gp}']
DEDUCED = ['U', 'const U&', 'U&', 'U&&', 'const U&&', 'U*', 'const U*', 'U* const&', 'U (&)[3]', 'const U (&)[3]', 'U (&&)[2]', 'std::initializer_list<U>', 'U (*)(U)', 'U (&)(U)', 'U Base::*', 'volatile U&']


def param(R):
    k = R.random()
    if k < .36:
        t = R.choice(SCALARS)
        return R.choice(['%s', '%s', '%s', 'const %s&', '%s&', '%s&&', 'const %s', 'const %s&&', 'volatile %s&']) % t
    if k < .52:
        return R.choice(['%s', 'const %s&', '%s&', '%s&&', 'const %s&&']) % R.choice(CLASSES)
    if k < .74:
        t = R.choice(POINTED)
        form = R.choice(['%s*', '%s*', '%s*', '%s* const&', '%s*&', '%s*&&'])
        if '[' in t:
            a, b = t.split('[')
            return a + '(' + (form % '').strip() + ')[' + b
        return form % t
    if k < .82:
        return R.choice(['int (&)[3]', 'const int (&)[3]', 'int (&&)[3]', 'const int (&)[]', 'int (&)[]', 'const int (&&)[2]', 'const int (&&)[]', 'const int (&&)[3]', 'const char (&)[4]', 'const double (&&)[2]'])
    if k < .88:
        return R.choice(FUNCS)
    if k < .93:
        return R.choice(MEMBERS)
    if k < .98:
        return R.choice(['std::initializer_list<int>', 'std::initializer_list<double>', 'const std::initializer_list<long long>&', 'std::initializer_list<char>', 'std::initializer_list<E>', 'std::initializer_list<const char*>'])
    return '...'


class Program:
    def __init__(self, r):
        self.r = r
        self.out, self.asks = [], []

    def ask(self, name, call):
        """1 + the number of the function that is called, 0 where none is: the name depends on T, so that no call is an error."""
        k = len(self.asks)
        self.out.append(f'template <class T> int ask{k}() {{ if constexpr (requires {{ {call}; }}) return {call}; else return 0; }}')
        self.asks.append(f'ask{k}<{name}>()')

    def args(self, many):
        return ', '.join(self.r.choice(ARGS) for _ in range(many))

    def parameters(self, many):
        ps = [param(self.r) for _ in range(many)]
        return ps[:ps.index('...') + 1] if '...' in ps else ps

    def functions(self, q):
        many = 2 if self.r.random() < .3 else 1
        seen, members = set(), []
        for k in range(self.r.randint(2, 5)):
            ps = self.parameters(many)
            if self.r.random() < .2:
                at = self.r.randrange(len(ps))
                if ps[at] != '...':
                    ps[at] = self.r.choice(DEDUCED)
                if tuple(ps) not in seen and ps[at] != '...':
                    seen.add(tuple(ps))
                    members.append(f'template <class U> static int f({", ".join(ps)}) {{ return {k + 1}; }}')
                continue
            # ("const" of a parameter itself is no part of the function's type.)
            key = tuple(p[6:] if p.startswith('const ') and p[6:] in SCALARS else p.replace('(*const)', '(*)') for p in ps)
            if key not in seen:
                seen.add(key)
                members.append(f'static int f({", ".join(ps)}) {{ return {k + 1}; }}')
        self.out.append(f'struct F{q} {{ {" ".join(members)} }};')
        for _ in range(8):
            self.ask(f'F{q}', f'T::f({self.args(many)})')

    def members(self, q):
        """Members told apart by their qualifiers, of a class and its base"""
        r = self.r
        quals = r.sample(['', ' const', ' volatile', ' const volatile'], r.randint(1, 3)) if r.random() < .5 else r.sample([' &', ' const&', ' &&', ' const&&', ' volatile&'], r.randint(1, 4))
        ps = [param(r) for _ in range(2)]
        own = ' '.join(f'int f({r.choice(ps)}){x} {{ return {k + 1}; }}' for k, x in enumerate(quals))
        self.out.append(f'struct M{q} {{ int f({r.choice(ps)}){r.choice(quals)} {{ return 9; }} }};')
        self.out.append(f'struct N{q} : M{q} {{ {f"using M{q}::f; " if r.random() < .6 else ""}{own} }};')
        for _ in range(8):
            self.ask(r.choice(['N%d', 'N%d&', 'const N%d', 'const N%d&', 'volatile N%d&', 'const volatile N%d&']) % q, f'as<T>().f({self.args(1)})')

    def text(self):
        for q in range(12):
            r = self.r.random()
            (self.functions if r < .8 else self.members)(q)
        prints = '\n'.join(f'    printf("%d ", {x});' for x in self.asks)
        return PRE + '\n'.join(self.out) + f'\nint run() {{\n{prints}\n    printf("\\n");\n    return 0;\n}}\n'


if __name__ == '__main__':
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    for i in range(n):
        print(f'%% {seed}_{i}')
        print(Program(random.Random(seed * 1000 + i)).text())
