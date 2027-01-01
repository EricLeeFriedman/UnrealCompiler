# calls.py SEED N: calls by the thousand: sets of three to six functions of one name (plain, templates, constrained, with packs, defaults,
# forwarding references, "auto" parameters, lists, deleted ones, members with qualifiers, ones of a base, friends) and forty calls of each with
# arguments of every kind. A function's result is a type that says its number and what was deduced, so that each call's answer is a constant,
# 0 where the call is not valid, and a program of a thousand calls has nothing to run but to print them.
# (SETS in the environment: how many sets a program has.)
import os
import random
import sys

PRE = r'''extern "C" int printf(const char*, ...);
namespace std { template <class T> class initializer_list { const T* b = nullptr; decltype(sizeof 0) n = 0; public: constexpr initializer_list() noexcept {} constexpr decltype(sizeof 0) size() const noexcept { return n; } constexpr const T* begin() const noexcept { return b; } constexpr const T* end() const noexcept { return b + n; } }; }
template <class T, class U> inline constexpr bool same = false; template <class T> inline constexpr bool same<T, T> = true;
template <class T> struct NoRef { using type = T; }; template <class T> struct NoRef<T&> { using type = T; }; template <class T> struct NoRef<T&&> { using type = T; };
template <class T> struct NoCv { using type = T; }; template <class T> struct NoCv<const T> { using type = T; }; template <class T> using bare = typename NoCv<typename NoRef<T>::type>::type;
template <class T> struct Id { using type = T; }; template <bool B, class T = void> struct If { }; template <class T> struct If<true, T> { using type = T; };
template <class T> concept Number = requires(typename NoRef<T>::type* t) { *t + 1; *t * 2; }; template <class T> concept OldNumber = requires(bare<T> t) { t + 1; t * 2; }; template <class T> concept Small = sizeof(bare<T>) <= 4; template <class T> concept SmallNumber = Number<T> && Small<T>;
template <class T> concept Int = same<bare<T>, int>; template <class T> concept IntOrSmall = Int<T> || Small<T>; template <class T, class U> concept Not = !same<bare<T>, U>; template <class T> concept HasV = requires(T t) { t.v; };
template <class T> concept Calls = requires(T t) { t(1); };
template <class T> struct W { T w; }; template <> struct W<void> { }; template <class T, int N> struct Ar { T a[N]; };
struct S { int v; }; struct D : S { int d; }; struct DD : D { }; struct M { M(int); M(const char*); }; struct X { explicit X(int); X(double); X(const X&); X(X&&); };
enum E : short { e0, e1 }; enum class C { c0, c1 };
struct ToInt { operator int() const; }; struct ToBoth { operator int() const; operator double() const; }; struct ToRef { operator S&() const; operator const char*(); }; struct ToAny { template <class T> operator T() const; }; struct ToBool { explicit operator bool() const; operator void*() const; };
struct L { L(std::initializer_list<int>); L(int, int); L(); }; struct Ag { int a; double b; }; struct Bits { int f : 5; unsigned u : 3; const int c : 4; long long l : 40; };
template <class T> struct Tag { static constexpr int id = 1; }; template <> struct Tag<int> { static constexpr int id = 2; }; template <> struct Tag<double> { static constexpr int id = 3; }; template <> struct Tag<char> { static constexpr int id = 4; }; template <> struct Tag<S> { static constexpr int id = 5; }; template <> struct Tag<D> { static constexpr int id = 6; };
template <> struct Tag<unsigned> { static constexpr int id = 7; }; template <> struct Tag<E> { static constexpr int id = 8; }; template <> struct Tag<C> { static constexpr int id = 9; }; template <> struct Tag<long long> { static constexpr int id = 10; }; template <> struct Tag<bool> { static constexpr int id = 11; }; template <> struct Tag<decltype(nullptr)> { static constexpr int id = 12; }; template <> struct Tag<short> { static constexpr int id = 13; }; template <> struct Tag<float> { static constexpr int id = 14; }; template <> struct Tag<void> { static constexpr int id = 15; };
template <> struct Tag<ToInt> { static constexpr int id = 16; }; template <> struct Tag<ToBoth> { static constexpr int id = 17; }; template <> struct Tag<L> { static constexpr int id = 18; };
template <class T> struct Tag<const T> { static constexpr int id = (31 + Tag<T>::id * 3) % 997; }; template <class T> struct Tag<T&> { static constexpr int id = (37 + Tag<T>::id * 5) % 997; }; template <class T> struct Tag<T&&> { static constexpr int id = (41 + Tag<T>::id * 7) % 997; }; template <class T> struct Tag<T*> { static constexpr int id = (43 + Tag<T>::id * 11) % 997; };
template <class T, int N> struct Tag<T[N]> { static constexpr int id = (47 + N + Tag<T>::id * 13) % 997; }; template <class T, int N> struct Tag<const T[N]> { static constexpr int id = (53 + N + Tag<T>::id * 17) % 997; }; template <class T> struct Tag<W<T>> { static constexpr int id = (59 + Tag<T>::id * 19) % 997; };
template <class... T> struct Tags { static constexpr int id = 0; }; template <class T, class... U> struct Tags<T, U...> { static constexpr int id = (Tag<T>::id + 23 * Tags<U...>::id) % 997; };
template <class R, class... A> struct Tag<R(A...)> { static constexpr int id = (61 + Tags<R, A...>::id) % 997; }; template <class R, class... A> struct Tag<R(A...) noexcept> { static constexpr int id = (67 + Tags<R, A...>::id) % 997; }; template <class T, class K> struct Tag<T K::*> { static constexpr int id = (71 + Tag<T>::id) % 997; }; template <class R, class K> struct Tag<R (K::*)(int)> { static constexpr int id = (73 + Tag<R>::id) % 997; };
template <int N, class... T> struct R { static constexpr int value = N * 1000 + Tags<T...>::id; };
template <int N> struct Num { };
int fi(int); int fo(int); int fo(double); void fn(int) noexcept; template <class T> T ft(T); struct Mem { int m(int); int o(int); int o(char) const; static int s(int); int field; const int cf; };
inline constexpr auto lam = [](int x) { return x; }; inline constexpr auto gen = [](auto x) { return x; };
struct All {
    static int i; static const int ci; static constexpr int zero = 0; static unsigned u; static char c; static signed char sc; static short sh; static long long ll; static double d; static float f; static bool b; static long l;
    static S s; static const S cs; static D dd; static DD d2; static E e; static C k; static W<int> wi; static const W<S> ws; static M m; static X x; static L li; static Ag ag; static Bits bits; static const Bits cbits; static volatile int vi;
    static int* pi; static const int* pci; static void* pv; static S* ps; static D* pd; static const D* pcd; static const char* str; static int ai[3]; static const int aci[2]; static char ac[4]; static S as[2]; static int** ppi;
    static ToInt ti; static const ToBoth tb; static ToRef tr; static ToAny ta; static ToBool tl; static int (*pf)(int); static decltype(nullptr) null; static Mem mem; static int Mem::*pm; static int (Mem::*pmf)(int);
    template <class T> static T&& move(T&); template <class T> static const T& as_const(T&); template <class T> static T val(const T&);
};
'''
# Values, each dependent on the template parameter Z.
PLAIN = ('Z::i Z::i Z::i Z::ci Z::zero Z::u Z::c Z::sc Z::sh Z::ll Z::d Z::d Z::f Z::b Z::l Z::s Z::s Z::cs Z::dd Z::d2 Z::e Z::k Z::wi Z::ws Z::m Z::x Z::li Z::ag Z::bits.f Z::bits.u Z::bits.c Z::bits.l Z::cbits.f Z::vi '
         'Z::pi Z::pci Z::pv Z::ps Z::pd Z::pcd Z::str Z::ai Z::aci Z::ac Z::as Z::ppi Z::ti Z::ti Z::tb Z::tb Z::tr Z::ta Z::tl Z::pf Z::null Z::pm Z::pmf').split()
