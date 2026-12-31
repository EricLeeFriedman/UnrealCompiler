# mixed.py SEED COUNT: two files of one program, one compiled by clang and one by ours, linked both ways: a header declares
# what both share and each file defines some and calls the other's. Classes by value, virtual calls through second and virtual
# bases, pointers to members of each inheritance kind, exceptions caught by a base type in the other file, dynamic_cast and
# typeid, inline functions, variables and local statics that are made once, thread_local, lambdas in inline functions,
# coroutines and variadic calls.
import random, sys

PRE = '''typedef unsigned long long u64;
typedef __builtin_va_list va_list;
typedef float V4 __attribute__((__vector_size__(16)));
extern "C" int printf(const char*, ...);
namespace std { class type_info; }
'''

COROUTINE_PRE = '''namespace std {
template<class R, class... A> struct coroutine_traits { using promise_type = typename R::promise_type; };
template<class P = void> struct coroutine_handle {
    void* p = nullptr;
    static coroutine_handle from_address(void* a) noexcept { coroutine_handle h; h.p = a; return h; }
    static coroutine_handle from_promise(P& x) noexcept { coroutine_handle h; h.p = __builtin_coro_promise(&x, alignof(P), true); return h; }
    void* address() const noexcept { return p; }
    operator coroutine_handle<void>() const noexcept;
    void resume() const { __builtin_coro_resume(p); }
    void destroy() const { __builtin_coro_destroy(p); }
    bool done() const { return __builtin_coro_done(p); }
    P& promise() const { return *static_cast<P*>(__builtin_coro_promise(p, alignof(P), false)); }
};
template<> struct coroutine_handle<void> {
    void* p = nullptr;
    static coroutine_handle from_address(void* a) noexcept { coroutine_handle h; h.p = a; return h; }
    void* address() const noexcept { return p; }
    void resume() const { __builtin_coro_resume(p); }
    void destroy() const { __builtin_coro_destroy(p); }
    bool done() const { return __builtin_coro_done(p); }
};
template<class P> coroutine_handle<P>::operator coroutine_handle<void>() const noexcept { return coroutine_handle<void>::from_address(p); }
struct suspend_always { bool await_ready() const noexcept { return false; } void await_suspend(coroutine_handle<>) const noexcept {} void await_resume() const noexcept {} };
}
'''


class Case:
    def __init__(self, r):
        self.r = r
        self.common = []
        self.a = []
        self.b = []
        self.main = []
        self.coroutine = False


