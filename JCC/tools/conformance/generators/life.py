# life.py SEED COUNT [FIRST]: random programs about object lifetimes.
# Every constructor, destructor and assignment adds to a hash that run() returns; the body is run once
# for each constructor that can throw (boom = 0, 1, 2 ...). One statement a line, so lines can be taken out.
import random, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

PRE = r'''using size_t = decltype(sizeof 0);
namespace std {
template <class E> class initializer_list { const E* b; const E* e; public: initializer_list() : b(0), e(0) {} const E* begin() const { return b; } const E* end() const { return e; } size_t size() const { return e - b; } };
template <class T> struct tuple_size; template <size_t I, class T> struct tuple_element;
}
unsigned h, un; int live, boom, unwinding;
void log(int a, int b) { if (unwinding) un += (a * 131 + b) * 2654435761u; else h = h * 1000003u + a * 131 + b; }
// (What is destroyed while an exception passes is added up in no order: clang destroys a full-expression's temporaries
// before the parts already made, where the standard has the reverse of their construction.)
void landed() { unwinding = 0; h = h * 1000003u + un; un = 0; }
void may() { if (--boom == 0) { unwinding = 1; throw 1; } }
struct L {
  int v;
  L() : v(0) { may(); ++live; log(1, v); }
  explicit L(int x) : v(x % 97) { may(); ++live; log(2, v); }
  L(const L& o) : v(o.v) { may(); ++live; log(3, v); }
  L(L&& o) NX : v(o.v) { MAY ++live; o.v = 90; log(4, v); }
  L& operator=(const L& o) { v = o.v; log(5, v); return *this; }
  L& operator=(L&& o) { v = o.v; o.v = 91; log(6, v); return *this; }
  ~L() { --live; log(7, v); v = 92; }
  explicit operator bool() const { return v % 3 != 0; }
};
L mk(int n) { return L(n); }
int touch(const L& a) { log(8, a.v); return a.v; }
L da(int n, const L& a = L(7), L b = mk(8)) { return L(n + a.v + b.v); }
struct A { L a; L b; };
struct R { const L& r; L m; };
struct DM { L a; L b = L(a.v + 1); int c = touch(L(b.v + 2)); };
A mka(int n) { return A{L(n), mk(n + 1)}; }
struct Arr { L e[3]; };
Arr mkarr(int n) { return Arr{{L(n), L(n + 1)}}; }
struct B1 { L x; B1(int n) : x(n) {} virtual ~B1() { log(9, x.v); } virtual int id() { return 1; } };
struct B2 { L y; B2(int n, const L& t = L(3)) : y(n + t.v) {} ~B2() { log(10, y.v); } };
struct D : B1, B2 { L z; L w[2]; D(int n) : B1(n), B2(n + 1), z(da(n)), w{L(n + 2), mk(n + 3)} { log(11, z.v); } ~D() { log(12, z.v); } int id() override { return 2; } };
struct VB { L q; VB() : q(11) {} VB(int n) : q(n) {} };
struct V1 : virtual VB { L s; V1(int n) : VB(n + 1), s(n) {} };
struct V2 : virtual VB { L t; V2(int n) : VB(n + 2), t(n + q.v) {} };
struct VD : V1, V2 { L u; VD(int n) : VB(n + 3), V1(n), V2(n + 4), u(q.v) {} VD() : VD(5) { may(); } };
struct Dg { L g; L k; Dg(int n) : g(n), k(n + 1) {} Dg() try : Dg(touch(L(4))) { may(); log(13, g.v); } catch (int) { landed(); log(14, 0); unwinding = 1; } };
struct T2 { L a, b; template <size_t I> L get() const { if constexpr (I == 0) return a; else return L(b.v + 1); } };
template <> struct std::tuple_size<T2> { static constexpr size_t value = 2; };
template <size_t I> struct std::tuple_element<I, T2> { using type = L; };
'''

