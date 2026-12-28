# life2.py SEED COUNT: life.py with the statements it lacks: exceptions that are class objects
# (caught by value, by reference, by base, rethrown), initializer_list constructors, returned locals,
# virtual destructors through a base, placement new and unions, parameters by value, overloaded operators,
# conversion functions, coroutines and structured bindings of arrays.
import random, sys
from concurrent.futures import ThreadPoolExecutor
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import life

MORE = r'''using handle_t = void*;
namespace std {
template <class P = void> struct coroutine_handle { void* f; static coroutine_handle from_address(void* a) { return {a}; } static coroutine_handle from_promise(P& p) { return {__builtin_coro_promise(&p, alignof(P), true)}; }
  P& promise() const { return *(P*)__builtin_coro_promise(f, alignof(P), false); } operator coroutine_handle<void>() const; void resume() { __builtin_coro_resume(f); } bool done() const { return __builtin_coro_done(f); } void destroy() { __builtin_coro_destroy(f); } };
template <> struct coroutine_handle<void> { void* f; static coroutine_handle from_address(void* a) { return {a}; } void resume() { __builtin_coro_resume(f); } };
template <class P> coroutine_handle<P>::operator coroutine_handle<void>() const { return {f}; }
template <class R, class... A> struct coroutine_traits { using promise_type = typename R::promise_type; };
struct suspend_always { bool await_ready() noexcept { return false; } void await_suspend(coroutine_handle<>) noexcept {} void await_resume() noexcept {} };
struct suspend_never { bool await_ready() noexcept { return true; } void await_suspend(coroutine_handle<>) noexcept {} void await_resume() noexcept {} };
}
void* operator new(size_t, void* p) noexcept { return p; }
struct X { L m; int k; X(int n) : m(n), k(n) {} virtual ~X() { log(21, k); } virtual int id() const { return 1; } };
struct Y : X { L n; Y(int q) : X(q), n(q + 1) {} ~Y() { log(22, k); } int id() const override { return 2; } };
struct IL { L s; int n; IL(std::initializer_list<L> l) : s(5), n(0) { for (const L& x : l) n += x.v; log(23, n); } IL(const IL& o) : s(o.s), n(o.n) {} ~IL() { log(24, n); } };
struct Conv { L c; Conv(int n) : c(n) {} Conv(const L& o) : c(o) {} operator L() const { return L(c.v + 2); } operator const L&() && = delete; };
struct Op { L o; Op(int n) : o(n) {} Op operator+(const Op& r) const { return Op(o.v + r.o.v); } Op& operator+=(Op r) { o.v += r.o.v; log(25, o.v); return *this; } Op operator++(int) { Op t = *this; ++o.v; return t; } };
union Un { L l; int i; Un() : i(0) {} ~Un() {} };
L byval(L a, L b) { log(26, a.v * 100 + b.v); return b; }
L nrvo(int n) { L a(n); if (n & 1) { L b(n + 1); log(27, b.v); return a; } return a; }
L two(int n) { L a(n), b(n + 1); if (n & 1) return a; return b; }
L thr(int n) { L a(n); if (n % 3 == 0) throw X(n); if (n % 3 == 1) throw Y(n); return a; }
struct Task { struct promise_type { L keep{3}; int got = 0; Task get_return_object() { return Task{std::coroutine_handle<promise_type>::from_promise(*this)}; } std::suspend_always initial_suspend() noexcept { return {}; } std::suspend_always final_suspend() noexcept { return {}; }
    std::suspend_always yield_value(const L& v) { got = v.v; log(28, v.v); return {}; } void return_value(int v) { got = v; log(29, v); } void unhandled_exception() { landed(); got = -1; log(30, 0); } };
  std::coroutine_handle<promise_type> h; Task(std::coroutine_handle<promise_type> x) : h(x) {} Task(Task&& o) noexcept : h(o.h) { o.h.f = nullptr; } ~Task() { if (h.f) h.destroy(); } int step() { if (!h.done()) h.resume(); return h.promise().got; } };
Task co(int n, L arg) { L a(n); co_yield a; { L b(arg.v + 1); co_yield L(b.v + 1); if (n & 1) co_return b.v; co_yield b; } co_return a.v; }
'''