def values(c, k):
    """A class passed and returned by value, both ways."""
    r = c.r
    n = f'V{k}'
    members, fill, total = [], [], []
    size = 0
    for i in range(r.randint(1, 5)):
        kind = r.choice(['char', 'short', 'int', 'long long', 'float', 'double', 'char', 'int', 'float', 'V4'] if r.random() < .15 else
                        ['char', 'short', 'int', 'long long', 'float', 'double'])
        arr = r.choice([0, 0, 0, 2, 3])
        al = 'alignas(16) ' if r.random() < .05 else ('alignas(32) ' if r.random() < .03 else '')
        members.append(f'{al}{kind} m{i}{f"[{arr}]" if arr else ""};')
        for x in ([f'm{i}[{j}]' for j in range(arr)] if arr else [f'm{i}']):
            if kind == 'V4':
                fill.append(f'v.{x} = V4{{(float)s, 2, (float){len(fill)}, 4}};')
                total.append(f'h = h * 31 + (u64)(v.{x}[0] + v.{x}[1] * 3 + v.{x}[2] * 5);')
            else:
                fill.append(f'v.{x} = ({kind})(s * {r.randint(3, 99)} + {len(fill)});')
                total.append(f'h = h * 31 + (u64)v.{x};')
    special = []
    flavor = r.choice(['pod', 'pod', 'ctor', 'copy', 'dtor', 'move', 'default', 'private', 'base', 'empty'])
    if flavor == 'ctor':
        special.append(f'{n}() {{}}')
    elif flavor == 'copy':
        special.append(f'{n}() {{}} {n}(const {n}& o) {{ __builtin_memcpy(this, &o, sizeof(o)); }}')
    elif flavor == 'dtor':
        special.append(f'~{n}() {{ printf("~{n} "); }}')
    elif flavor == 'move':
        special.append(f'{n}() = default; {n}({n}&&) = default; {n}(const {n}&) = default;')
    elif flavor == 'default':
        special.append(f'{n}() = default; {n}(const {n}&) = default; {n}& operator=(const {n}&) = default;')
    base = ''
    if flavor == 'private':
        members.append('private: int hidden_ = 3;')
    if flavor == 'base':
        c.common.append(f'struct B{k} {{ {r.choice(["char", "int", "float", "double", "short"])} b = 1; }};')
        base = f' : B{k}'
        total.append('h = h * 31 + (u64)v.b;')
    if flavor == 'empty':
        c.common.append(f'struct E{k} {{}};')
        base = f' : E{k}'
    c.common.append(f'struct {n}{base} {{ {" ".join(special)} {" ".join(members)} }};')
    c.common.append(f'inline void fill(V{k}& v, unsigned s) {{ {" ".join(fill)} }}')
    c.common.append(f'inline u64 sum(const V{k}& v) {{ u64 h = 1; {" ".join(total)} return h; }}')
    side = r.choice(['a', 'b'])
    other = 'b' if side == 'a' else 'a'
    first, second = getattr(c, side), getattr(c, other)
    c.common.append(f'{n} pass{k}(int x, {n} v, double d, {n} w, int y);')
    c.common.append(f'{n} (*way{k}())(int, {n}, double, {n}, int);')
    c.common.append(f'{n} back{k}(unsigned s);')
    c.common.append(f'struct Call{k} {{ int q = 7; {n} take({n} v, float f); virtual {n} over({n} v, long long z); static {n} stat({n} v); }};')
    first.append(f'{n} pass{k}(int x, {n} v, double d, {n} w, int y) {{ printf("p{k} %d %d %d %llu %llu\\n", x, y, (int)d, sum(v), sum(w)); fill(v, x + y); return v; }}')
    first.append(f'{n} back{k}(unsigned s) {{ {n} v; fill(v, s); return v; }}')
    first.append(f'{n} Call{k}::take({n} v, float f) {{ fill(v, q + (int)f + (int)(sum(v) % 50)); return v; }}')
    first.append(f'{n} Call{k}::over({n} v, long long z) {{ fill(v, q * 2 + (int)z + (int)(sum(v) % 50)); return v; }}')
    first.append(f'{n} Call{k}::stat({n} v) {{ fill(v, (unsigned)(sum(v) % 90)); return v; }}')
    second.append(f'{n} (*way{k}())(int, {n}, double, {n}, int) {{ return &pass{k}; }}')
    body = (f'{{ {n} v; fill(v, {k + 2}); {n} w; fill(w, {k + 9}); {n} z = pass{k}(1, v, 2.5, w, 3); printf("z %llu %llu %llu\\n", sum(z), sum(v), sum(w)); '
            f'{n} z2 = way{k}()(4, z, 1.0, v, 5); {n} m = back{k}(21); Call{k} cl; printf("v %llu %llu %llu %llu %llu\\n", sum(z2), sum(m), sum(cl.take(m, 2.0f)), sum(cl.over(z, 9)), sum(Call{k}::stat(w))); '
            f'{n} (Call{k}::*pm)({n}, float) = &Call{k}::take; {n} (Call{k}::*po)({n}, long long) = &Call{k}::over; printf("pm %llu %llu\\n", sum((cl.*pm)(z2, 1.0f)), sum((cl.*po)(m, 2))); }}')
    c.main.append(body)