class Gen:
    def __init__(s, r): s.r = r; s.id = 0
    def new(s, p='x'): s.id += 1; return f'{p}{s.id}'
    def num(s): return s.r.randrange(30)
    def e(s, vs, d=0):
        r = s.r; x = r.choice(vs) if vs else None
        opts = [lambda: f'L({s.num()})', lambda: f'mk({s.num()})']
        if x: opts += [lambda: x, lambda: f'static_cast<L&&>({x})', lambda: x]
        if d < 3:
            opts += [lambda: f'({s.b(vs, d+1)} ? {s.e(vs, d+1)} : {s.e(vs, d+1)})', lambda: f'(touch({s.e(vs, d+1)}), {s.e(vs, d+1)})',
                     lambda: f'da({s.num()})', lambda: f'da({s.num()}, {s.e(vs, d+1)})', lambda: f'da({s.num()}, {s.e(vs, d+1)}, {s.e(vs, d+1)})',
                     lambda: f'A{{{s.e(vs, d+1)}, {s.e(vs, d+1)}}}.{r.choice("ab")}', lambda: f'L(touch({s.e(vs, d+1)}))',
                     lambda: f'mka({s.num()}).{r.choice("ab")}', lambda: f'mkarr({s.num()}).e[{r.randrange(3)}]',
                     lambda: f'DM{{{s.e(vs, d+1)}}}.b', lambda: f'L({s.e(vs, d+1)})', lambda: f'static_cast<L>({s.e(vs, d+1)})']
        return r.choice(opts)()
    def b(s, vs, d=0):
        r = s.r
        if d >= 3: return f'{s.num()} > {s.num()}'
        return r.choice([lambda: f'touch({s.e(vs, d+1)}) > {s.num()}', lambda: f'({s.b(vs, d+1)} && {s.b(vs, d+1)})', lambda: f'({s.b(vs, d+1)} || {s.b(vs, d+1)})',
                         lambda: f'bool({s.e(vs, d+1)})', lambda: f'!{s.e(vs, d+1)}.v', lambda: f'{s.num()} > {s.num()}'])()
    def ref(s, vs):
        r = s.r; e = lambda: s.e(vs, 1)
        return r.choice([e, lambda: f'A{{{e()}, {e()}}}.b', lambda: f'({s.b(vs, 1)} ? {e()} : {e()})', lambda: f'(touch({e()}), {e()})',
                         lambda: f'mkarr({s.num()}).e[1]', lambda: f'static_cast<const L&>({e()})', lambda: f'static_cast<L&&>({e()})',
                         lambda: f'(const L&)mka({s.num()}).a', lambda: f'R{{{e()}, {e()}}}.m'])()
    def stmt(s, vs, depth, loop):
        r = s.r; e = lambda: s.e(vs); n = s.new
        def decl():
            v = n(); t = f'L {v} = {e()};'; vs.append(v); return [t, f'touch({v});']
        def ref():
            v = n('r'); q = r.choice(['const L&', 'L&&', 'const auto&', 'auto&&'])
            src = s.ref(vs)
            if q in ('L&&',) and (src.startswith('static_cast<const') or src.startswith('(const')): q = 'const L&'
            return [f'{q} {v} = {src};', f'touch({v});']
        def iref(): v = n('i'); return [f'const int& {v} = {s.e(vs, 1)}.v;', f'log(15, {v});']
        def aref():
            v = n('g'); return [f'R {v}{{{e()}, {e()}}};', f'touch({v}.r);']
        def agg():
            v = n('g'); t = r.choice([f'A {v}{{{e()}, {e()}}};', f'A {v} = {{{e()}}};', f'A {v}{{.b = {e()}}};', f'DM {v}{{{e()}}};', f'A {v} = mka({s.num()});', f'A {v}[2] = {{{{{e()}, {e()}}}, {{{e()}}}}};'])
            return [t]
        def arr():
            v = n('a'); return [r.choice([f'L {v}[3] = {{{e()}, {e()}}};', f'L {v}[] = {{{e()}, {e()}, {e()}}};', f'L {v}[2][2] = {{{{{e()}}}, {{{e()}, {e()}}}}};', f'Arr {v}{{{{{e()}}}}};'])]
        def cls():
            v = n('c'); return [r.choice([f'D {v}({s.num()});', f'VD {v}({s.num()});', f'VD {v};', f'Dg {v};', f'B1 {v}({s.num()});', f'B2 {v}({s.num()}, {e()});', f'D {v} = D({s.num()});'])]
        def assign():
            if not vs: return decl()
            return [f'{r.choice(vs)} = {e()};']
        def expr(): return [r.choice([f'{e()};', f'touch({e()});', f'(void)({s.b(vs)});', f'touch({e()}), touch({e()});', f'log(16, {e()}.v);', f'(void)({s.b(vs)} ? {e()}.v : 1);'])]
        def heap():
            v = n('p')
            return r.choice([[f'L* {v} = new L({e()});', f'delete {v};'], [f'L* {v} = new L[3]{{{e()}, {e()}}};', f'delete[] {v};'], [f'A* {v} = new A{{{e()}, {e()}}};', f'delete {v};'],
                             [f'B1* {v} = new D({s.num()});', f'log(17, {v}->id());', f'delete {v};'], [f'Arr* {v} = new Arr[2]{{{{{{{e()}}}}}}};', f'delete[] {v};'], [f'VD* {v} = new VD({s.num()});', f'delete {v};'],
                             [f'D* {v} = new D[2]{{D({s.num()}), D({s.num()})}};', f'delete[] {v};'], [f'L* {v} = new L(da({s.num()}));', f'delete {v};']])
        def static():
            v = n('s'); return [r.choice([f'static L {v} = {e()};', f'static const L& {v} = {s.ref([])};', f'static A {v}{{{s.e([])}, {s.e([])}}};', f'static L {v}[2] = {{{s.e([])}, {s.e([])}}};']).replace('= {e()}', ''), f'touch({v}{"[1]" if False else ""}.v > 0 ? L(1) : L(2));' if False else f'log(18, 0);']
        def bind():
            a, b = n('m'), n('m')
            return [r.choice([f'auto [{a}, {b}] = A{{{e()}, {e()}}};', f'auto&& [{a}, {b}] = mka({s.num()});', f'const auto& [{a}, {b}] = A{{{e()}, {e()}}};',
                              f'auto [{a}, {b}] = T2{{{e()}, {e()}}};', f'auto&& [{a}, {b}] = T2{{{e()}, {e()}}};']), f'touch({a}), touch({b});']
        def lam():
            f = n('f')
            x = r.choice(vs) if vs else None
            cap = r.choice([f'c = {e()}'] + ([f'{x}', f'c = static_cast<L&&>({x})', '=, c = mk(2)'] if x else []))
            use = 'c.v' if cap.startswith('c =') or cap.startswith('=') else f'{x}.v'
            return [f'auto {f} = [{cap}] {{ return {use}; }};', r.choice([f'log(19, {f}());', f'auto {f}c = {f}; log(19, {f}c());', f'auto {f}c = static_cast<decltype({f})&&>({f}); log(19, {f}c());'])]
        def rfor():
            v = n('e')
            src = r.choice([f'{{{e()}, {e()}, {e()}}}', f'mkarr({s.num()}).e', f'Arr{{{{{e()}}}}}.e'])
            t = 'const L&' if src.startswith('{') else r.choice(['const L&', 'L', 'auto&&'])
            if src.startswith('{'): t = r.choice(['const L&', 'L', 'auto&&'])
            return [f'for ({t} {v} : {src}) {{', f'touch({v});'] + s.block(list(vs), depth+1, True) + ['}']
        simple = [decl, decl, ref, ref, iref, aref, agg, arr, cls, assign, expr, expr, heap, static, bind, lam]
        if depth >= 3: return r.choice(simple)()
        def scope(): return ['{'] + s.block(list(vs), depth+1, loop) + ['}']
        def forl():
            i = n('k'); v = n()
            head = r.choice([f'for (int {i} = 0; {i} < 3; ++{i}) {{', f'for (int {i} = 0; {i} < 3 && {s.b(vs)}; ++{i}, touch({e()})) {{', f'for (int {i} = 0; L {v} = mk({i} + 1); ++{i}) {{', f'int {i} = 0; while (L {v} = mk(++{i})) {{', f'for (L {v}({s.num()}); {v}.v < 33; {v}.v += 20) {{', f'int {i} = 0; do {{'])
            body = s.block(list(vs), depth+1, True)
            tail = f'}} while (++{i} < 2 && {s.b(vs)});' if head.endswith('do {') else '}'
            return ['{', head] + body + [tail, '}']
        def ifs():
            v = n()
            head = r.choice([f'if ({s.b(vs)}) {{', f'if (L {v} = {e()}; {v}.v > 10) {{', f'if (L {v} = {e()}) {{', f'if (const L& {v} = {s.ref(vs)}; {s.b(vs)}) {{'])
            return [head] + s.block(list(vs), depth+1, loop) + ['} else {'] + s.block(list(vs), depth+1, loop) + ['}']
        def sw():
            v = n()
            return [f'switch (L {v} = {e()}; {v}.v % 3) {{', 'case 0: {'] + s.block(list(vs), depth+1, loop) + ['break; }', 'case 1: {'] + s.block(list(vs), depth+1, loop) + ['}', 'default: {'] + s.block(list(vs), depth+1, loop) + ['} }']
        def got():
            c, l = n('n'), n('again')
            if r.random() < .5: return ['{', f'int {c} = 0;', f'{l}:;', '{'] + s.block(list(vs), depth+1, loop) + [f'if ({c}++ < 2) goto {l};', '}', '}']
            v = n()
            return ['{', f'int {c} = 0;', f'L {v}({c});', f'{l}:;', f'L {v}b = {e()};', f'if (++{c} < 3) goto {l};', '}']
        def gof():
            l = n('out')
            return ['{', '{'] + s.block(list(vs), depth+1, loop) + [f'if ({s.b(vs)}) goto {l};'] + s.block(list(vs), depth+1, loop) + ['}', f'{l}:;', '}']
        def tryc():
            v = n()
            c = r.choice([['} catch (int) { landed(); log(20, live); }'], ['} catch (int) { landed(); log(20, live); unwinding = 1; throw; }'], ['} catch (...) {', 'landed();', f'L {v} = mk(3);', '}']])
            return ['try {'] + s.block(list(vs), depth+1, loop) + c
        def jump():
            j = r.choice(['return;'] + (['break;', 'continue;'] if loop else []))
            return [f'if ({s.b(vs)}) {j}']
        return r.choice(simple + simple + [scope, forl, forl, ifs, sw, got, gof, tryc, jump, jump, rfor])()
    def block(s, vs, depth, loop):
        out = []
        for _ in range(s.r.randint(1, 4 if depth else 6)): out += s.stmt(vs, depth, loop)
        return out

