# flow.py SEED COUNT: random control flow around objects with destructors.
# The objects and expressions are life.py's; this adds conditions, loops, switch,
# jumps, throwing and catching by value, reference and base, function try blocks, returns of objects, if constexpr,
# destructors that throw (never while another exception passes), objects alive around a try, gotos out of handlers and
# throws halfway through arrays and braced lists.
import random, sys
from concurrent.futures import ThreadPoolExecutor
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import life as lf

MORE = r'''struct E { L t; E(int n) : t(n) {} virtual ~E() { log(30, t.v); } virtual int id() const { return 1; } };
struct F : E { L u; F(int n) : E(n), u(n + 1) {} ~F() { log(31, u.v); } int id() const override { return 2; } };
void raise(int k, const L& a) { if (k % 3 == 0) { unwinding = 1; throw E(a.v); } if (k % 3 == 1) { unwinding = 1; throw F(a.v + 1); } unwinding = 1; throw L(a.v + 2); }
struct Rng { L e[2]; L* begin() { log(32, e[0].v); return e; } L* end() { return e + 2; } Rng(int n) : e{L(n), L(n + 1)} {} ~Rng() { log(33, e[0].v); } };
Rng mkr(int n) { return Rng(n); }
struct Cd { L v; Cd(int n) : v(n) {} explicit operator bool() const { return v.v % 2; } operator int() const = delete; };
L early(int n, const L& a) { L x(n); if (n % 2) return x; { L y = a; if (n % 3 == 0) return y; if (n % 5 == 0) return L(y.v + x.v); } return a.v > 10 ? x : L(7); }
template <int N> int pick(const L& a) { if constexpr (N > 1) { L b = a; return pick<N - 2>(b) + b.v; } else if constexpr (N == 1) { if (L c = a; c) return c.v; else return L(c.v + 1).v; } else { for (L d(a.v); d.v < 40; d.v += 25) { if constexpr (N == 0) { L e = d; if (e.v % 2) continue; } } return 0; } }
struct Th { L t; Th(int n) : t(n) {} Th(const Th& o) : t(o.t) {} ~Th() noexcept(false) { log(44, t.v); if (!unwinding && t.v % 3 == 0) { unwinding = 1; throw 2; } } };
struct Hh { Th a; L b; Th c; };
struct Br { L x[3]; L y; };
Th mkt(int n) { return Th(n); }
struct Tb { L p; L q; Tb(int n) try : p(n), q(touch(L(n + 1))) { may(); } catch (...) { landed(); log(34, n); unwinding = 1; } ~Tb() { log(35, p.v); } };
'''