def variadic(c, k):
    r = c.r
    side = r.choice(['a', 'b'])
    first = getattr(c, side)
    linkage = r.choice(['extern "C" ', ''])
    c.common.append(f'struct P{k} {{ {r.choice(["int x; int y;", "char x; char y; char z;", "double x; int y;", "float x; float y;", "short x; short y; short z; short w;", "long long x; long long y; long long z;"])} }};')
    kinds = [r.choice(['int', 'double', 'ull', 'ptr', 'pod']) for _ in range(r.randint(2, 9))]
    takes, gives = [], []
    for i, kind in enumerate(kinds):
        if kind == 'int':
            takes.append('h = h * 31 + va(ap, int);')
            gives.append(r.choice([str(r.randint(-99, 99)), "'x'", '(short)7', 'true']))
        elif kind == 'double':
            takes.append('h = h * 31 + (u64)va(ap, double);')
            gives.append(r.choice(['2.5', '9.5f', '100.0']))
        elif kind == 'ull':
            takes.append('h = h * 31 + va(ap, u64);')
            gives.append(r.choice(['123456789012345ull', '5ull']))
        elif kind == 'ptr':
            takes.append('h = h * 31 + *va(ap, const char*);')
            gives.append(r.choice(['"q"', '"zz"']))
        else:
            takes.append(f'{{ P{k} p = va(ap, P{k}); h = h * 31 + (u64)p.x + (u64)p.y * 7; }}')
            gives.append(f'P{k}{{{r.randint(1, 9)}, {r.randint(1, 9)}}}')
    c.common.append(f'{linkage}u64 var{k}(int count, ...);')
    first.append(f'#define va(a, t) __builtin_va_arg(a, t)\n{linkage}u64 var{k}(int count, ...) {{ va_list ap; __builtin_va_start(ap, count); u64 h = count; {" ".join(takes)} __builtin_va_end(ap); return h; }}\n#undef va')
    c.main.append(f'printf("var{k} %llu\\n", var{k}({len(kinds)}, {", ".join(gives)}));')


def member_pointers(c, k):
    r = c.r
    side = r.choice(['a', 'b'])
    first = getattr(c, side)
    c.common.append(f'''struct S{k} {{ int s = 1; int fs(int x) {{ return s + x; }} virtual int vs(int x) {{ return s * x; }} }};
struct T{k} {{ int t = 2; int ft(int x) {{ return t + x * 3; }} virtual int vt(int x) {{ return t * x + 1; }} }};
struct M{k} : S{k}, T{k} {{ int m = 3; int fm(int x) {{ return m + x * 5; }} int vt(int x) override; }};
struct U{k} : virtual T{k} {{ int u = 4; int fu(int x) {{ return u + x * 7; }} }};
struct W{k} : U{k}, S{k} {{ int w = 5; int fw(int x) {{ return w + t + x * 11; }} int vt(int x) override; }};
struct X{k};
int X{k}::* data_x{k}(int);
int (X{k}::* fun_x{k}(int))(int);
int call_x{k}(X{k}* p, int X{k}::* d, int (X{k}::* f)(int));
X{k}* make_x{k}();
''')
    other = 'b' if side == 'a' else 'a'
    second = getattr(c, other)
    bases = r.choice(['S', 'S, T'])
    heads = {'S': f'S{k}', 'S, T': f'S{k}, T{k}'}[bases]
    # (A file that sees the definition and one that does not must take the same model: the keyword says it to both.)
    keyword = '__single_inheritance ' if bases == 'S' else '__multiple_inheritance '
    c.common[-1] = c.common[-1].replace(f'struct X{k};', f'struct {keyword}X{k};')
    first.append(f'struct X{k} : {heads} {{ int xa = 6; int xb = 7; int gx(int v) {{ return xa * v + xb; }} }};\nX{k}* make_x{k}() {{ static X{k} x; return &x; }}\n'
                 f'int X{k}::* data_x{k}(int i) {{ return i == 0 ? nullptr : i == 1 ? &X{k}::xa : &X{k}::xb; }}\n'
                 f'int (X{k}::* fun_x{k}(int i))(int) {{ return i == 0 ? nullptr : &X{k}::gx; }}\n'
                 f'int call_x{k}(X{k}* p, int X{k}::* d, int (X{k}::* f)(int)) {{ return (d ? p->*d : -1) * 1000 + (f ? (p->*f)(3) : -2); }}')
    second.append(f'int test_x{k}() {{ X{k}* p = make_x{k}(); int h = 0; for (int i = 0; i < 3; ++i) h = h * 131 + call_x{k}(p, data_x{k}(i), fun_x{k}(i ? 1 : 0)); return h; }}')
    c.common.append(f'int test_x{k}();')
    c.a.append(f'int M{k}::vt(int x) {{ return m * x + t; }}')
    c.b.append(f'int W{k}::vt(int x) {{ return w * x + t + u; }}')
    for owner, fields, funcs in (('S', ['s'], ['fs', 'vs']), ('M', ['s', 't', 'm'], ['fs', 'ft', 'fm', 'vs', 'vt']),
                                 ('U', ['u'], ['fu']), ('W', ['w', 'u', 's'], ['fw', 'fu', 'fs', 'vs', 'vt'])):
        O = f'{owner}{k}'
        c.common.append(f'int {O}::* d_{O}(int i);\nint ({O}::* f_{O}(int i))(int);\nint use_{O}({O}& o, int {O}::* d, int ({O}::* f)(int));')
        where = r.choice([c.a, c.b])
        user = r.choice([c.a, c.b])
        where.append(f'int {O}::* d_{O}(int i) {{ switch (i) {{ ' + ' '.join(f'case {j}: return &{O}::{x};' for j, x in enumerate(fields)) + ' default: return nullptr; } }')
        where.append(f'int ({O}::* f_{O}(int i))(int) {{ switch (i) {{ ' + ' '.join(f'case {j}: return &{O}::{x};' for j, x in enumerate(funcs)) + ' default: return nullptr; } }')
        user.append(f'int use_{O}({O}& o, int {O}::* d, int ({O}::* f)(int)) {{ return (d ? o.*d : -1) * 1000 + (f ? (o.*f)(4) : -2) + (d == d_{O}(0)) * 7 + (f == f_{O}(0)) * 13 + (f != nullptr); }}')
        c.main.append(f'{{ {O} o; for (int i = 0; i <= {max(len(fields), len(funcs))}; ++i) printf("{O} %d %d %d\\n", use_{O}(o, d_{O}(i), f_{O}(i)), d_{O}(i) == d_{O}(i + 1), f_{O}(i) == f_{O}(0)); }}')
    c.main.append(f'printf("x %d\\n", test_x{k}());')


