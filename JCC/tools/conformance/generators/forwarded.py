# forwarded.py SEED COUNT: arguments passed on through layers of templates: perfect forwarding, by value, captured in a closure, kept in a tuple or in a
# binder whose call is qualified, turned round, left out, given twice, chosen by "?:" or "if constexpr", a member or a base of them. The last function
# writes what each argument is when it arrives (lvalue or not, const or not) and returns one of them in some way; every copy, move and destructor is counted.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
using size_t = decltype(sizeof(0));
template <class T> struct rr { using type = T; };
template <class T> struct rr<T&> { using type = T; };
template <class T> struct rr<T&&> { using type = T; };
template <class T> using bare = __remove_cv(typename rr<T>::type);
template <class T> constexpr T&& fwd(typename rr<T>::type& t) noexcept { return static_cast<T&&>(t); }
template <class T> constexpr T&& fwd(typename rr<T>::type&& t) noexcept { return static_cast<T&&>(t); }
template <class T> constexpr typename rr<T>::type&& mv(T&& t) noexcept { return static_cast<typename rr<T>::type&&>(t); }
template <class T, T... I> struct seq {};
template <size_t N> using upto = __make_integer_seq<seq, size_t, N>;
int copies, moves, ends;
struct B { int b = 3; };
struct V : B {
    int id;
    V(int id) : id(id) {}
    V(const V& o) : B(o), id(o.id) { ++copies; }
    V(V&& o) noexcept : B(o), id(o.id) { ++moves; o.id += 50; }
    V& operator=(const V&) = default;
    ~V() { ++ends; }
};
struct P { V v; V& r; const V c; P(int k, V& r) : v(k), r(r), c(k + 1) {} };
inline int id_of(const V& v) { return v.id; }
inline int id_of(const B& b) { return b.b; }
inline int id_of(const P& p) { return p.v.id; }
inline int id_of(int i) { return i; }
template <class T> constexpr int kind = __is_lvalue_reference(T) * 2 + __is_const(typename rr<T>::type);
template <size_t I, class T> struct leaf { T t; };
template <class S, class... T> struct tup_;
template <size_t... I, class... T> struct tup_<seq<size_t, I...>, T...> : leaf<I, T>... {};
template <class... T> struct tup : tup_<upto<sizeof...(T)>, T...> {};
template <size_t I, class T> constexpr T& get(leaf<I, T>& l) { return l.t; }
template <size_t I, class T> constexpr const T& get(const leaf<I, T>& l) { return l.t; }
template <size_t I, class T> constexpr T&& get(leaf<I, T>&& l) { return static_cast<T&&>(l.t); }
template <size_t I, class T> constexpr const T&& get(const leaf<I, T>&& l) { return static_cast<const T&&>(l.t); }
template <class... A> constexpr tup<A&&...> refs(A&&... a) { return {{{static_cast<A&&>(a)}...}}; }
template <class... A> constexpr tup<bare<A>...> keep(A&&... a) { return {{{static_cast<A&&>(a)}...}}; }
template <class F, class T, size_t... I> constexpr decltype(auto) apply_(F&& f, T&& t, seq<size_t, I...>) { return fwd<F>(f)(get<I>(fwd<T>(t))...); }
template <size_t N, class F, class T> constexpr decltype(auto) apply(F&& f, T&& t) { return apply_(fwd<F>(f), fwd<T>(t), upto<N>{}); }
template <class F, class... A> struct bound {
    F f;
    tup<A...> a;
    decltype(auto) operator()() & { return apply<sizeof...(A)>(f, a); }
    decltype(auto) operator()() const& { return apply<sizeof...(A)>(f, a); }
    decltype(auto) operator()() && { return apply<sizeof...(A)>(mv(f), mv(a)); }
};
'''
LAYERS = [
    'template <class... A> decltype(auto) %s(A&&... a) { return %s(fwd<A>(a)...); }',
    'template <class... A> decltype(auto) %s(A&&... a) { return %s(static_cast<A&&>(a)...); }',
    'template <class... A> decltype(auto) %s(A&&... a) { return (%s(fwd<A>(a)...)); }',
    'template <class... A> auto %s(A&&... a) noexcept(noexcept(%s(fwd<A>(a)...))) { return %s(fwd<A>(a)...); }',
    'template <class... A> auto %s(A&&... a) { return %s(fwd<A>(a)...); }',
    'template <class... A> auto %s(A&&... a) -> decltype(%s(fwd<A>(a)...)) { return %s(fwd<A>(a)...); }',
    'template <class... A> auto %s(A... a) { return %s(mv(a)...); }',
    'template <class... A> auto %s(const A&... a) { return %s(a...); }',
    'template <class... A> auto %s(A&&... a) { return [... c = fwd<A>(a)]() mutable { return %s(mv(c)...); }(); }',
    'template <class... A> auto %s(A&&... a) { return [... c = fwd<A>(a)]() { return %s(c...); }(); }',
    'template <class... A> decltype(auto) %s(A&&... a) { return [&]() -> decltype(auto) { return %s(fwd<A>(a)...); }(); }',
    'template <class... A> decltype(auto) %s(A&&... a) { return apply<sizeof...(A)>([](auto&&... x) -> decltype(auto) { return %s(fwd<decltype(x)>(x)...); }, refs(fwd<A>(a)...)); }',
    'template <class... A> auto %s(A&&... a) { return apply<sizeof...(A)>([](auto&&... x) { return %s(fwd<decltype(x)>(x)...); }, keep(fwd<A>(a)...)); }',
    'template <class... A> auto %s(A&&... a) { const auto t = keep(fwd<A>(a)...); return apply<sizeof...(A)>([](auto&&... x) { return %s(fwd<decltype(x)>(x)...); }, mv(t)); }',
    'template <class... A> auto %s(A&&... a) { auto f = [](auto&&... x) { return %s(fwd<decltype(x)>(x)...); }; bound<decltype(f), bare<A>...> b{f, keep(fwd<A>(a)...)}; return mv(b)(); }',
    'template <class... A> auto %s(A&&... a) { auto f = [](auto&&... x) { return %s(fwd<decltype(x)>(x)...); }; const bound<decltype(f), bare<A>...> b{f, keep(fwd<A>(a)...)}; return b(); }',
    'template <class... A> auto %s(A&&... a) { auto f = [](auto&&... x) { return %s(fwd<decltype(x)>(x)...); }; bound<decltype(f), A...> b{f, {{{fwd<A>(a)}...}}}; return b(); }',
    'template <class A0, class... A> decltype(auto) %s(A0&& a0, A&&... a) { return %s(fwd<A>(a)..., fwd<A0>(a0)); }',
    'template <class A0, class... A> decltype(auto) %s(A0&& a0, A&&... a) { if constexpr (sizeof...(A) > 1) return %s(fwd<A>(a)...); else return %s(fwd<A0>(a0), fwd<A>(a)...); }',
    'template <class A0, class... A> auto %s(A0&& a0, A&&... a) { return %s(fwd<A>(a)..., a0, fwd<A0>(a0)); }',
    'template <class... A> auto %s(A&&... a) { return %s((a.id > 2 ? fwd<A>(a) : static_cast<A&&>(a))...); }',
    'template <class... A> auto %s(A&&... a) { return %s((a.id > 2 ? fwd<A>(a) : V(7))...); }',
    'template <class... A> decltype(auto) %s(A&&... a) { return %s([](auto&& x) -> decltype(auto) { if constexpr (__is_lvalue_reference(decltype(x))) return mv(x); else return (x); }(fwd<A>(a))...); }',
    'template <class... A> decltype(auto) %s(A&&... a) { auto&& f = [&](auto... i) -> decltype(auto) { return %s((i, fwd<A>(a))...); }; return f(bare<A>::id_is...); }',
    'template <class... A> auto %s(A&&... a) { P p[] = {P(fwd<A>(a).id, const_cast<V&>(static_cast<const V&>(a)))...}; return %s(mv(p[sizeof...(A) - 1]).v, mv(p[0]).r, mv(p[0]).c, fwd<A>(a)...); }',
    'template <class... A> auto %s(A&&... a) { using Fn = decltype(%s(fwd<A>(a)...)) (*)(A&&...); Fn f = [](A&&... x) -> decltype(%s(fwd<A>(x)...)) { return %s(fwd<A>(x)...); }; return f(fwd<A>(a)...); }',
]
SINKS = [
    'template <class A, class... R> decltype(auto) %s(A&& a, R&&... r) { say(fwd<A>(a), fwd<R>(r)...); return fwd<A>(a); }',
    'template <class A, class... R> A&& %s(A&& a, R&&... r) { say(fwd<A>(a), fwd<R>(r)...); return fwd<A>(a); }',
    'template <class A, class... R> auto %s(A&& a, R&&... r) { say(fwd<A>(a), fwd<R>(r)...); return fwd<A>(a); }',
    'template <class A, class... R> bare<A> %s(A&& a, R&&... r) { say(fwd<A>(a), fwd<R>(r)...); return fwd<A>(a); }',
    'template <class A, class... R> V %s(A a, R&&... r) { say(a, fwd<R>(r)...); return a; }',
    'template <class A, class... R> int %s(A&& a, R&&... r) { say(fwd<A>(a), fwd<R>(r)...); return int(a.id); }',
]


def program(r):
    text = PRE.replace('    int id;\n', '    int id;\n    static constexpr int id_is = 1;\n', 1)
    text += 'template <class... A> void say(A&&... a) { (printf("%d/%d ", kind<A&&>, id_of(a)), ...); }\n'
    asks = []
    for k in range(2):
        name = 's%d' % k
        text += r.choice(SINKS) % name + '\n'
        for i in range(r.randint(1, 4)):
            new = 'l%d%d' % (k, i)
            layer = r.choice(LAYERS)
            text += layer % ((new,) + (name,) * (layer.count('%s') - 1)) + '\n'
            name = new
        for _ in range(3):
            args = ', '.join(r.choice(['x', 'y', 'c', 'V(5)', 'mv(x)', 'mv(c)', 'p.v', 'mv(p).v', 'p.c', 'p.r', 'mv(p).r', 'a[1]', 'mv(a)[0]', 'V(V(6))']) for _ in range(r.randint(1, 3)))
            asks.append('%s(%s)' % (name, args))
    text += 'int run() {\n'
    for ask in asks:
        text += '    { V x(1), y(2); const V c(3); P p(4, y); V a[2] = {V(8), V(9)}; copies = moves = ends = 0; decltype(auto) q = %s; ' % ask
        text += 'printf("-> %%d ", kind<decltype((%s))> + 10 * __is_reference(decltype(q))); ' % ask
        text += 'if constexpr (!__is_reference(decltype(q))) printf("%%d ", id_of(q)); printf("%%d %%d %%d x%%d y%%d\\n", copies, moves, ends, x.id, y.id); }\n' .replace('%%', '%')
    return text + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(program(random.Random('forwarded %d %d' % (seed, i))))
