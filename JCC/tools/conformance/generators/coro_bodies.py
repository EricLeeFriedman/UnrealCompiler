# coro_bodies.py SEED COUNT: coroutines of every kind (functions, templates with packs, members of class templates, generic lambdas with
# captures, coroutines with an explicit object) whose bodies hold every kind of statement with co_await in it: conditions with
# initializers, loops over ranges and arrays, switches, structured bindings, local classes, try blocks, statics, if constexpr, folds
# and conditional operators. Every object made, moved or destroyed is printed. (coro.py has the kinds of promises and awaiters.)
import os, random, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import coro

PRE = coro.PRE + r'''
inline void* operator new(size_t, void* p) noexcept { return p; }
template<class T> struct Task {
    struct promise_type {
        union { T value; }; int error = 0; H waits;
        promise_type() {} ~promise_type() { if (state == 1) value.~T(); }
        int state = 0;
        Task get_return_object() { return Task{std::coroutine_handle<promise_type>::from_promise(*this)}; }
        std::suspend_always initial_suspend() noexcept { return {}; }
        struct Last { bool await_ready() noexcept { return false; } H await_suspend(std::coroutine_handle<promise_type> h) noexcept { H w = h.promise().waits; return w.p ? w : noop(); } void await_resume() noexcept {} };
        Last final_suspend() noexcept { return {}; }
        template<class U> void return_value(U&& u) { ::new (static_cast<void*>(&value)) T(static_cast<U&&>(u)); state = 1; }
        void unhandled_exception() { try { throw; } catch (int k) { error = k; } catch (const L& l) { error = l.v; } landed(); state = 2; }
    };
    std::coroutine_handle<promise_type> h;
    explicit Task(std::coroutine_handle<promise_type> g) : h(g) {} Task(Task&& o) : h(o.h) { o.h.p = nullptr; } ~Task() { if (h.p) h.destroy(); }
    bool await_ready() { return false; } H await_suspend(H w) { h.promise().waits = w; return h; }
    T await_resume() { if (h.promise().state == 2) { unwinding = 1; throw h.promise().error; } return static_cast<T&&>(h.promise().value); }
};
struct Next { int v; bool await_ready() const { return v % 3 == 0; } void await_suspend(H h) const { cur = h; } int await_resume() const { ev("n", v); return v; } };
struct Made { int v; bool await_ready() const { return false; } bool await_suspend(H h) const { if (v & 1) return false; cur = h; return true; } L await_resume() const { return L(v); } };
struct Bad { int v; bool await_ready() const { return false; } void await_suspend(H h) const { cur = h; } int await_resume() const { return v % 4 == 1 ? fail(v) : v; } };
template<class A, class B> struct Two { A a; B b; };
template<class A> struct Range { A d[3]; A* begin() { return d; } A* end() { return d + 3; } ~Range() { ev("r", 0); } };
template<int N> struct Num { static constexpr int v = N; };
template<class T> int drive(T t) { cur = t.h; int n = 0; cur.resume(); while (!t.h.done()) { if (++n > 400) { printf("many "); break; } H c = cur; c.resume(); }
    if (!t.h.done()) return -1; if (t.h.promise().state == 2) { printf("E%d ", t.h.promise().error); return -2; } return num(t.h.promise().value); }
'''