def hierarchy(c, k):
    """Virtual calls, dynamic_cast and typeid across the files."""
    r = c.r
    n = r.randint(3, 6)
    classes = []
    for i in range(n):
        bases = []
        if i:
            for b in r.sample(range(i), r.randint(1, min(i, 2))):
                bases.append((b, r.random() < .35))
        anc = {}
        bad = False
        kept = []
        for b, v in bases:
            theirs = dict(classes[b][1])
            theirs[b] = v
            if any(x in anc and not (anc[x] and theirs[x]) for x in theirs):
                bad = True
                continue
            anc.update({x: anc.get(x, True) and theirs[x] for x in theirs})
            kept.append((b, v))
        classes.append((kept, anc))
    names = [f'H{k}_{i}' for i in range(n)]
    for i, (bases, anc) in enumerate(classes):
        head = ', '.join(('virtual ' if v else '') + names[b] for b, v in bases)
        members = [f'int h{i} = {i + 3};', f'virtual int who{i}() const;', f'virtual ~{names[i]}();', f'virtual int all(int x) const;']
        if bases and r.random() < .4:
            members.append(f'virtual {names[bases[0][0]]}* me{i}();')
        c.common.append(f'struct {names[i]}{" : " + head if head else ""} {{ {" ".join(members)} }};')
        where = r.choice([c.a, c.b])
        where.append(f'int {names[i]}::who{i}() const {{ return {i * 10} + h{i}; }}')
        where.append(f'{names[i]}::~{names[i]}() {{ printf("~{i} "); }}')
        where.append(f'int {names[i]}::all(int x) const {{ return x * {i + 2} + h{i}; }}')
        if any(m.startswith('virtual ' + names[bases[0][0]] if bases else '#') for m in members):
            where.append(f'{names[bases[0][0]]}* {names[i]}::me{i}() {{ return this; }}')
    side = r.choice(['a', 'b'])
    maker = getattr(c, side)
    user = getattr(c, 'b' if side == 'a' else 'a')

    def unambiguous(d, b):
        if d == b:
            return True
        paths = []

        def walk(x, path, virt):
            if x == b:
                paths.append(virt)
                return
            for y, v in classes[x][0]:
                walk(y, path + [y], virt or v)
        walk(d, [], False)
        return len(paths) == 1 or (b in classes[d][1] and classes[d][1][b])

    for i in range(n):
        for b in range(n):
            if b != i and b in classes[i][1] and unambiguous(i, b):
                pass
    supers = {i: [b for b in classes[i][1] if unambiguous(i, b)] + [i] for i in range(n)}
    for j in range(n):
        c.common.append(f'{names[j]}* make{k}_{j}(int which);')
        cases = [f'case {i}: return new {names[i]};' for i in range(n) if j in supers[i]]
        maker.append(f'{names[j]}* make{k}_{j}(int which) {{ switch (which) {{ {" ".join(cases)} default: return nullptr; }} }}')
    lines = []
    for j in range(n):
        have = [i for i in range(n) if j in supers[i]]
        i = r.choice(have)
        casts = []
        for t in range(n):
            casts.append(f'{{ {names[t]}* q = dynamic_cast<{names[t]}*>(p); printf(" %d", q ? q->who{t}() + q->all(2) : -1); }}')
        lines.append(f'{{ {names[j]}* p = make{k}_{j}({i}); printf("d{j} %d %d", p->who{j}(), p->all(5)); {" ".join(casts)} '
                     f'void* w = dynamic_cast<void*>(p); printf(" %d %d %d\\n", (int)((char*)p - (char*)w), &typeid(*p) == &typeid({names[i]}), &typeid(*p) == &typeid({names[j]})); '
                     f'delete p; printf("\\n"); }}')
    user.append(f'void walk{k}() {{ {" ".join(lines)} }}')
    c.common.append(f'void walk{k}();')
    c.main.append(f'walk{k}();')