def program(seed):
    r = random.Random(seed)
    g = Gen(r)
    nx = r.random() < .7
    pre = PRE.replace('NX', 'noexcept' if nx else '').replace('MAY', '' if nx else 'may();')
    body = g.block([], 0, False)
    return pre + 'void body() {\n' + '\n'.join(body) + '\n}\n' + '''int run() {
for (int k = 0; k < 60; ++k) {
boom = k; try { body(); } catch (int) { landed(); log(100, k); }
log(101, live);
}
return (h ^ h >> 7 ^ h >> 14 ^ h >> 21 ^ h >> 28) & 127;
}
'''

def compiles(p):
    return subprocess.run(['clang++', '-std=c++20', '-fsyntax-only', '-w', '-fexceptions', '-fcxx-exceptions', '--target=x86_64-pc-windows-msvc', '-xc++', '-'], input=p, text=True, capture_output=True)

if __name__ == '__main__':
    base, count = int(sys.argv[1]), int(sys.argv[2])
    def one(i):
        for t in range(20):
            p = program(base * 100000 + i * 100 + t)
            if compiles(p).returncode == 0: return p
    with ThreadPoolExecutor(4) as ex:
        for i, p in enumerate(ex.map(one, range(count))):
            if p: print(f'%% s{base}_{i}\n{p}')
