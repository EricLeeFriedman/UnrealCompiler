# delegates.py SEED COUNT: delegates as engines write them: a class template over a signature that keeps a function, a
# member function (virtual or not, of a class with one, several or virtual bases) or a lambda in storage of its own, with
# arguments bound after the call's, made by placement new, copied, moved, compared and destroyed; lists of them that call
# every one; and a TArray-like container that moves its elements when it grows.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;
inline void* operator new(u64, void* p) noexcept { return p; }
inline void operator delete(void*, void*) noexcept {}
static u64 h = 1469598103934665603ull;
__declspec(noinline) void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }
template <class T> struct NoRef { typedef T type; };
template <class T> struct NoRef<T&> { typedef T type; };
template <class T> struct NoRef<T&&> { typedef T type; };
template <class T> constexpr T&& fwd(typename NoRef<T>::type& t) noexcept { return static_cast<T&&>(t); }
template <class T> constexpr typename NoRef<T>::type&& mov(T&& t) noexcept { return static_cast<typename NoRef<T>::type&&>(t); }
struct C {
    int v;
    C(int a = 0) : v(a) { mix(1000 + a); }
    C(const C& o) : v(o.v) { mix(2000 + v); }
    C(C&& o) noexcept : v(o.v) { o.v = -1; mix(3000 + v); }
    C& operator=(const C& o) { v = o.v; mix(4000 + v); return *this; }
    C& operator=(C&& o) noexcept { v = o.v; o.v = -1; mix(5000 + v); return *this; }
    ~C() { mix(6000 + v); }
};
template <class... T> struct Values;
template <> struct Values<> {
    template <class F, class... A> auto apply(F&& f, A&&... a) { return f(fwd<A>(a)...); }
};
template <class H, class... T> struct Values<H, T...> {
    H head;
    Values<T...> tail;
    Values(const H& x, const T&... y) : head(x), tail(y...) {}
    template <class F, class... A> auto apply(F&& f, A&&... a) { return tail.apply(f, fwd<A>(a)..., head); }
};
template <class Sig> class Delegate;
template <class R, class... A> class Delegate<R(A...)> {
    struct Base {
        virtual R call(A... a) = 0;
        virtual Base* copy(void* to) const = 0;
        virtual const void* owner() const { return nullptr; }
        virtual ~Base() {}
    };
    template <class F, class... P> struct Fn : Base {
        F f;
        Values<P...> bound;
        Fn(const F& g, const P&... p) : f(g), bound(p...) {}
        R call(A... a) override { return bound.apply(f, fwd<A>(a)...); }
        Base* copy(void* to) const override { return new (to) Fn(*this); }
    };
    template <class Obj, class M, class... P> struct Method : Base {
        Obj* object;
        M method;
        Values<P...> bound;
        Method(Obj* o, M m, const P&... p) : object(o), method(m), bound(p...) {}
        R call(A... a) override {
            auto go = [this](auto&&... x) -> R { return (object->*method)(fwd<decltype(x)>(x)...); };
            return bound.apply(go, fwd<A>(a)...);
        }
        Base* copy(void* to) const override { return new (to) Method(*this); }
        const void* owner() const override { return object; }
    };
    alignas(16) unsigned char room[96];
    Base* held = nullptr;

public:
    Delegate() = default;
    Delegate(const Delegate& o) { if (o.held) held = o.held->copy(room); }
    Delegate& operator=(const Delegate& o) {
        if (this != &o) { unbind(); if (o.held) held = o.held->copy(room); }
        return *this;
    }
    ~Delegate() { unbind(); }
    void unbind() { if (held) { held->~Base(); held = nullptr; } }
    bool bound() const { return held != nullptr; }
    explicit operator bool() const { return bound(); }
    const void* owner() const { return held ? held->owner() : nullptr; }
    template <class F, class... P> static Delegate lambda(F f, P... p) {
        Delegate d;
        static_assert(sizeof(Fn<F, P...>) <= sizeof(d.room), "");
        d.held = new (d.room) Fn<F, P...>(f, p...);
        return d;
    }
    template <class Obj, class M, class... P> static Delegate raw(Obj* o, M m, P... p) {
        Delegate d;
        static_assert(sizeof(Method<Obj, M, P...>) <= sizeof(d.room), "");
        d.held = new (d.room) Method<Obj, M, P...>(o, m, p...);
        return d;
    }
    R execute(A... a) const { return held->call(fwd<A>(a)...); }
};
extern "C" void* malloc(u64);
extern "C" void free(void*);
template <class T> class Array {
    T* data = nullptr;
    int count = 0, room = 0;

public:
    Array() = default;
    Array(const Array&) = delete;
    ~Array() { for (int i = 0; i < count; ++i) data[i].~T(); free(data); }
    template <class... A> T& emplace(A&&... a) {
        if (count == room) {
            room = room * 2 + 1;
            T* made = static_cast<T*>(malloc(sizeof(T) * room));
            for (int i = 0; i < count; ++i) { new (made + i) T(mov(data[i])); data[i].~T(); }
            free(data);
            data = made;
        }
        return *new (data + count++) T(fwd<A>(a)...);
    }
    void remove_swap(int i) { if (i != count - 1) data[i] = mov(data[count - 1]); data[--count].~T(); }
    int num() const { return count; }
    T& operator[](int i) { return data[i]; }
    T* begin() { return data; }
    T* end() { return data + count; }
};
'''


def case(seed, i):
    r = random.Random(seed * 1000 + i)

    def num():
        return r.randrange(1, 50)

    out = []
    # The classes whose members are bound.
    kind = r.choice(['one', 'several', 'virtual', 'diamond', 'second'])
    virt = r.choice(['', 'virtual '])
    ret = r.choice(['int', 'C', 'u64', 'double'])
    par = r.choice(['int', 'C', 'const C&', 'C&&', 'short', 'double', 'int&'])
    bnd = r.choice(['int', 'C', 'char', 'double', 'u64'])
    nbound = r.choice([0, 1, 1, 2, 3])
    params = ', '.join([f'{par} a'] + [f'{bnd} b{k}' for k in range(nbound)])
    val = lambda e: f'({e}).v' if 'C' in par and e == 'a' else e
    total = ' + '.join([val('a')] + [f'b{k}.v' if bnd == 'C' else f'(int)b{k}' for k in range(nbound)])
    body = lambda tag: f'{{ int t = {total} + {tag}; mix(t); return {ret}(t); }}'
    out.append(f'struct A {{ int x = {num()}; {virt}{ret} go({params}) {{ int t = {total} + x; mix(t); return {ret}(t); }} {virt}{ret} other({params}) {body(num())} }};')
    out.append(f'struct B {{ int y = {num()}; virtual {ret} hit({params}) {{ int t = {total} + y; mix(t); return {ret}(t); }} }};')
    if kind == 'one':
        out.append(f'struct D : A {{ int z = {num()}; }};')
    elif kind == 'several':
        out.append(f'struct D : A, B {{ int z = {num()}; {ret} hit({params}) override {{ int t = {total} + y + z; mix(t); return {ret}(t); }} }};')
    elif kind == 'second':
        out.append(f'struct D : B, A {{ int z = {num()}; }};')
    elif kind == 'virtual':
        out.append(f'struct D : virtual B, A {{ int z = {num()}; {ret} hit({params}) override {{ int t = {total} + z; mix(t); return {ret}(t); }} }};')
    else:
        out.append(f'struct L : virtual B {{ int l = {num()}; }};\nstruct R : virtual B {{ {ret} hit({params}) override {{ int t = {total} + y * 3; mix(t); return {ret}(t); }} }};\nstruct D : L, R, A {{ int z = {num()}; }};')
    out.append(f'{ret} plain({params}) {body(num())}')
    has_b = kind != 'one'
    out.append(f'typedef Delegate<{ret}({par})> Del;')
    arg = lambda: {'int': str(num()), 'C': f'C({num()})', 'const C&': f'C({num()})', 'C&&': f'C({num()})', 'short': f'(short){num()}', 'double': f'{num()}.5', 'int&': 'n'}[par]
    bound = lambda: ''.join(f', {bnd}({num()})' for _ in range(nbound))

    def make():
        choices = [f'Del::lambda(&plain{bound()})', f'Del::raw(&d, &A::go{bound()})', f'Del::raw(&d, &A::other{bound()})',
                   f'Del::raw(static_cast<A*>(&d), &A::go{bound()})', f'Del::raw(&d, static_cast<{ret} (D::*)({", ".join([par] + [bnd] * nbound)})>(&A::go){bound()})']
        if has_b:
            choices += [f'Del::raw(&d, &B::hit{bound()})', f'Del::raw(static_cast<B*>(&d), &B::hit{bound()})'] * 2
        cap = r.choice(['[n]', '[&n]', '[=, &d]', '[c = C(n)]', '[&d, k = n * 2]'])
        inner = {'[n]': 'n', '[&n]': 'n++', '[=, &d]': '(n + d.z)', '[c = C(n)]': 'c.v', '[&d, k = n * 2]': '(k + d.x)'}[cap]
        choices.append(f'Del::lambda({cap}({params}) mutable {{ int t = {total} + {inner}; mix(t); return {ret}(t); }}{bound()})')
        return r.choice(choices)

    show = 'mix((u64){}.v)' if ret == 'C' else 'mix((u64){})'
    out.append('int run() {')
    out.append(f'    D d; int n = {num()};')
    out.append('    Array<Del> list;')
    out.append(f'    Del one = {make()};')
    for _ in range(r.randrange(5, 14)):
        op = r.choice(['add', 'add', 'call', 'all', 'copy', 'assign', 'remove', 'unbind', 'pmf'])
        if op == 'add':
            out.append(f'    list.emplace({r.choice([make(), "one"])});')
        elif op == 'call':
            out.append(f'    if (one) {{ {show.format(f"one.execute({arg()})")}; }}')
        elif op == 'all':
            out.append(f'    for (Del& x : list) if (x.bound()) {{ {show.format(f"x.execute({arg()})")}; }}')
        elif op == 'copy':
            out.append(f'    {{ Del t = one; one = {make()}; if (t) {{ {show.format(f"t.execute({arg()})")}; }} mix(t.owner() == one.owner()); }}')
        elif op == 'assign':
            out.append(f'    if (list.num()) {{ list[n % list.num()] = {r.choice([make(), "one", "list[0]"])}; }}')
        elif op == 'remove':
            out.append('    if (list.num()) list.remove_swap(n++ % list.num());')
        elif op == 'unbind':
            out.append('    one.unbind(); mix(one.bound()); one = ' + make() + ';')
        else:
            sig = f'{ret} (D::*{{}})({", ".join([par] + [bnd] * nbound)})'
            names = ['&A::go', '&A::other'] + (['&B::hit'] if has_b and kind not in ('virtual', 'diamond') else [])
            p, q = r.choice(names), r.choice(names)
            a = arg()
            call = f'(d.*f)({a}{bound()})'
            out.append(f'    {{ {sig.format("f")} = {p}; {sig.format("g")} = {q}; mix(f == g); mix(f != nullptr); {show.format(call)}; D* at = &d; f = g; {show.format(f"(at->*f)({arg()}{bound()})")}; }}')
    out.append('    mix(n); mix(list.num()); mix(d.x);')
    out.append('    return (int)((h ^ (h >> 32)) & 0x7fffffff);')
    out.append('}')
    return '\n'.join(out)


seed, count = int(sys.argv[1]), int(sys.argv[2])
print(PRE, end='')
for i in range(count):
    print(f'%% s{seed}_{i}')
    print(case(seed, i))