def exceptions(c, k):
    r = c.r
    c.common.append(f'''struct Eb{k} {{ int code = 1; Eb{k}() = default; Eb{k}(int c) : code(c) {{}} Eb{k}(const Eb{k}& o) : code(o.code + 100) {{}} virtual ~Eb{k}() {{}} virtual int id() const {{ return code; }} }};
struct Ec{k} {{ int other = 2; }};
struct Ed{k} : {r.choice(["", "virtual "])}Eb{k} {{ Ed{k}(int c) : Eb{k}(c) {{}} int id() const override {{ return code * 2; }} }};
struct Ee{k} : Ec{k}, Ed{k} {{ Ee{k}(int c) : {f"Eb{k}(c), " if False else ""}Ed{k}(c) {{}} int id() const override {{ return code * 3; }} }};
struct G{k} {{ int n; G{k}(int n) : n(n) {{ printf("+%d ", n); }} ~G{k}() {{ printf("-%d ", n); }} }};
enum class En{k} {{ a, b }};
void raise{k}(int what);
''')
    virtual = 'virtual Eb' in c.common[-1]
    if virtual:
        c.common[-1] = c.common[-1].replace(f'Ed{k}(int c) : Eb{k}(c) {{}}', f'Ed{k}(int c) : Eb{k}(c) {{}}').replace(f'Ee{k}(int c) : Ed{k}(c) {{}}', f'Ee{k}(int c) : Eb{k}(c), Ed{k}(c) {{}}')
    thrower = r.choice(['a', 'b'])
    catcher = 'b' if thrower == 'a' else 'a'
    getattr(c, thrower).append(f'void raise{k}(int what) {{ G{k} g(what); switch (what) {{ case 0: throw Eb{k}(5); case 1: throw Ed{k}(6); case 2: {{ Ee{k} e(7); throw e; }} case 3: throw {r.choice(["42", "3.5", "\"str\"", f"En{k}::b"])}; '
                               f'case 4: {{ static Ed{k} d(8); throw &d; }} case 5: throw Ec{k}(); case 6: try {{ raise{k}(1); }} catch (Eb{k}& e) {{ printf("in %d ", e.id()); e.code += 1; throw; }} default: return; }} }}')
    handlers = [f'catch (Ec{k}& e) {{ printf("c %d", e.other); }}', f'catch (Ed{k} e) {{ printf("dv %d", e.id()); }}', f'catch (const Eb{k}& e) {{ printf("b %d", e.id()); }}',
                f'catch (int e) {{ printf("i %d", e); }}', f'catch (double e) {{ printf("f %d", (int)(e * 2)); }}', f'catch (const char* e) {{ printf("s %s", e); }}', f'catch (En{k} e) {{ printf("en %d", (int)e); }}',
                f'catch (Eb{k}* e) {{ printf("p %d", e->id()); }}']
    for i in range(2):
        r.shuffle(handlers)
        # (A handler for a base before one for a class derived from it is only warned of.)
        getattr(c, catcher).append(f'void catch{k}_{i}() {{ for (int w = 0; w < 8; ++w) {{ G{k} g(20 + w); try {{ G{k} inner(40 + w); raise{k}(w); printf("none"); }} {" ".join(handlers)} catch (...) {{ printf("other"); }} printf("\\n"); }} }}')
        c.common.append(f'void catch{k}_{i}();')
        c.main.append(f'catch{k}_{i}();')


