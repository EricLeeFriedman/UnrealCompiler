# containers.py SEED COUNT: containers and strings as engines write their own: a growing array with custom iterators,
# initializer lists and range-for, a hash map with structured bindings over its pairs, wide and UTF-16 strings hashed at
# compile time and at run time, unions of members with constructors, and allocation by a class-specific and a placement
# operator new.
import random, sys

PRE = '''namespace std {
template <class E> class initializer_list {
    const E* first; const E* last;
public:
    constexpr initializer_list() noexcept : first(nullptr), last(nullptr) {}
    constexpr initializer_list(const E* f, const E* l) noexcept : first(f), last(l) {}
    constexpr const E* begin() const noexcept { return first; }
    constexpr const E* end() const noexcept { return last; }
    constexpr unsigned long long size() const noexcept { return last - first; }
};
}
extern "C" int printf(const char*, ...);
extern "C" void* malloc(unsigned long long); extern "C" void free(void*);
typedef unsigned long long u64;
inline void* operator new(u64, void* p) noexcept { return p; }
static u64 h = 1469598103934665603ull;
__declspec(noinline) void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }
struct C {
    int v;
    C(int a = 0) : v(a) { mix(1000 + a); }
    C(const C& o) : v(o.v) { mix(2000 + v); }
    C(C&& o) noexcept : v(o.v) { o.v = -1; mix(3000 + v); }
    C& operator=(const C& o) { v = o.v; mix(4000 + v); return *this; }
    C& operator=(C&& o) noexcept { v = o.v; o.v = -1; mix(5000 + v); return *this; }
    ~C() { mix(6000 + v); }
    bool operator==(const C&) const = default;
};
inline u64 to_u(const C& c) { return (u64)c.v; }
template <class T> u64 to_u(const T& t) { return (u64)t; }
template <class Ch> constexpr u64 hash_of(const Ch* s, u64 seed = 14695981039346656037ull) {
    u64 r = seed; while (*s) { r ^= (u64)*s++; r *= 1099511628211ull; } return r;
}
template <class T> class Array {
    T* data = nullptr; int count = 0, cap = 0;
    void reserve(int n) {
        if (n <= cap) return;
        int c = cap * 2 > n ? cap * 2 : n + 1;
        T* d = static_cast<T*>(malloc(sizeof(T) * c));
        for (int i = 0; i < count; ++i) { new (d + i) T(static_cast<T&&>(data[i])); data[i].~T(); }
        free(data); data = d; cap = c;
    }
public:
    template <bool Const> struct Iter {
        T* p;
        T& operator*() const requires(!Const) { return *p; }
        const T& operator*() const requires(Const) { return *p; }
        Iter& operator++() { ++p; return *this; }
        bool operator==(const Iter&) const = default;
    };
    Array() = default;
    Array(std::initializer_list<T> l) { reserve((int)l.size()); for (const T& x : l) add(x); }
    Array(const Array& o) { reserve(o.count); for (const T& x : o) add(x); }
    Array(Array&& o) noexcept : data(o.data), count(o.count), cap(o.cap) { o.data = nullptr; o.count = o.cap = 0; }
    Array& operator=(Array o) noexcept { T* d = data; int c = count, k = cap; data = o.data; count = o.count; cap = o.cap; o.data = d; o.count = c; o.cap = k; return *this; }
    ~Array() { for (int i = 0; i < count; ++i) data[i].~T(); free(data); }
    template <class... A> T& emplace(A&&... a) { reserve(count + 1); T* p = new (data + count) T(static_cast<A&&>(a)...); ++count; return *p; }
    void add(const T& x) { emplace(x); }
    void remove_at(int i) { for (; i + 1 < count; ++i) data[i] = static_cast<T&&>(data[i + 1]); data[--count].~T(); }
    int num() const { return count; }
    T& operator[](int i) { return data[i]; }
    Iter<false> begin() { return {data}; }
    Iter<false> end() { return {data + count}; }
    Iter<true> begin() const { return {data}; }
    Iter<true> end() const { return {data + count}; }
    template <class Pred> int find(Pred&& pred) const { int i = 0; for (const T& x : *this) { if (pred(x)) return i; ++i; } return -1; }
};
template <class K, class V> struct Pair { K key; V value; };
template <class K, class V, int N = 4> class Map {
    Array<Pair<K, V>> buckets[N];
public:
    V& operator[](const K& k) {
        Array<Pair<K, V>>& b = buckets[to_u(k) % N];
        for (auto& [key, value] : b) if (key == k) return value;
        return b.emplace(k, V()).value;
    }
    template <class F> void each(F f) const { for (const auto& b : buckets) for (const auto& [key, value] : b) f(key, value); }
};
struct Pooled {
    int a, b;
    static inline int live = 0;
    static void* operator new(u64 n) { ++live; mix(n); return malloc(n); }
    static void operator delete(void* p) { --live; free(p); }
};'''


