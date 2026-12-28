# coro.py SEED COUNT: random coroutines, as cases: promise types with and without await_transform, constructors
# from the parameters, their own operator new, eager and lazy starts, symmetric transfer; awaiters by operator co_await, suspending or
# not; co_await and co_yield in arguments, conditions, loops, initializers and try blocks; tasks that wait for tasks, throw, or are
# destroyed half done. Every object made, moved or destroyed is printed.
import random, sys

PRE = r'''using size_t = decltype(sizeof 0);
extern "C" int printf(const char*, ...); extern "C" void* malloc(size_t); extern "C" void free(void*);
namespace std {
struct nothrow_t {}; extern const nothrow_t nothrow; const nothrow_t nothrow{};
template <class E> class initializer_list { const E* b; const E* e; public: initializer_list() : b(0), e(0) {} const E* begin() const { return b; } const E* end() const { return e; } size_t size() const { return e - b; } };
template <class R, class... A> struct coroutine_traits { using promise_type = typename R::promise_type; };
template <class P = void> struct coroutine_handle;
template <> struct coroutine_handle<void> { void* p = nullptr; static coroutine_handle from_address(void* a) noexcept { coroutine_handle h; h.p = a; return h; } void* address() const noexcept { return p; }
  void resume() const { __builtin_coro_resume(p); } bool done() const { return __builtin_coro_done(p); } void destroy() const { __builtin_coro_destroy(p); } };
template <class P> struct coroutine_handle { void* p = nullptr; static coroutine_handle from_promise(P& q) noexcept { coroutine_handle h; h.p = __builtin_coro_promise(&q, alignof(P), true); return h; }
  static coroutine_handle from_address(void* a) noexcept { coroutine_handle h; h.p = a; return h; } operator coroutine_handle<>() const noexcept { return coroutine_handle<>::from_address(p); }
  P& promise() const { return *static_cast<P*>(__builtin_coro_promise(p, alignof(P), false)); } void resume() const { __builtin_coro_resume(p); } bool done() const { return __builtin_coro_done(p); } void destroy() const { __builtin_coro_destroy(p); } };
struct suspend_always { bool await_ready() const noexcept { return false; } void await_suspend(coroutine_handle<>) const noexcept {} void await_resume() const noexcept {} };
struct suspend_never { bool await_ready() const noexcept { return true; } void await_suspend(coroutine_handle<>) const noexcept {} void await_resume() const noexcept {} };
}
using H = std::coroutine_handle<>;
static H noop() { return H::from_address(__builtin_coro_noop()); }
static H cur; static int unwinding; static unsigned un; static int live;
// (What is destroyed while an exception passes is added up: the order of temporaries is clang's own there.)
static void ev(const char* s, int a) { if (unwinding) un += (s[0] * 131 + a) * 2654435761u; else printf("%s%d ", s, a); }
static void landed() { unwinding = 0; printf("[%u] ", un); un = 0; }
struct L { int v; explicit L(int x) : v(x) { ++live; ev("c", v); } L(const L& o) : v(o.v + 1000) { ++live; ev("k", v); } L(L&& o) noexcept : v(o.v) { o.v = -1; ++live; ev("m", v); } ~L() { --live; ev("d", v); } L& operator=(const L& o) { v = o.v; ev("=", v); return *this; } };
static int fail(int k) { printf("throw%d ", k); unwinding = 1; throw k; }
static int take(const L& a, int b, const L& c) { ev("t", b); return a.v + b * 3 + c.v; }
static int take2(int a, L b, int c) { ev("u", a); return a * 5 + b.v + c; }
static int id(int x) { ev("i", x); return x; }
struct Pair { int a; L b; };
'''