def inline_things(c, k):
    r = c.r
    c.common.append(f'''struct N{k} {{ int n; N{k}(int n) : n(n) {{ printf("N{k}({"%d"}) ", n); }} }};
inline int made{k}(int x) {{ printf("made{k} "); return x; }}
inline int iv{k} = made{k}({r.randint(1, 50)});
inline N{k} in{k}{{{r.randint(1, 50)}}};
template<class T> struct St{k} {{ static inline int count = made{k}(3); static T value; static int bump() {{ static int local = made{k}(10); return ++local + ++count; }} }};
template<class T> T St{k}<T>::value = T(made{k}(4));
template<class T> inline int tv{k} = sizeof(T) + made{k}(1);
inline int& counter{k}() {{ static int n = made{k}(100); return n; }}
inline N{k}& object{k}() {{ static N{k} o(made{k}(9)); return o; }}
inline auto lambda{k}() {{ return [](int x) {{ return x * 100; }}; }}
inline auto lambda2_{k}(int base) {{ static int shared = made{k}(base); return [base](int x) {{ return ++shared + x + base; }}; }}
inline int with_default{k}(int (*f)(int) = [](int v) {{ return v + 7; }}) {{ return f(1); }}
inline int generic{k}(int x) {{ auto g = [](auto v) {{ return (int)sizeof(v) * 10 + (int)v; }}; return g(x) + g((char)x) * 1000; }}
thread_local inline int tl{k} = {r.randint(1, 9)};
inline int tls{k}() {{ static thread_local int s = made{k}(30); return ++s + ++tl{k}; }}
struct Ss{k} {{ static inline N{k} one{{2}}; static inline thread_local int per = 5; static constexpr int arr[3] = {{4, 5, 6}}; static inline const char* text = "t{k}"; }};
inline const int* place{k}() {{ return Ss{k}::arr; }}
extern int plain{k};
extern thread_local int extern_tl{k};
extern const int cv{k};
''')
    # (No static inside a lambda's body: its name is the lambda's, which we write as cl.exe does and clang otherwise.)
    owner = r.choice(['a', 'b'])
    getattr(c, owner).append(f'int plain{k} = made{k}(77);\nthread_local int extern_tl{k} = 12;\nextern const int cv{k} = 31;')
    for side in ('a', 'b'):
        T = r.choice(['int', 'long long'])
        getattr(c, side).append(f'u64 in_{side}{k}() {{ u64 h = iv{k} + in{k}.n * 3; iv{k}++; h = h * 31 + St{k}<int>::bump() + St{k}<{T}>::count; h = h * 31 + (u64)St{k}<int>::value++ + tv{k}<int> + tv{k}<{T}>; '
                                f'h = h * 31 + ++counter{k}() + ++object{k}().n; h = h * 31 + lambda{k}()(1) + lambda2_{k}(5)(2) + with_default{k}() + generic{k}(3); '
                                f'h = h * 31 + tls{k}() + ++Ss{k}::per + Ss{k}::one.n++ + place{k}()[1] + Ss{k}::text[1] + ++plain{k} + ++extern_tl{k} + cv{k}; return h; }}')
        c.common.append(f'u64 in_{side}{k}();')
    c.common.append(f'const void* where{k}(int i);')
    getattr(c, owner).append(f'const void* where{k}(int i) {{ switch (i) {{ case 0: return &iv{k}; case 1: return &in{k}; case 2: return &St{k}<int>::count; case 3: return &counter{k}(); case 4: return &tl{k}; case 5: return place{k}(); case 6: return (const void*)&made{k}; case 7: return &Ss{k}::per; default: return &tv{k}<int>; }} }}')
    other = 'b' if owner == 'a' else 'a'
    getattr(c, other).append(f'int same{k}() {{ const void* mine[] = {{&iv{k}, &in{k}, &St{k}<int>::count, &counter{k}(), &tl{k}, place{k}(), (const void*)&made{k}, &Ss{k}::per, &tv{k}<int>}}; int h = 0; for (int i = 0; i < 9; ++i) h = h * 2 + (mine[i] == where{k}(i)); return h; }}')
    c.common.append(f'int same{k}();')
    c.main.append(f'for (int i = 0; i < 3; ++i) printf("in{k} %llu %llu\\n", in_a{k}(), in_b{k}()); printf("same %d\\n", same{k}());')