class Flow(lf.Gen):
    ret = 'return;'  # what leaves the function around
    def cond(s, vs):
        r = s.r; v = s.new()
        return r.choice([lambda: s.b(vs), lambda: f'L {v} = {s.e(vs)}', lambda: f'const L& {v} = {s.ref(vs)}', lambda: f'Cd {v} = Cd({s.num()})'])()
    def stmt(s, vs, depth, loop):
        r = s.r; n = s.new; e = lambda: s.e(vs)
        def base():
            return [l.replace('return;', s.ret) for l in lf.Gen.stmt(s, vs, depth, loop)]
        def blk(lp=loop, extra=()): return s.block(list(vs) + list(extra), depth + 1, lp)
        def jump():
            j = r.choice([s.ret, s.ret] + (['break;', 'continue;', 'break;', 'continue;'] if loop else []))
            return [r.choice([f'if ({s.b(vs)}) {j}', f'if (L {n()} = {e()}; {s.b(vs)}) {j}', f'if (Cd {n()} = Cd({s.num()})) {j}'])]
        def raises():
            return [r.choice([f'if ({s.b(vs)}) raise({s.num()}, {e()});', f'raise({s.num()}, {e()});', f'({s.b(vs)}) ? raise({s.num()}, {e()}) : void(touch({e()}));',
                              f'if (L {n()} = {e()}; {s.b(vs)}) throw E({s.num()});', f'Tb {n()}({s.num()});', f'(void)(touch({e()}) > 5 || (raise({s.num()}, {e()}), false));'])]
        def calls():
            v = n()
            return [r.choice([f'L {v} = early({s.num()}, {e()});', f'touch(early({s.num()}, {e()}));', f'log(36, pick<{r.randrange(4)}>({e()}));', f'log(37, early({s.num()}, {e()}).v + early({s.num()}, L(1)).v);' if False else f'{e()}, {e()}, {e()};',
                              f'log(38, ({s.b(vs)} && touch({e()}) > 3) || ({s.b(vs)} && touch({e()})));', f'log(39, ({s.b(vs)} ? ({e()}, {e()}) : {e()}).v);', f'const L& {v} = ({s.b(vs)} ? early({s.num()}, {e()}) : {e()});'])]
        def thr():
            v = n('t')
            return [r.choice([f'Th {v}({s.num()});', f'log(50, mkt({s.num()}).t.v);', f'const Th& {v} = mkt({s.num()});', f'Th {v} = mkt({e()}.v);',
                              f'Th {v}[3] = {{Th({s.num()}), mkt({s.num()}), Th({s.num()})}};', f'Hh {v}{{Th({s.num()}), {e()}, mkt({s.num()})}};',
                              f'log(51, (Th({s.num()}), {e()}).v);', f'if (Th {v}({s.num()}); {s.b(vs)}) {{ touch({v}.t); }}',
                              f'delete new Th({s.num()});', f'delete[] new Th[2]{{Th({s.num()}), Th({s.num()})}};', f'log(52, ({s.b(vs)} ? mkt({s.num()}) : mkt({s.num()})).t.v);',
                              f'for (Th {v}({s.num()}); touch({v}.t) < 60; {v}.t.v += 25) {{ Th {v}b({s.num()}); }}', f'Th {v} = Th({s.num()}), {v}b(Th({s.num()}).t.v);'])]
        def made():
            v = n('m')
            return [r.choice([f'L {v}[3] = {{{e()}, {e()}, {e()}}};', f'Br {v}{{{{{e()}, {e()}}}, {e()}}};', f'Br {v}[2] = {{{{{{{e()}}}, {e()}}}, {{{{{e()}, {e()}, {e()}}}}}}};',
                              f'delete[] new L[4]{{{e()}, {e()}}};', f'delete new Br{{{{{e()}}}, {e()}}};', f'const Br& {v} = Br{{{{{e()}, {e()}, {e()}}}, {e()}}};',
                              f'Hh {v}[2] = {{{{Th({s.num()}), {e()}, Th({s.num()})}}, {{Th({s.num()}), {e()}, Th({s.num()})}}}};', f'for (L {v} : {{{e()}, {e()}, {e()}}}) touch({v});'])]
        def around():
            a, t, o, x = n(), n('t'), n('out'), n()
            h = lambda: r.choice([f'goto {o};', f'if ({s.b(vs)}) goto {o};', s.ret, f'if ({s.b(vs)}) {s.ret}'] + (['break;', 'continue;', f'if ({s.b(vs)}) break;', f'if ({s.b(vs)}) continue;'] if loop else []) + ['throw;', 'log(53, 0);'])
            def handler(): 
                j = h()
                return ['landed();', f'L {n()} = {e()};'] + blk() + (['unwinding = 1; throw;'] if j == 'throw;' else [j])
            return ['{', f'L {a} = {e()};', r.choice([f'Th {t}({s.num()});', f'L {t} = {e()};']), '{', 'try {', r.choice([f'Th {x}({s.num()});', f'L {x} = {e()};'])] + blk() + r.choice([raises(), thr(), made()]) + ['} catch (int) {'] + handler() + ['} catch (const L& x) {'] + handler() + ['} catch (const E& x) {'] + handler() + ['}', '}', f'{o}:;', f'log(54, {a}.v);', '}']
        if depth >= 3: return r.choice([base, base, jump, raises, calls, thr, made])()
        def ifs():
            v = n()
            head = r.choice([f'if ({s.cond(vs)}) {{', f'if (L {v} = {e()}; {s.cond(vs + [v])}) {{', f'if ({s.e(vs)}; {s.b(vs)}) {{', f'if constexpr (sizeof(int) == 4) {{'])
            return [head] + blk() + r.choice([['}'], ['} else {'] + blk() + ['}'], [f'}} else if ({s.cond(vs)}) {{'] + blk() + ['}']])
        def loops():
            i = n('k'); v = n()
            head, tail = r.choice([
                (f'for (int {i} = 0; {i} < 3; ++{i}) {{', '}'),
                (f'for (L {v}({s.num()}); {v}.v < 60; {v}.v += 25) {{', '}'),
                (f'for (int {i} = 0; L {v} = mk({i} + {s.num()}); ++{i}) {{ if ({i} == 3) break;', '}'),
                (f'for (int {i} = 0; {i} < 2 && touch({e()}) >= 0; ++{i}, touch({e()})) {{', '}'),
                (f'for (int {i} = 0; Cd {v} = Cd({i} + 1); ++{i}) {{', '}'),
                (f'int {i} = 0; while (L {v} = mk(++{i})) {{ if ({i} > 3) break;', '}'),
                (f'int {i} = 0; while ({i}++ < 2 && {s.b(vs)}) {{', '}'),
                (f'int {i} = 0; do {{', f'}} while (++{i} < 2 && {s.b(vs)});'),
                (f'for (L& {v} : mkr({s.num()})) {{', '}'),
                (f'for (L {v} : mkr({s.num()}).e) {{', '}'),
                (f'for (const L& {v} : mkarr({s.num()}).e) {{', '}'),
                (f'for (auto {v} : {{{e()}, {e()}}}) {{', '}'),
                (f'for (Rng {i} = mkr({s.num()}); L& {v} : {i}) {{', '}'),
                (f'for (Rng {i}({s.num()}); auto&& {v} : mkr({i}.e[0].v)) {{', '}'),
            ])
            return ['{', head] + blk(True) + [tail, '}']
        def sw():
            v = n()
            head = r.choice([f'switch (L {v} = {e()}; {v}.v % 4) {{', f'switch (touch({e()}) % 4) {{', f'switch (L {v} = {e()}; {s.b(vs)} ? {v}.v % 4 : touch({e()}) % 4) {{'])
            def case(label):
                return [f'{label}: {{'] + blk() + [r.choice(['} break;', '} break;' if label == 'default' else '} [[fallthrough]];', '} break;'] + (['} continue;'] if loop else []))]
            return [head] + case('case 0') + case('case 1') + [f'case 2: {{ L {n()} = {e()}; if ({s.b(vs)}) break; }} [[fallthrough]];'] + case('default') + ['}']
        def got():
            c, l = n('n'), n('again')
            if r.random() < .4: return ['{', f'int {c} = 0;', f'{l}:;', '{', f'L {n()} = {e()};'] + blk() + [f'if ({c}++ < 2) goto {l};', '}', '}']
            v = n()
            if r.random() < .3: return ['{', f'int {c} = 0;', f'L {v}({s.num()});', f'{l}:;', f'L {v}b = {e()};', f'if (++{c} < 3) goto {l};', '}']
            return ['{', 'for (int i = 0; i < 2; ++i) {', f'L {v} = {e()};'] + blk(True) + [f'if ({s.b(vs)}) goto {l};', f'L {v}b = {e()};', '}', f'{l}:;', '}']
        def tryc():
            v = n()
            handlers = []
            for h in r.sample(['catch (F x) {', 'catch (const F& x) {', 'catch (E x) {', 'catch (E& x) {', 'catch (L x) {', 'catch (const L& x) {'], r.randint(1, 3)):
                if 'E' in h and any(k.startswith('catch (E') for k in handlers): continue
                handlers.append(h)
            handlers.sort(key=lambda h: 0 if 'F' in h else 1)
            out = ['try {'] + blk()
            for h in handlers:
                out += ['} ' + h, 'landed();', 'log(40, x.id());' if ('E' in h or 'F' in h) else 'log(41, x.v);'] + blk() + r.choice([[], [], ['unwinding = 1; throw;']])
            out += ['} catch (int) {', 'landed();', 'log(42, live);']
            if r.random() < .4: out += ['} catch (...) {', 'landed();'] + blk() + r.choice([[], ['unwinding = 1; throw;']])
            return out + ['}']
        def lam():
            f = n('f')
            was = s.ret; s.ret = f'return L({s.num()});'
            body = blk(False); s.ret = was
            return [f'auto {f} = [&](int w) -> L {{', f'L {n()} = {e()};', f'if (w > 1) return {e()};', '{'] + body + ['}', f'return L(w);', '};', f'log(43, {f}({r.randrange(3)}).v);']
        return r.choice([base, base, jump, jump, raises, calls, ifs, ifs, loops, loops, sw, got, tryc, lam, thr, thr, thr, made, made, around, around, around])()

def program(seed):
    r = random.Random(seed)
    g = Flow(r)
    nx = r.random() < .7
    pre = lf.PRE.replace('NX', 'noexcept' if nx else '').replace('MAY', '' if nx else 'may();') + MORE
    body = g.block([], 0, False)
    return pre + 'void body() {\n' + '\n'.join(body) + '\n}\n' + '''int run() {
for (int k = 0; k < 40; ++k) {
boom = k; try { body(); } catch (const E& x) { landed(); log(99, x.id()); } catch (const L& x) { landed(); log(98, x.v); } catch (int) { landed(); log(100, k); }
log(101, live);
}
return (h ^ h >> 7 ^ h >> 14 ^ h >> 21 ^ h >> 28) & 127;
}
'''

if __name__ == '__main__':
    base, count = int(sys.argv[1]), int(sys.argv[2])
    def one(i):
        for t in range(30):
            p = program(base * 100000 + i * 100 + t)
            if lf.compiles(p).returncode == 0: return p
    with ThreadPoolExecutor(4) as ex:
        for i, p in enumerate(ex.map(one, range(count))):
            if p: print(f'%% f{base}_{i}\n{p}')