class Gen:
    def __init__(s, seed): s.r = random.Random(seed); s.id = 0; s.out = []; s.aw = []; s.tasks = []; s.funcs = []
    def n(s): s.id += 1; return s.id
    def awaiter(s):
        r = s.r; k = len(s.aw); name = f"A{k}"; res = r.choice(["int", "int", "void", "L", "const L&"])
        ready = r.choice(["false", "true", "(v & 1) != 0", "false"]); sus = r.choice(["void", "void", "bool", "H", "tmpl"])
        body = {"void": "cur = h;", "bool": f"ev(\"s\", v); if (v % 3 == 0) return false; cur = h; return true;", "H": "ev(\"h\", v); if (v % 3 == 0) return h; cur = h; return noop();", "tmpl": "cur = h; ev(\"g\", v);"}[sus]
        head = "template <class P> void await_suspend(std::coroutine_handle<P> h)" if sus == "tmpl" else f"{sus} await_suspend(H h)"
        mem = r.random() < .5
        thr = f"if (v % 7 == {r.randrange(7)}) fail(v); " if r.random() < .3 else ""
        rb = {"int": "return v * 2;", "void": "", "L": "return L(v + 500);", "const L&": "return l;" if mem else "static L g(77); return g;"}[res]
        core = f"int v; {'L l{v + 100}; ' if mem else ''}explicit {{N}}(int x) : v(x) {{{{ {thr if r.random() < .4 else ''}}}}} bool await_ready() {{{{ ev(\"r\", v); return {ready}; }}}} {head} {{{{ {body} }}}} {res} await_resume() {{{{ ev(\"R\", v); {thr}{rb} }}}}"
        core = core.replace("{{", "{").replace("}}", "}")
        way = r.choice(["self", "self", "member", "free", "ref"])
        if way == "self": s.out.append(f"struct {name} {{ {core.replace('{N}', name)} }};")
        else:
            s.out.append(f"struct {name}I {{ {core.replace('{N}', name + 'I')} }};")
            if way == "member": s.out.append(f"struct {name} {{ L o; explicit {name}(int x) : o(x) {{}} {name}I operator co_await() && {{ return {name}I(o.v); }} {name}I operator co_await() & {{ return {name}I(o.v + 3); }} }};")
            elif way == "free": s.out.append(f"struct {name} {{ int v; explicit {name}(int x) : v(x) {{}} }}; static {name}I operator co_await(const {name}& a) {{ return {name}I(a.v); }}")
            else: s.out.append(f"struct {name} {{ {name}I i; explicit {name}(int x) : i(x) {{}} {name}I& operator co_await() {{ return i; }} }};")
        s.aw.append((name, res if way != "x" else res))
    def task(s):
        r = s.r; k = len(s.tasks); T = f"T{k}"; ret = r.choice(["int", "void", "L"]); lazy = r.random() < .65; yields = r.choice([None, "int", "L", "const L&"])
        p = []
        if r.random() < .5: p.append("L keep{%d};" % (900 + k))
        p.append("H cont; int err = 0;")
        if ret == "int": p.append("int val = 0; void return_value(int x) { ev(\"V\", x); val = x; } int get() { return val; }")
        elif ret == "L": p.append("L val{0}; " + r.choice(["void return_value(const L& x) { val = x; }", "template <class U> void return_value(U&& x) { val = static_cast<U&&>(x); }", "void return_value(L x) { val = x; }"]) + " int get() { return val.v; }")
        else: p.append("void return_void() noexcept { ev(\"V\", 0); } int get() { return 7; }")
        p.append(r.choice([f"{T} get_return_object() {{ return {T}{{std::coroutine_handle<promise_type>::from_promise(*this)}}; }}", f"struct Mid {{ promise_type* p; operator {T}() {{ ev(\"q\", {k}); return {T}{{std::coroutine_handle<promise_type>::from_promise(*p)}}; }} }}; Mid get_return_object() {{ return Mid{{this}}; }}"]))
        if lazy: p.append(r.choice(["std::suspend_always initial_suspend() noexcept { return {}; }", "struct Init { L l; bool await_ready() noexcept { return false; } void await_suspend(H) noexcept {} void await_resume() noexcept { ev(\"I\", l.v); } }; Init initial_suspend() { return Init{L(%d)}; }" % (800 + k)]))
        else: p.append(r.choice(["std::suspend_never initial_suspend() noexcept { return {}; }", "auto initial_suspend() { struct I { bool await_ready() { return false; } bool await_suspend(H) { ev(\"J\", 1); return false; } void await_resume() {} }; return I{}; }"]))
        p.append("struct Fin { bool await_ready() noexcept { return false; } H await_suspend(std::coroutine_handle<promise_type> h) noexcept { H c = h.promise().cont; return c.p ? c : noop(); } void await_resume() noexcept {} }; Fin final_suspend() noexcept { ev(\"F\", %d); return {}; }" % k)
        rethrow = lazy and r.random() < .3
        p.append("void unhandled_exception() { " + ("throw; }" if rethrow else "try { throw; } catch (int e) { landed(); err = e; } catch (const L& e) { landed(); err = e.v; } }"))
        if yields: x = "x" if yields == "int" else "x.v"; p.append("struct Y { int v; bool await_ready() { return v % 2 == 0; } void await_suspend(H h) { cur = h; } int await_resume() { return v + 1; } }; " + f"Y yield_value({yields} x) {{ ev(\"y\", {x}); return Y{{{x}}}; }}")
        if r.random() < .3: p.append(r.choice(["template <class A> A&& await_transform(A&& a) { ev(\"w\", 0); return static_cast<A&&>(a); }", "template <class A> decltype(auto) await_transform(A&& a) { ev(\"w\", 1); return static_cast<A&&>(a); } auto await_transform(int x) { struct N { int x; bool await_ready() { return true; } void await_suspend(H) {} int await_resume() { return x; } }; return N{x}; }"]))
        pc = r.random()
        if pc < .25: p.append("template <class... A> explicit promise_type(A&... a) { ev(\"P\", sizeof...(a)); }")
        elif pc < .4: p.append("promise_type() { ev(\"P\", 99); } promise_type(L& a, int& b) { ev(\"P\", a.v + b); b += 1; }")
        nw = r.random()
        if nw < .2: p.append("static void* operator new(size_t n) { printf(\"new \"); return malloc(n); } static void operator delete(void* q, size_t n) { ev(\"del\", 0); free(q); }")
        elif nw < .35: p.append("template <class... A> static void* operator new(size_t n, A&... a) { printf(\"new%%d \", (int)sizeof...(a)); return malloc(n); } static void operator delete(void* q) { ev(\"del\", 1); free(q); }".replace("%%", "%"))
        elif nw < .5: p.append(f"static void* operator new(size_t n) noexcept {{ static int c; if (++c % 3 == 0) {{ printf(\"nomem \"); return nullptr; }} return malloc(n); }} static void operator delete(void* q) {{ ev(\"del\", 2); free(q); }} static {T} get_return_object_on_allocation_failure() {{ return {T}{{}}; }}")
        p.append("~promise_type() { ev(\"D\", %d); }" % k)
        early = "int await_resume() { if (!h.p) return -5; if (!h.done()) return -6; if (int e = h.promise().err) { fail(e); } return h.promise().get(); }"
        aw = f"bool await_ready() {{ return !h.p || h.done(); }} H await_suspend(H c) {{ h.promise().cont = c; return h; }} {early}"
        if r.random() < .5: aw = f"struct W {{ std::coroutine_handle<promise_type> h; {aw} }}; W operator co_await() {{ return W{{h}}; }}"
        s.out.append(f"struct {T} {{ struct promise_type {{ {' '.join(p)} }}; std::coroutine_handle<promise_type> h; {T}() {{}} explicit {T}(std::coroutine_handle<promise_type> x) : h(x) {{}} {T}({T}&& o) noexcept : h(o.h) {{ o.h.p = nullptr; }} ~{T}() {{ if (h.p) h.destroy(); }} {aw} }};")
        s.tasks.append(dict(T=T, ret=ret, lazy=lazy, yields=yields, tr=any("await_transform(int" in x for x in p), l=pc))
    # an expression of type int, perhaps with co_await in it
    def e(s, c, d=0):
        r = s.r; k = r.random()
        if d > 2 or k < .15: return r.choice([str(r.randrange(1, 40)), "n", "x0", "p.v", "q"])
        if k < .45:
            a = r.choice(s.aw); w = f"co_await {a[0]}({r.choice([str(s.n()), s.e(c, d + 1)])})"
            return {"int": f"({w})", "void": f"(({w}), {s.n()})", "L": f"({w}).v", "const L&": f"({w}).v"}[a[1]]
        if k < .55 and c["yields"]: return "(co_yield %s)" % (s.e(c, d + 1) if c["yields"] == "int" else f"L({s.e(c, d + 1)})")
        if k < .67: return f"take(L({s.n()}), {s.e(c, d + 1)}, L({s.e(c, d + 1)}))"
        if k < .74: return f"take2({s.e(c, d + 1)}, L({s.n()}), {s.e(c, d + 1)})"
        if k < .80: return f"({s.e(c, d + 1)} > 20 ? {s.e(c, d + 1)} : L({s.e(c, d + 1)}).v)"
        if k < .84: return f"(int)({s.e(c, d + 1)} > 5 {r.choice(['&&', '||'])} {s.e(c, d + 1)} < 30)"
        if k < .87 and c["tr"]: return f"(co_await {s.e(c, d + 1)})"
        if k < .95 and c["callees"]: return f"(co_await {s.call(r.choice(c['callees']), c, d + 1)})"
        return f"({s.e(c, d + 1)} + id({s.e(c, d + 1)}))"
    def call(s, f, c, d=2): return f["how"].format(a=f"L({s.n()}), {s.e(c, d) if c else s.r.randrange(1, 9)}")
    def st(s, c, d=0):
        r = s.r; k = r.random(); b = lambda: " ".join(s.st(c, d + 1) for _ in range(r.randrange(1, 3))); i = s.n(); leave = d and r.random() < .2
        if d > 2 or k < .22: return f"L l{i}({s.e(c)}); x0 += l{i}.v;"
        if k < .36: return f"x0 = {s.e(c)};"
        if k < .42: return f"const L& r{i} = L({s.e(c)}); ev(\"b\", r{i}.v);"
        if k < .47: return f"Pair z{i}{{{s.e(c)}, L({s.e(c)})}}; auto& [a{i}, b{i}] = z{i}; x0 += a{i} + b{i}.v;"
        if k < .55: return f"if (int c{i} = {s.e(c)}; c{i} > 10) {{ {b()} }} else {{ {b()} }}"
        if k < .63: return f"for (int j{i} = 0; j{i} < {r.randrange(1, 4)}; ++j{i}) {{ {b()} {'if (x0 > 40) ' + r.choice(['break;', 'continue;']) if r.random() < .4 else ''} }}"
        if k < .67: return f"for (int j{i} = 0; j{i} < 2 && {s.e(c)} > 3; ++j{i}) {{ L w{i}({i}); {b()} }}"
        if k < .71: return f"switch ({s.e(c)} % 3) {{ case 0: {{ {b()} }} case 1: {{ {b()} break; }} default: {{ {b()} }} }}"
        if k < .75: return f"for (int j{i} : {{{s.e(c)}, {s.e(c)}}}) {{ {b()} x0 += j{i}; }}"
        if k < .85: return f"try {{ L t{i}({i}); {b()} }} catch ({r.choice(['int k', 'const L& k', '...'])}) {{ landed(); ev(\"C\", {i}); {'x0 += 3;' if r.random() < .7 else 'L in(5);'} }}"
        if k < .90: return f"if (x0 % 5 == {r.randrange(5)}) " + r.choice([f"fail({i});", f"{{ unwinding = 1; throw L({i}); }}"])
        if k < .94: return f"if (x0 % 3 == {r.randrange(3)}) {s.ret(c)}"
        return f"{{ {b()} }}"
    def ret(s, c): return {"int": f"co_return {s.e(c)};", "void": "co_return;", "L": s.r.choice([f"co_return L({s.e(c)});", "co_return p;"])}[c["ret"]]
    def func(s):
        r = s.r; t = r.choice(s.tasks); i = len(s.funcs); c = dict(t); c["callees"] = list(s.funcs); c["q"] = None
        kind = r.choice(["free", "free", "member", "static", "template", "lambda"])
        body = "int x0 = n; int q = 2; " + " ".join(s.st(c) for _ in range(r.randrange(2, 5))) + " " + (s.ret(c) if t["ret"] != "void" or r.random() < .3 else "co_await std::suspend_never{};")
        par = r.choice(["L p, int n", "L p, int n", "const L& p, int n", "L&& p, int n"]) if t["lazy"] is False else "L p, int n"
        if kind == "free": s.out.append(f"static {t['T']} f{i}({par}) {{ {body} }}"); how = f"f{i}({{a}})"
        elif kind == "template": s.out.append(f"template <class U> static {t['T']} f{i}({par}) {{ U u(4); {body} }}"); how = f"f{i}<L>({{a}})"
        elif kind == "lambda": s.out.append(f"static L c{i}(3{i}); static auto f{i} = [y = L(6{i})]({par}) -> {t['T']} {{ ev(\"z\", y.v); {body} }};"); how = f"f{i}({{a}})"
        else: s.out.append(f"struct S{i} {{ L m; {'static ' if kind == 'static' else ''}{t['T']} go({par}) {'const ' if kind == 'member' and r.random() < .5 else ''}{{ {'ev("M", m.v); ' if kind == 'member' else ''}{body} }} }}; static S{i} s{i}{{L(7{i})}};"); how = f"s{i}.go({{a}})" if kind == "member" else f"S{i}::go({{a}})"
        s.funcs.append(dict(t, how=how))
    def gen(s):
        r = s.r
        for _ in range(r.randrange(2, 5)): s.awaiter()
        for _ in range(r.randrange(1, 4)): s.task()
        for _ in range(r.randrange(1, 5)): s.func()
        run = []
        for f in s.funcs + [s.funcs[-1]]:
            m = r.choice([1, 2, 3, 40, 40, 40])
            run.append(f"try {{ cur = H(); {f['T']} t = {s.call(f, None)}; if (t.h.p) {{ if (!cur.p) cur = t.h; for (int i = 0; i < {m} && !t.h.done(); ++i) {{ printf(\"| \"); cur.resume(); }} if (t.h.done()) printf(\"done %d %d \", t.h.promise().err, t.h.promise().err ? 0 : t.h.promise().get()); }} }} catch (int k) {{ landed(); printf(\"out %d \", k); }} catch (const L& k) {{ landed(); printf(\"outL %d \", k.v); }} printf(\"live %d\\n\", live);")
        s.out.append("int run() { " + "\n ".join(run) + " return 0; }")
        return "\n".join(s.out) + "\n"

if __name__ == "__main__":
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    print(PRE, end="")
    for k in range(n): print(f"%% {seed}_{k}"); print(Gen(f"{seed}_{k}").gen(), end="")