def static_order(c, k):
    r = c.r
    for side in ('a', 'b'):
        lines = [f'struct O{side}{k} {{ int v; O{side}{k}(int v) : v(v) {{ printf("+{side}{k}:%d ", v); }} ~O{side}{k}() {{ printf("-{side}{k}:%d ", v); }} }};']
        prev = None
        for i in range(r.randint(1, 4)):
            init = f'{prev}.v + {i}' if prev else str(r.randint(1, 9))
            lines.append(f'static O{side}{k} o{side}{k}_{i}({init});')
            prev = f'o{side}{k}_{i}'
        c.common.append(f'int top_{side}{k}();')
        lines.append(f'int top_{side}{k}() {{ return {prev}.v; }}')
        getattr(c, side).extend(lines)
    c.main.append(f'printf("top %d %d\\n", top_a{k}(), top_b{k}());')


def coroutine(c, k):
    r = c.r
    c.coroutine = True
    c.common.append(f'''struct Gen{k} {{
    struct promise_type {{ int value = 0; int result = 0; Gen{k} get_return_object(); std::suspend_always initial_suspend() noexcept {{ return {{}}; }} std::suspend_always final_suspend() noexcept {{ return {{}}; }}
        std::suspend_always yield_value(int v) noexcept {{ value = v; return {{}}; }} void return_value(int v) {{ result = v; }} void unhandled_exception() {{ result = -9; }} }};
    std::coroutine_handle<promise_type> h;
    explicit Gen{k}(std::coroutine_handle<promise_type> h) : h(h) {{}}
    Gen{k}(Gen{k}&& o) : h(o.h) {{ o.h = {{}}; }}
    ~Gen{k}() {{ if (h.p) h.destroy(); }}
    bool next() {{ h.resume(); return !h.done(); }}
    int value() const {{ return h.promise().value; }}
}};
inline Gen{k} Gen{k}::promise_type::get_return_object() {{ return Gen{k}(std::coroutine_handle<promise_type>::from_promise(*this)); }}
struct Cg{k} {{ int n; ~Cg{k}() {{ printf("~cg%d ", n); }} }};
inline Gen{k} shared{k}(int n) {{ static int started = 0; Cg{k} g{{++started}}; for (int i = 0; i < n; ++i) co_yield i * i + g.n; co_return started; }}
Gen{k} count{k}(int n);
void drain{k}(Gen{k} g);
''')
    side = r.choice(['a', 'b'])
    first = getattr(c, side)
    second = getattr(c, 'b' if side == 'a' else 'a')
    first.append(f'Gen{k} count{k}(int n) {{ Cg{k} g{{n}}; for (int i = 0; i < n; ++i) co_yield i + {r.randint(1, 9)}; co_return n * 2; }}')
    second.append(f'void drain{k}(Gen{k} g) {{ int s = 0; while (g.next()) s = s * 7 + g.value(); printf("drain %d %d\\n", s, g.h.promise().result); }}')
    c.main.append(f'drain{k}(count{k}({r.randint(1, 5)})); drain{k}(shared{k}(3)); {{ Gen{k} g = count{k}(4); g.next(); printf("first %d\\n", g.value()); }} drain{k}(shared{k}(2));')


FEATURES = [values, values, variadic, member_pointers, hierarchy, exceptions, inline_things, static_order, coroutine]


def prog(seed):
    r = random.Random(seed)
    c = Case(r)
    picked = r.sample(FEATURES, r.randint(2, 3))
    for k, f in enumerate(picked):
        f(c, k)
    common = PRE + (COROUTINE_PRE if c.coroutine else '') + '\n'.join(c.common) + '\n'
    return (f'%% s{seed}_{"_".join(f.__name__ for f in picked)}\n{common}%%A\n' + '\n'.join(c.a) + '\n%%B\n' + '\n'.join(c.b) +
            '\nint main() {\n' + '\n'.join(c.main) + '\n  return 0;\n}\n')


seed, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(seed, seed + count):
    print(prog(s), end='')
