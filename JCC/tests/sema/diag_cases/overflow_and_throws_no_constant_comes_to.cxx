// Overflow and throws where no constant is wanted, or that a constant does not come to.
constexpr int f(int a) { return a + 2147483647; }
constexpr int g(int a) {
    if (a > 0) throw 1;
    return a + 1;
}
int r1 = f(1);
int r2 = g(1);
const int r3 = f(1);
const int r4 = g(1);
int arr[true ? 3 : f(1)];
static_assert(true || f(1));
static_assert(!(false && g(1)));
static_assert(sizeof(f(1)) == 4);
static_assert(noexcept(1));
static_assert(!noexcept(g(1)));
constexpr int h(int a) { return a > 5 ? throw 3 : a; }
static_assert(h(5) == 5);
constexpr unsigned hu(unsigned a) { return a * 16777619u + ~0u; }
static_assert(hu(0xffffffff) != 3);
constexpr unsigned short us(unsigned short a) {
    a *= 3;
    a += 60000;
    ++a;
    return a;
}
static_assert(us(60000) != 0);
constexpr signed char sc(signed char a) {
    a += 100;
    a *= 2;
    a--;
    return a;
}
static_assert(sc(100) != 1);
constexpr long long l1 = 9223372036854775807ll;
constexpr long long l2 = -9223372036854775807ll - 1;
constexpr int m1 = -2147483647 - 1;
static_assert(m1 < 0 && -(-2147483647) > 0);
void v(int i) {
    int x = f(1);
    const int y = g(1);
    static int z = f(1);
    if (f(1)) {
    }
    switch (i) {
        case true ? 1:
            f(1) :;
    }
}
template <int N>
struct T {
    static constexpr int a = N > 0 ? f(-1) : f(1);
    static constexpr bool ok = N < 0 || f(-1) > 0;
};
static_assert(T<1>::a > 0 && T<1>::ok);
template <class U>
constexpr U tw(U a) {
    if constexpr (sizeof(U) > 4)
        return a * 2;
    else
        return a;
}
static_assert(tw(2147483647) == 2147483647);
static_assert(tw(2147483647ll) == 4294967294ll);
template <int N>
auto sf(int) -> char (*)[f(N)];
template <int N>
int sf(...);
static_assert(sizeof(decltype(sf<1>(0))) == 4);
static_assert(sizeof(decltype(sf<-1>(0))) == 8);
template <int N, int = g(N)>
char se(int);
template <int N>
int se(...);
static_assert(sizeof(se<1>(0)) == 4);
static_assert(sizeof(se<0>(0)) == 1);
struct A {
    int v;
    constexpr A(int a) : v(a + 2147483647) {
        if (a == 7) throw 1;
    }
};
A a1(1);
constexpr A a2(0);
static_assert(a2.v > 0);
static A a3(7);
struct DM {
    int q = f(1);
    int w = 2;
    constexpr DM() {}
    constexpr DM(int x) : q(x) {}
};
constexpr DM dm(3);
static_assert(dm.w == 2);
DM dm2;
constexpr int tr(int a) {
    try {
        return a;
    } catch (...) {
        return f(1);
    }
}
static_assert(tr(1) == 1);
constexpr double d1 = 1e300 * 1e10;
constexpr int i1 = (int)2147483647.5;
constexpr int i2 = (int)-2147483648.9;
constexpr unsigned u1 = (unsigned)-0.5;
constexpr unsigned u2 = (unsigned)4294967295.0;
constexpr unsigned char u3 = (unsigned char)255.9;
constexpr bool b1 = (bool)1e30;
constexpr float fl1 = (float)1e10;
constexpr int sh(int a, int b) { return a << b; }
static_assert(sh(1, 31) < 0);
static_assert(sh(-1, 3) == -8);
static_assert(sh(3, 31) < 0);
constexpr int loop(int n) {
    int s = 0;
    for (int i = 0; i < n; ++i) s += i;
    return s;
}
static_assert(loop(100) == 4950);
constexpr int same(int a) {
    int b = a;
    b = f(b);
    return a;
}
int same1 = same(1);
constexpr int ce(bool b) {
    if (__builtin_is_constant_evaluated()) return 1;
    return f(1);
}
static_assert(ce(true) == 1);
consteval int ci(int a) {
    if (a < 0) throw "neg";
    return a;
}
int cx = ci(3);
constexpr const char* fnv = "abc";
constexpr int hs(const char* p) {
    int h = 5381;
    while (*p) h = (int)((unsigned)h * 33u + (unsigned)*p++);
    return h;
}
static_assert(hs(fnv) != 0);
constexpr int inc(int& x) { return ++x; }
constexpr int incs() {
    int q = 2147483646;
    inc(q);
    return q;
}
static_assert(incs() == 2147483647);
enum class EC : unsigned char { a = 255 };
constexpr int ea = (int)EC::a + 1;
enum Big { big = 0x7fffffff, next };
static_assert(next != 0);
constexpr __int64 mix(__int64 a) { return (a ^ (a >> 3)) & 0x7fffffff; }
static_assert(mix(-5) != 1);
constexpr int neg(int a) { return -a; }
static_assert(neg(2147483647) < 0);
constexpr int ptrd(const int* a, const int* b) { return int(b - a); }
constexpr int pa[3] = {1, 2, 3};
static_assert(ptrd(pa, pa + 3) == 3);