class Gen2(life.Gen):
    def stmt(s, vs, depth, loop):
        r = s.r
        if r.random() < .55: return super().stmt(vs, depth, loop)
        e = lambda: s.e(vs); n = s.new; v = n('q'); num = s.num
        def il(): return [r.choice([f'IL {v}{{{e()}, {e()}}};', f'IL {v} = {{{e()}, {e()}, {e()}}};', f'log(31, IL{{{e()}}}.n);', f'IL {v} = IL{{{e()}, {e()}}};', f'IL {v}[2] = {{{{{e()}}}, {{{e()}, {e()}}}}};'])]
        def pv(): return [r.choice([f'L {v} = byval({e()}, {e()});', f'byval({e()}, byval({e()}, {e()}));', f'L {v} = nrvo({num()});', f'L {v} = two({num()});', f'log(32, byval(nrvo({num()}), {e()}).v);'])]
        def conv(): return [r.choice([f'L {v} = Conv({num()});', f'Conv {v} = {e()};', f'L {v} = {s.b(vs)} ? {e()} : L(Conv({num()}));', f'touch(Conv({e()}));', f'L {v} = static_cast<L>(Conv({e()}));'])]
        def op(): return [r.choice([f'log(33, (Op({num()}) + Op({num()}) + Op({num()})).o.v);', f'Op {v}({num()}); {v} += {v} + Op({num()}); log(34, {v}++.o.v);', f'Op {v}({num()}); {v} += {v}++; touch({v}.o);'])]
        def virt(): return [r.choice([f'X* {v} = new Y({num()}); log(35, {v}->id()); delete {v};', f'X* {v} = {s.b(vs)} ? new Y({num()}) : new X({num()}); delete {v};', f'log(36, static_cast<const X&>(Y({num()})).id());', f'const X& {v} = Y({num()}); log(37, {v}.id());', f'X {v} = Y({num()}); log(38, {v}.id());', f'X* {v} = new X[2]{{{num()}, {num()}}}; delete[] {v};'])]
        def place(): return [r.choice([f'alignas(L) unsigned char {v}[sizeof(L)]; L* {v}p = new ({v}) L({e()}); log(39, {v}p->v); {v}p->~L();',
                                       f'Un {v}; new (&{v}.l) L({e()}); log(40, {v}.l.v); {v}.l.~L();', f'alignas(Y) unsigned char {v}[sizeof(Y)]; X* {v}p = new ({v}) Y({num()}); {v}p->~X();'])]
        def thro():
            head = r.choice([f'thr({num()});', f'L {v}a = thr({e()}.v);', f'L {v}b({num()}); if ({s.b(vs)}) throw Y({num()});', f'Y {v}y({num()}); throw {v}y;', f'X {v}x({num()}); if ({s.b(vs)}) throw static_cast<X&&>({v}x);', f'throw L({num()});'])
            handlers = r.choice([['} catch (const X& x) {', 'landed();', 'log(41, x.id() * 100 + x.k);'], ['} catch (Y y) {', 'landed();', 'log(42, y.k);', '} catch (X x) {', 'landed();', 'log(43, x.k);'],
                                 ['} catch (X& x) {', 'landed();', f'L {v}h(x.k);', 'x.k += 1; log(44, x.id());'], ['} catch (...) {', 'landed();', f'try {{ throw; }} catch (const X& x) {{ landed(); log(45, x.k); }} catch (L l) {{ landed(); log(46, l.v); }} catch (int i) {{ landed(); log(47, i); unwinding = 1; throw; }}'],
                                 ['} catch (Y& y) {', 'landed();', 'log(48, y.k);', 'unwinding = 1;', 'throw;'], ['} catch (L l) {', 'landed();', 'log(49, l.v);']])
            return ['try {'] + s.block(list(vs), depth+1, loop) + [head] + handlers + ['}']
        def cor():
            c = [f'Task {v} = co({num()}, {e()});']
            c += [f'log(50, {v}.step());' for _ in range(r.randint(0, 5))]
            if r.random() < .4: c.append(f'Task {v}m = static_cast<Task&&>({v}); log(51, {v}m.step());')
            return c
        def abind(): return [r.choice([f'L {v}a[2] = {{{e()}, {e()}}}; auto [{v}x, {v}y] = {v}a; log(52, {v}x.v + {v}y.v);', f'auto [{v}x, {v}y, {v}z] = mkarr({num()}).e; touch({v}y);', f'auto&& [{v}x, {v}y, {v}z] = mkarr({num()}).e; touch({v}z);',
                                       f'auto [{v}s] = Op({num()}); touch({v}s);', f'for (auto [{v}x, {v}y] : {{A{{{e()}, {e()}}}, A{{{e()}}}}}) log(53, {v}x.v + {v}y.v);'])]
        pick = [il, pv, pv, conv, op, virt, place, cor, abind]
        if depth < 3: pick += [thro, thro, thro]
        return r.choice(pick)()

def program(seed):
    r = random.Random(seed)
    g = Gen2(r)
    nx = r.random() < .7
    pre = life.PRE.replace('NX', 'noexcept' if nx else '').replace('MAY', '' if nx else 'may();') + MORE
    body = g.block([], 0, False)
    return pre + 'void body() {\n' + '\n'.join(body) + '\n}\n' + '''int run() {
for (int k = 0; k < 60; ++k) {
boom = k; try { body(); } catch (int) { landed(); log(100, k); } catch (const X& x) { landed(); log(102, x.k); } catch (const L& l) { landed(); log(103, l.v); }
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
            c = life.compiles(p)
            if c.returncode == 0: return p
        print(c.stderr[:600], file=sys.stderr)
    with ThreadPoolExecutor(4) as ex:
        for i, p in enumerate(ex.map(one, range(count))):
            if p: print(f'%% s{base}_{i}\n{p}')