OTHER = ['0', '1', "'a'", '2.5', '1u', '0L', 'nullptr', '"abc"', '""', 'true', 'e1', 'C::c1', 'fi', '&fi', 'fo', '&fo', 'fn', '&fn', 'ft', '&ft<int>', 'lam', 'gen', '&Mem::m', '&Mem::o', '&Mem::s', '&Mem::field', '[](int) { return 1; }', '[](auto&& x) { return 1; }']
TYPES = ['int', 'int', 'int', 'double', 'double', 'char', 'unsigned', 'long long', 'bool', 'short', 'float', 'S', 'D', 'E', 'C', 'M', 'X', 'L', 'Ag', 'ToInt', 'W<int>', 'void*', 'int*', 'S*', 'const char*', 'const int*', 'const S*', 'const void*', 'std::initializer_list<int>', 'std::initializer_list<double>',
         'int (*)(int)', 'int Mem::*', 'decltype(nullptr)']
PATTERNS = ['{T}', '{T}', 'const {T}&', 'const {T}&', '{T}&', '{T}&&', '{T}&&', '{T}*', 'const {T}*', 'W<{T}>', 'const W<{T}>&', '{T} (&{n})[N]', 'const {T} (&{n})[N]', '{T} (&&{n})[2]', '{T} (*{n})(int)', 'int (*{n})({T})', '{T} Mem::*', 'std::initializer_list<{T}>', 'typename Id<{T}>::type', 'const {T}&&', '{T} (&{n})({T})', '{T} (Mem::*{n})(int)']
# What fits a parameter, by a piece of its text: the first that is found.
FITTING = [('(Mem::*', ['Z::pmf', '&Mem::m', '&Mem::o', 'nullptr']), ('Mem::*', ['Z::pm', '&Mem::field', 'nullptr']), ('(*', ['fi', '&fi', 'fo', '&fo', 'Z::pf', '&ft<int>', 'ft', 'lam', 'gen', 'fn', 'nullptr', 'Z::null', '[](int) { return 1; }']), ('initializer_list', ['{}', '{1}', '{Z::i, 2}', '{Z::d, 1.5}', "{1, 'a'}", 'Z::li', '{Z::s, Z::s}']),
           ('[N]', ['Z::ai', 'Z::aci', 'Z::ac', 'Z::as', '"abc"', '{1, Z::i}', '{Z::d}', '{}', 'Z::move(Z::ai)']), ('[2]', ['{1, Z::i}', '{Z::d}', 'Z::move(Z::aci)', 'Z::move(Z::as)', '{}']), ('(&', ['fi', 'fo', 'fn', 'ft', '*Z::pf']), ('W<', ['Z::wi', 'Z::ws', 'Z::move(Z::wi)', '{}', '{1}', '{Z::d}', 'W<int>{Z::i}']),
           ('char*', ['Z::str', 'Z::ac', '"abc"', 'nullptr', '0', 'Z::null', 'Z::tr']), ('void*', ['Z::pi', 'Z::pci', 'Z::ps', 'nullptr', '0', 'Z::pv', 'Z::tl', 'Z::zero', 'fi', 'Z::ppi']), ('int*', ['Z::pi', 'Z::ai', 'Z::pci', '&Z::i', 'nullptr', '0', 'Z::ta', 'Z::aci']), ('S*', ['Z::ps', 'Z::pd', 'Z::pcd', '&Z::dd', 'nullptr', '{}']), ('T*', ['Z::pi', 'Z::str', 'Z::ps', 'Z::ppi', 'Z::ai', '&Z::ci', 'fi', 'Z::pv']), ('U*', ['Z::pi', 'Z::pcd', 'Z::aci', 'nullptr']), ('auto*', ['Z::pi', 'Z::str', 'Z::ai', 'fi', '&Z::cs']),
           ('nullptr', ['nullptr', 'Z::null', '0', 'Z::zero', '{}']), ('ToInt', ['Z::ti', '{}', 'Z::tb']), ('Ag', ['Z::ag', '{1, 2.5}', '{Z::i}', '{}', '{.b = Z::d}', '{.a = 1, .b = 2}']), ('S', ['Z::s', 'Z::dd', 'Z::d2', 'Z::cs', 'Z::tr', 'Z::ta', '{Z::i}', '{}', '{1}', 'Z::move(Z::s)', 'Z::move(Z::cs)', 'Z::val(Z::dd)']), ('D', ['Z::dd', 'Z::d2', 'Z::s', '{}', '{{1}, 2}', '{Z::s}']),
           ('M', ['Z::m', '1', '"abc"', 'Z::i', '{1}', '{Z::str}', '0', 'Z::str', 'nullptr', 'Z::ti']), ('X', ['Z::x', '1', '2.5', '{1}', '{2.5}', 'Z::d', 'Z::i', '{Z::x}', 'Z::move(Z::x)', '{}']), ('L', ['Z::li', '{1, 2}', '{1}', '{}', '{Z::i, Z::i, 3}', '{{1, 2}}', '{2.5, 1}', '{Z::li}']), ('E', ['Z::e', 'e1', 'Z::k', '{e0}', '{}', '{Z::e}', 'Z::i']), ('C', ['Z::k', 'C::c1', 'Z::e', '{}', '{Z::k}']),
           ('auto', []), ('T', []), ('U', []), ('P', [])]
