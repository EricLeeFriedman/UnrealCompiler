// What a constant expression reads of an object, an array or a pointer is constexpr: that it is const, with a value that is known, is not enough.
struct Pair {
    int a;
    const int b = 3;
    int d[2];
    static const int c = 4;
    static constexpr int e[2] = {5, 6};
    constexpr int size() const { return 7; }
};
struct Outer {
    Pair in;
    const Pair& ref;
};
Pair s;
const Pair cs{1};
constexpr Pair ks{1};
const int cb[3] = {1, 2, 3};
constexpr int kb[3] = {1, 2, 3};
extern const int ex[3];
int buf[4];
int* const cgp = buf;
constexpr int* kgp = buf;
constexpr Outer ko{{1}, ks};
const Outer co{{1}, ks};
constexpr const Pair& kr = ks;
const Pair& pr = ks;
struct Members {
    static const Pair later;
    static const Pair here[2];
};
constexpr Pair Members::later{1};
const Pair Members::here[2] = {{1}, {2}};

constexpr int a1 = s.b;                 // error
constexpr int a2 = cs.b;                // error
constexpr int a3 = cs.d[1] + 1;         // error
constexpr int a4 = cb[1];               // error
constexpr int a5 = -*(cb + 1);          // error
constexpr int a6 = *cb;                 // error
constexpr int a7 = ex[1];               // error
constexpr int* a8 = cgp;                // error
constexpr int* a9 = cgp + 1;            // error
constexpr int b2 = co.in.a;             // error
static_assert(cs.a == 1, "");           // error
static_assert(cb[0] < cb[1] && true);   // error
constinit int b3 = cs.a;                // error

constexpr int c1 = ks.b + ks.d[1] + kb[1] + *(kb + 1) + *kb;
constexpr int c2 = cs.c + s.c + cs.e[1] + s.e[0];
constexpr int c3 = sizeof(cs.b) + sizeof(cb[7]) + sizeof cb / sizeof cb[0];
constexpr const int* c4 = &cs.b;
constexpr const int* c5 = &cb[1];
constexpr const int* c6 = cb + 1;
constexpr const int& c7 = cs.d[1];
constexpr const Pair& c8 = cs;
constexpr int* c9 = kgp + 1;
constexpr int d1 = ko.in.a + ko.ref.b + kr.b + pr.b;
constexpr int d2 = s.size() + cs.size();
constexpr int d3 = Members::later.a;
constexpr bool d4 = &cs.a == &cs.a;
constexpr bool d5 = true || cb[1];
constexpr int d6 = false ? cb[1] : 2;
constexpr decltype(cs.b) d7 = 4;
int d8 = cs.b;
const int d9 = cb[1];
static_assert(noexcept(cs.b) && ks.a == 1);
constinit const int* e1 = &cb[2];

int f(const Pair& r, Pair v, int n) {
    constexpr int x1 = r.b;  // error
    constexpr int x2 = v.b;  // error
    const Pair l{1};
    static const Pair t{1};
    constexpr Pair k{1};
    static constexpr int ka[2] = {1, 2};
    constexpr int x3 = l.b;  // error
    constexpr int x4 = t.b;  // error
    constexpr int x5 = r.c + v.c + l.c + k.a + ka[1];
    auto g = [&] { constexpr int y = k.a + ka[0]; return y + l.b; };
    switch (n) {
        case cb[1]: break;  // error
        case k.a: break;
        case ka[1]: break;
    }
    return x5 + g();
}
template <class T> constexpr int g(T t) {
    T a[2] = {t, t};
    constexpr T b[2] = {1, 2};
    constexpr int n = b[1] + sizeof(a) / sizeof(a[0]);
    const int m = a[1];
    Pair p{t};
    return n + m + p.b;
}
constexpr int e2 = g(3);
template <class T> struct Holder {
    static const Pair p;
    static constexpr Pair q{1};
    static constexpr int n = q.a;
};
constexpr int e3 = Holder<int>::n + Holder<int>::q.b;
template <int N> struct Sized {};
Sized<cs.b> z1;  // error
Sized<ks.b> z2;
enum class Scoped { one = cb[1] };  // error
enum { folded = cb[1] };
int folds[cb[1]];
int z3() noexcept(cs.a == 1);  // error
int z4() noexcept(ks.a == 1);