class Gen:
    def __init__(self, r, cxx23): self.r, self.n, self.made, self.cxx23 = r, 0, [], cxx23

    def name(self, k='x'):
        self.n += 1
        return k + str(self.n)

    # A number; `depth` more levels of others in it.
    def e(self, names, depth=1):
        r = self.r
        if depth <= 0: return r.choice(names + [str(r.randint(0, 9))] + names)
        a, b = lambda: self.e(names, depth - 1), lambda: self.e(names, depth - 1)
        return r.choice([
            lambda: '(co_await Next{%s})' % a(), lambda: '(co_await Next{%s})' % a(),
            lambda: '(co_await Made{%s}).v' % a(),
            lambda: '(co_await Bad{%s})' % a(),
            lambda: '(%s + %s * 2)' % (a(), b()),
            lambda: 'take(L(%s), co_await Next{%s}, co_await Made{%s})' % (a(), b(), a()),
            lambda: 'take2(co_await Next{%s}, L(%s), %s)' % (a(), b(), a()),
            lambda: '(%s > %d ? %s : co_await Next{%s})' % (a(), r.randint(1, 9), a(), b()),
            lambda: '(%s & 1 && co_await Next{%s} > 2 || %s)' % (a(), b(), a()),
            lambda: '(%s & 1 ? L(%s) : co_await Made{%s}).v' % (a(), b(), a()),
            lambda: '[&](auto k) { return k + %s; }(co_await Next{%s})' % (r.choice(names), a()),
            lambda: 'Two{co_await Next{%s}, L(%s)}.b.v' % (a(), b()),
            lambda: '(co_await %s)' % self.task(a(), names) if self.made else a(),
            lambda: 'num(co_await %s)' % self.task(a(), names) if self.made else b(),
        ])()

    def task(self, arg, names):
        return self.r.choice(self.made).replace('@', arg)

    def block(self, names, depth, loop=False):
        out, names = [], list(names)
        for _ in range(self.r.randint(1, 3)): out.append(self.s(names, depth, loop))
        return ' '.join(out)

    # A statement; what it declares for the rest of the block is added to `names`.
    def s(self, names, depth, loop):
        r = self.r
        e = lambda d=1, more=(): self.e(names + list(more), d)
        x, y, z = self.name(), self.name(), self.name()
        # (In C++23 what is made in a loop's range lasts as long as the loop. In a template, clang 20 forgets that of a braced one.)
        ranged = lambda: self.e(names, 0 if self.cxx23 else 1)
        blk = lambda more=(), l=loop: '{ ' + self.block(names + list(more), depth - 1, l) + ' }'

        def declare(text, *new):
            names.extend(new)
            return text
        flat = [
            lambda: (lambda t: declare(t, x))('int %s = %s;' % (x, e(2))),
            lambda: (lambda t: declare(t, x + '.v'))('L %s(%s);' % (x, e())),
            lambda: (lambda t: declare(t, x + '.v'))('L %s = co_await Made{%s};' % (x, e())),
            lambda: (lambda t: declare(t, x + '.v'))('%s %s = co_await Made{%s};' % (r.choice(['const L&', 'L&&', 'auto&&']), x, e())),
            lambda: (lambda t: declare(t, x, y + '.v'))('auto [%s, %s] = Two<int, L>{%s, co_await Made{%s}};' % (x, y, e(), e())),
            lambda: (lambda t: declare(t, x, y))('auto&& [%s, %s] = Two<int, int>{%s, %s};' % (x, y, e(), e())),
            lambda: (lambda t: declare(t, x, y))('int %sa[] = {%s, %s}; auto& [%s, %s] = %sa;' % (x, e(), e(), x, y, x)),
            lambda: (lambda t: declare(t, x + '[1].v'))('L %s[2] = {L(%s), co_await Made{%s}};' % (x, e(), e())),
            lambda: (lambda t: declare(t, x + '.g(2)'))('struct %s_ { int a; int b = a + 1; L c{b}; int g(int k) const { return a * k + c.v; } } %s{%s};' % (x, x, e())),
            lambda: (lambda t: declare(t, x + '()'))('auto %s = [%s = %s, l = co_await Made{%s}] { return %s + l.v; };' % (x, y, e(), e(), y)),
            lambda: 'acc += %s;' % e(2), lambda: 'acc = acc * 3 + %s;' % e(2), lambda: 'acc ^= co_await Next{%s};' % e(), lambda: 'rec.v += %s;' % e(2),
            lambda: 'static_cast<void>(co_await Made{%s});' % e(),
            lambda: 'if constexpr (sizeof(acc) == 4) acc += %s; else acc = co_await Next{%s};' % (e(2), e()),
            lambda: 'if (%s %% 5 == %d) co_return %s;' % (e(), r.randint(0, 4), self.result(e())),
        ]
        if loop: flat += [lambda: 'if (%s & 1) %s;' % (e(), r.choice(['break', 'continue']))]
        nested = [
            lambda: 'if (int %s = %s; %s > %d) %s else %s' % (x, e(), x, r.randint(1, 9), blk([x]), blk([x])),
            lambda: 'if (L %s = co_await Made{%s}; %s & 1) %s' % (x, e(), e(1, [x + '.v']), blk([x + '.v'])),
            lambda: 'for (int %s = 0; %s < 1 + (%s & 1); ++%s) %s' % (x, x, e(0), x, blk([x], True)),
            lambda: 'for (int %s = 3; int %s = co_await Next{%s}; --%s) %s' % (x, y, x, x, blk([y], False)),
            lambda: 'for (%s %s : {0 + %s, 0 + %s}) %s' % (r.choice(['int', 'auto', 'const auto&']), x, e(), e(), blk([x], True)),
            lambda: 'for (const L& %s : {L(%s), co_await Made{%s}}) %s' % (x, e(), e(), blk([x + '.v'], True)),
            lambda: 'for (%s %s : Range<L>{L(%s), L(2), L(%s)}) %s' % (r.choice(['L&', 'auto&&', 'L']), x, ranged(), ranged(), blk([x + '.v'], True)),
            lambda: 'for (auto& [%s, %s] : Range<Two<int, L>>{{{1, L(%s)}, {%s, L(3)}, {5, L(6)}}}) %s' % (x, y, ranged(), ranged(), blk([x, y + '.v'], True)),
            lambda: 'switch (int %s = %s; %s & 3) { case 0: %s break; case 1: %s [[fallthrough]]; default: acc += %s; }' % (x, e(), x, blk([x], False), blk([x], False), x),
            lambda: 'try %s catch (int %s) { landed(); acc += %s; }' % (blk(), x, x),
            lambda: 'try { L %s(%s); acc += co_await Bad{%s}; } catch (...) { landed(); acc += 7; }' % (x, e(), e(1, [x + '.v'])),
            lambda: 'try { if (%s & 1) { unwinding = 1; throw L(acc & 7); } %s } catch (const L& %s) { landed(); acc += %s.v; }' % (e(), self.block(names, depth - 1, loop), x, x),
            lambda: '{ int %s = 0; do { ++%s; %s } while (%s < 2 && co_await Next{%s} > 1); }' % (x, x, blk([x], False), x, e(0)),
            lambda: '{ L %s(%s); %s }' % (x, e(), self.block(names + [x + '.v'], depth - 1, loop)),
        ]
        return r.choice(flat if depth <= 0 or r.random() < .5 else nested)()

    def result(self, e): return 'L(%s)' % e if self.of_l else e

    def coroutine(self, k):
        r = self.r
        self.of_l = r.random() < .35
        self.n = 0
        T = 'L' if self.of_l else 'int'
        body = 'int acc = p; L rec(%d); ' % (100 + k)
        kind = r.randrange(8 if self.cxx23 else 7)
        names = ['p', 'acc', 'rec.v']
        first = {1: ['q.v'], 2: ['q.v'], 3: ['m.v'], 4: ['c', 'd.v'], 5: ['m.v', 'q'], 6: ['num(q)'], 7: ['self.m']}.get(kind, [])
        text = self.block(names + first, 2)
        if kind == 2:
            text += ' ' + r.choice(['acc += (0 + ... + num(a));', 'acc += (co_await Next{num(a)} + ...);', '(static_cast<void>(acc = acc * 2 + co_await Next{num(a)}), ...);', 'acc += [&](auto... b) { return (num(b) + ...); }(co_await Next{num(a)}...);'])
        end = ' co_return %s;' % r.choice([self.result('acc'), 'rec' if self.of_l else 'acc + rec.v'])
        body += text + end
        f = 'c%d' % k
        if kind == 0: d, call = 'static Task<%s> %s(int p) { %s }' % (T, f, body), '%s(@)' % f
        elif kind == 1: d, call = 'static Task<%s> %s(int p, L q) { %s }' % (T, f, body), '%s(@, L(%d))' % (f, r.randint(1, 9))
        elif kind == 2: d, call = 'template<class... A> Task<%s> %s(int p, L q, A... a) { %s }' % (T, f, body), '%s(@, L(4), 3, L(5))' % f
        elif kind == 3: d, call = 'template<class U> struct S%d { U m; Task<%s> go(int p) const { %s } }; static S%d<L> s%d{L(%d)};' % (k, T, body, k, k, r.randint(1, 9)), 's%d.go(@)' % k
        elif kind == 4: d, call = 'static auto %s = [c = %d, d = L(8)](auto p) -> Task<%s> { %s };' % (f, r.randint(1, 9), T, body), '%s(@)' % f
        elif kind == 5: d, call = 'template<class U> struct S%d { U m; template<class V> Task<%s> go(int p, V q) { %s } }; static S%d<L> s%d{L(%d)};' % (k, T, body, k, k, r.randint(1, 9)), "s%d.go(@, 3)" % k
        elif kind == 6: d, call = 'static Task<%s> %s(auto p, auto q = L(6)) { %s }' % (T, f, body), '%s(@, %s)' % (f, r.choice(['L(6)', '2', '5ll']))
        else: d, call = 'struct S%d { int m = 4; Task<%s> go(this auto self, int p) { %s } };' % (k, T, body), 'S%d{}.go(@)' % k
        return d, call, T


def program(r):
    cxx23 = r.random() < .3
    g = Gen(r, cxx23)
    pre = PRE.replace('template<class A, class B> struct Two', 'static int num(const L& l) { return l.v; } static int num(long long n) { return static_cast<int>(n); }\ntemplate<class A, class B> struct Two')
    decls, calls = [], []
    for k in range(r.randint(1, 3)):
        d, call, T = g.coroutine(k)
        decls.append(d)
        calls.append(call)
        if T == 'int': g.made.append(call)
    text = ('// C++23\n' if cxx23 else '') + pre + '\n'.join(decls) + '\nint run() {\n  live = 0;\n'
    for c in calls:
        for _ in range(2): text += '  printf("= %%d\\n", drive(%s));\n' % c.replace('@', str(r.randint(0, 9)))
    return text + '  printf("live %d\\n", live);\n  return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(program(random.Random(seed * 100003 + i)))