NUMBERS = ['Z::i', 'Z::ci', 'Z::u', 'Z::c', 'Z::sh', 'Z::ll', 'Z::d', 'Z::f', 'Z::b', 'Z::l', 'Z::e', '1', '2.5', "'a'", '1u', 'Z::bits.f', 'Z::bits.u', 'Z::bits.c', 'Z::cbits.f', 'Z::bits.l', 'Z::ti', 'Z::tb', 'Z::ta', 'Z::tl', '{}', '{1}', '{Z::i}', '{Z::d}', '{Z::c}', 'Z::move(Z::i)', 'Z::move(Z::ci)', 'Z::val(Z::c)', 'Z::as_const(Z::d)', 'Z::vi', 'true', 'e1', 'Z::ci + 1']
CONSTRAINTS = ['Number', 'Small', 'SmallNumber', 'Int', 'IntOrSmall', 'HasV', 'Calls', 'Not<int>', 'Not<double>']


class Maker:
    def __init__(self, r):
        self.r = r
        self.number = 0

    def plain_param(self, i):
        r = self.r
        t = r.choice(TYPES)
        if '(*)' in t:
            return t.replace('(*)', f'(*p{i})')
        if '::*' in t:
            return f'{t} p{i}'
        form = r.choice(['{}', '{}', '{}', 'const {}&', 'const {}&', '{}&', '{}&&'])
        if form != '{}' and t.endswith('*') and 'const ' in form:
            return f'{t} const& p{i}'
        return form.format(t) + f' p{i}'

    def function(self, name, arity, before=''):
        """One function of the set: (text without its body, whether it may be a second declaration, as a key)."""
        r = self.r
        self.number += 1
        n = self.number
        kind = r.choice(['plain'] * 4 + ['template'] * 6 + ['pack'] * 2 + ['auto'] * 2 + ['dots'])
        params, heads, deduced = [], [], []
        ends = ''
        count = max(0, arity + r.choice([0, 0, 0, 0, 1, -1]))
        wanted = r.choice([True, False, False])
        if kind == 'plain' or kind == 'dots':
            params = [self.plain_param(i) for i in range(count)]
            if kind == 'dots':
                params = params[:r.randrange(count + 1)]
                ends = '...'
        elif kind == 'auto':
            for i in range(count):
                constraint = r.choice(['', '', r.choice(CONSTRAINTS) + ' '])
                form = r.choice(['auto', 'auto&&', 'const auto&', 'auto&', 'auto*'])
                params.append(form.replace('auto', constraint + 'auto') + f' p{i}' if r.random() < .8 or i == 0 else self.plain_param(i))
        else:
            names = ['T', 'U'][:r.choice([1, 1, 2])]
            used = set()
            bound = False
            for i in range(count if kind == 'template' else r.randrange(count + 1)):
                if r.random() < .25:
                    params.append(self.plain_param(i))
                    continue
                t = r.choice(names)
                form = r.choice(PATTERNS)
                if '[N]' in form:
                    if bound:
                        form = 'const {T}&'
                    bound = True
                used.add(t)
                text = form.format(T=t, n=f'p{i}')
                params.append(text if f'p{i}' in text else f'{text} p{i}')
            for t in names:
                if t not in used:
                    continue
                constraint = r.choice(CONSTRAINTS) if wanted and r.random() < .7 else 'class'
                heads.append(f'{constraint} {t}')
                deduced.append(t)
            if bound:
                heads.append('int N')
                deduced.append('Num<N>')
            if kind == 'pack':
                constraint = r.choice(CONSTRAINTS) if r.random() < .25 else 'class'
                heads.append(f'{constraint}... P')
                deduced.append('P...')
                params.append(r.choice(['P... ps', 'P&&... ps', 'const P&... ps', 'P&... ps', 'P*... ps', 'W<P>... ps']))
            if r.random() < .1:
                heads.insert(len(heads) - (kind == 'pack'), 'class V = int')
            if r.random() < .1 and heads and 'T' in deduced and kind != 'pack':
                heads.append(r.choice(['typename If<(sizeof(T) > 1), int>::type = 0', 'class = typename T::type', 'int = sizeof(T{})', 'class = decltype(T() + 1)']))
        if kind in ('plain', 'template') and params and r.random() < .15 and not any(c in params[-1] for c in '&(<') and 'p' in params[-1] and ' T ' not in ' ' + params[-1]:
            default = params[-1].split(' p')[0]
            if default in ('int', 'double', 'char', 'unsigned', 'long long', 'bool', 'short', 'float', 'void*', 'int*', 'S*', 'const char*'):
                params[-1] += ' = 0'
        clause = ''
        if heads and 'T' in deduced and wanted and r.random() < .5:
            clause = ' requires ' + r.choice(['Number<T>', 'Small<T>', 'SmallNumber<T>', '(!Int<T>)', 'Number<T> && Small<T>', '(Int<T> || HasV<T>)', 'requires(T t) { t + 1; }', 'Calls<T>'])
        written = ', '.join(params + ([ends] if ends else []))
        head = f'template <{", ".join(heads)}> ' if heads else ''
        result = f'R<{", ".join([str(n)] + deduced)}>'
        if kind == 'auto':
            result = f'R<{", ".join([str(n)] + [f"decltype(p{i})" for i, p in enumerate(params) if "auto" in p])}>'
            return head, 'auto', written, clause, f' -> {result}', n
        return head, result, written, clause, '', n

    def argument(self):
        r = self.r
        k = r.random()
        if k < .6:
            a = r.choice(PLAIN)
            if 'bits' in a:
                return a
            return r.choice([a, a, a, f'Z::move({a})', f'Z::as_const({a})', f'Z::val({a})'])
        if k < .78:
            return r.choice(OTHER)
        if k < .93:
            return '{' + ', '.join(r.choice(PLAIN[:32] + OTHER[:8]) for _ in range(r.choice([0, 1, 1, 1, 2, 2, 3]))) + '}'
        return r.choice([f'({r.choice(PLAIN)})', f'Z::b ? {r.choice(PLAIN)} : {r.choice(PLAIN)}', f'{r.choice(PLAIN)} + 1', f'&{r.choice(PLAIN[:30])}', f'*{r.choice(["Z::pi", "Z::ps", "Z::ai", "Z::pci"])}'])

    def fitting(self, param):
        r = self.r
        if r.random() < .25:
            return self.argument()
        for piece, given in FITTING:
            if piece in param:
                return r.choice(given) if given else self.argument()
        return r.choice(NUMBERS)

    def set(self, k, out, asks):
        r = self.r
        arity = r.choice([1, 1, 1, 2, 2, 3])
        home = r.choice(['namespace', 'static', 'static', 'member', 'member', 'base'])
        seen = set()
        lines = []
        shapes = []
        for i in range(r.randint(3, 6)):
            head, result, written, clause, trailing, n = self.function(f'f{k}', arity)
            quals = r.choice(['', '', '', ' const', ' &', ' &&', ' const &']) if home in ('member', 'base') else ''
            if any(q.strip().endswith('&') for _, q in lines_quals(lines)) != (quals.strip().endswith('&')) and lines:
                quals = quals.replace('&', '').rstrip()
                if any(q.strip().endswith('&') for _, q in lines_quals(lines)):
                    quals += ' &'
            key = (written, clause, quals, head)
            if key in seen or (written, quals) in {(a, c) for a, b, c, d in seen} and not head and not clause:
                continue
            seen.add(key)
            shapes.append([p for p in split(written) if p != '...'])
            static = {'static': 'static ', 'namespace': ''}.get(home, '')
            end = ' = delete;' if r.random() < .07 else ';'
            lines.append((f'{head}{static}{result} f{k}({written}){quals}{trailing}{clause}{end}  // {n}', quals))
        if home == 'namespace':
            out += [text for text, _ in lines]
        elif home == 'base':
            cut = r.randint(1, max(1, len(lines) - 1))
            out.append(f'struct B{k} {{')
            out += ['    ' + text for text, _ in lines[:cut]]
            out.append(f'}};\nstruct F{k} : B{k} {{')
            if r.random() < .8:
                out.append(f'    using B{k}::f{k};')
            out += ['    ' + text for text, _ in lines[cut:]]
            out.append('};')
        else:
            out.append(f'struct F{k} {{')
            out += ['    ' + text for text, _ in lines]
            out.append('};')
        for _ in range(40):
            args = []
            for param in r.choice(shapes):
                args += [self.fitting(param) for _ in range(r.choice([0, 1, 1, 2]) if '...' in param else 1)]
            if args and r.random() < .06:
                args.pop()
            elif r.random() < .06:
                args.append(self.argument())
            if home == 'namespace':
                if not any('Z::' in a and not a.startswith('W<int>') for a in args):
                    args = args or ['']
                    args[0] = r.choice(PLAIN)
                call = f'f{k}({", ".join(args)})'
            elif home == 'static':
                call = f'Z::template Of<F{k}>::f{k}({", ".join(args)})'
            else:
                how = r.choice(['', '', 'const ', 'move'])
                obj = f'Z::template obj<F{k}>()' if how == 'move' else f'Z::template ref<{how}F{k}>()'
                call = f'{obj}.f{k}({", ".join(args)})'
            asks.append(call)

    def program(self):
        out = []
        asks = []
        for k in range(int(os.environ.get('SETS', '25'))):
            self.set(k, out, asks)
        text = PRE.replace('    template <class T> static T&& move(T&);', '    template <class F> using Of = F; template <class F> static F obj(); template <class F> static F& ref();\n    template <class T> static T&& move(T&);')
        text += '\n'.join(out) + '\n'
        for k, call in enumerate(asks):
            text += f'template <class Z> constexpr int q{k}() {{ if constexpr (requires {{ {call}; }}) return decltype({call})::value; else return 0; }}\n'
        text += '\n'.join(f'extern const int a{k} = q{k}<All>();' for k in range(len(asks))) + '\n'
        text += 'int run() {\n'
        for k in range(0, len(asks), 10):
            text += f'    printf("{k}:' + ' %d' * len(asks[k:k + 10]) + '\\n", ' + ', '.join(f'a{j}' for j in range(k, min(k + 10, len(asks)))) + ');\n'
        return text + '    return 0;\n}'


def split(written):
    """The parameters of a list, at the commas that are in no brackets."""
    out, depth, start = [], 0, 0
    for i, c in enumerate(written + ','):
        depth += c in '(<[{'
        depth -= c in ')>]}'
        if c == ',' and depth == 0:
            out.append(written[start:i].strip())
            start = i + 1
    return [p for p in out if p]


def lines_quals(lines):
    return lines


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% {seed}_{i}')
        print(Maker(random.Random(f'{seed}/{i}')).program())