def case(rng, i):
    num = lambda: rng.randint(0, 9)
    elem = rng.choice(['int', 'C', 'short', 'long long', 'unsigned char'])
    lst = ', '.join(str(num()) for _ in range(rng.randint(0, 5)))
    pre, width = rng.choice([('L', 'wchar_t'), ('u', 'char16_t'), ('U', 'char32_t'), ('', 'char'), ('u8', 'char8_t')])
    words = [''.join(rng.choice('abcxyz019 _') for _ in range(rng.randint(0, 7))) + rng.choice(['', '\\u00e9', '\\u4e2d', '\\n']) for _ in range(3)]
    ns = f'N{i}'
    decl = [
        f'static constexpr {width} const* names[] = {{ {", ".join(pre + chr(34) + w + chr(34) for w in words)} }};',
        f'static constexpr u64 ids[] = {{ hash_of(names[0]), hash_of(names[1]), hash_of({pre}"{words[2]}") }};',
        'union Value { int i; C c; double d; Value() : i(0) {} ~Value() {} };',
        'struct Variant { int tag = 0; Value v; Variant() = default; Variant(const Variant& o) : tag(o.tag) { if (tag == 1) new (&v.c) C(o.v.c); else v.i = o.v.i; }\n'
        '    void set(int x) { reset(); v.i = x; } void set(const C& c) { reset(); new (&v.c) C(c); tag = 1; }\n'
        '    void reset() { if (tag == 1) v.c.~C(); tag = 0; v.i = 0; } ~Variant() { reset(); } };',
    ]
    ops = [
        f'{{ Array<{elem}> a = {{{lst}}}; a.emplace({num()}); for (auto& x : a) mix(to_u(x)); Array<{elem}> b = a; if (b.num() > 1) b.remove_at({num()} % b.num()); a = static_cast<Array<{elem}>&&>(b); for (const auto& x : a) mix(to_u(x)); mix(a.num()); }}',
        f'{{ const Array<{elem}> a = {{{lst}}}; mix(a.find([](const auto& x) {{ return to_u(x) > {num()}; }})); int s = 0; for (auto x : a) s = s * 7 + (int)to_u(x); mix(s); }}',
        f'{{ Array<Array<{elem}>> g = {{ {{{num()}, {num()}}}, {{}}, {{{lst}}} }}; g.emplace(g[0]); for (auto& row : g) {{ mix(row.num()); for (auto& x : row) mix(to_u(x)); }} }}',
        f'{{ Map<int, {elem}> m; m[{num()}] = {num()}; m[{num()}] = {num()}; m[{num()}] = {num()}; m.each([](int k, const auto& v) {{ mix(k); mix(to_u(v)); }}); }}',
        f'{{ Map<u64, int, {rng.randint(1, 5)}> m; for (int k = 0; k < 3; ++k) m[hash_of(names[k])] += k + 1; for (u64 id : ids) mix(m[id]); }}',
        '{ for (int k = 0; k < 3; ++k) mix(hash_of(names[k]) == ids[k]); for (auto* n : names) mix(hash_of(n)); }',
        f'{{ {width} buf[] = {pre}"{words[0]}"; mix(sizeof(buf)); for ({width} c : buf) mix((u64)c); constexpr u64 k = hash_of({pre}"{words[1]}"); static_assert(k != 0); mix(k); }}',
        f'{{ Variant a; a.set({num()}); Variant b = a; a.set(C({num()})); Variant c = a; b.set(c.v.c); mix(a.tag + b.tag * 3 + c.v.c.v * 9); }}',
        f'{{ Pooled* p = new Pooled{{{num()}, {num()}}}; Pooled* q = new Pooled(*p); mix(p->a + q->b * 10 + Pooled::live); delete p; delete q; mix(Pooled::live); }}',
        f'{{ alignas(Array<C>) char raw[sizeof(Array<C>)]; auto* a = new (raw) Array<C>{{{num()}, {num()}}}; auto [x, y] = Pair<C, int>{{(*a)[0], {num()}}}; mix(x.v + y); a->~Array(); }}',
    ]
    body = [f'    {o}' for o in rng.sample(ops, rng.randint(4, 8))]
    return '\n'.join([f'namespace {ns} {{'] + decl + ['int go() {'] + body + ['    return 0; }', '}',
                     f'int run() {{ {ns}::go(); printf("%llu\\n", h); return (int)(h % 120); }}'])


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    for i in range(count):
        print(f'%% u{i}')
        print(case(random.Random(seed * 1000 + i), i))


main()
