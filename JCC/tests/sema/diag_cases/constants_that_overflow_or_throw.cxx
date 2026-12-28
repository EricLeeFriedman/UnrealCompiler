// An expression whose value takes a signed overflow, a division by zero or a throw to work out is no constant expression.
constexpr int f(int a) { return a + 2147483647; }
static_assert(f(1) < 0);  // error
int y1[f(1)];  // error
constexpr int v1 = f(1);  // error
constexpr int v2 = 2147483647 + 1;  // error
constexpr int g(int a) {
    if (a > 0) throw 1;
    return a + 1;
}
int y2[g(1)];  // error
static_assert(g(1));  // error
constexpr int v3 = g(1);  // error
template <int N>
struct Z;
Z<f(1)>* z1;  // error
Z<g(1)>* z2;  // error
Z<2147483647 + 1>* z3;  // error
constexpr int neg(int a) { return -a; }
constexpr int v4 = neg(-2147483647 - 1);  // error
static_assert(neg(-2147483647 - 1) < 0);  // error
constexpr int inc(int a) {
    ++a;
    return a;
}
constexpr int v5 = inc(2147483647);  // error
constexpr int inc2(int a) {
    a++;
    return a;
}
constexpr int v6 = inc2(2147483647);  // error
constexpr int adda(int a) {
    a += 5;
    return a;
}
constexpr int v7 = adda(2147483647);  // error
constexpr int mula(int a) {
    a *= 5;
    return a;
}
constexpr int v8 = mula(2147483647);  // error
constexpr int shl(int a, int b) { return a << b; }
constexpr int v9 = shl(1, 32);  // error
constexpr int v10 = shl(1, -1);  // error
constexpr int v11 = shl(-1, 3);
constexpr int v12 = shl(3, 31);
constexpr int dv(int a, int b) { return a / b; }
constexpr int v13 = dv(-2147483647 - 1, -1);  // error
constexpr int v14 = dv(1, 0);  // error
constexpr int md(int a, int b) { return a % b; }
constexpr int v15 = md(-2147483647 - 1, -1);  // error
constexpr long long ll(long long a) { return a * a; }
constexpr long long v16 = ll(1ll << 40);  // error
static_assert(ll(1ll << 40) != 1);  // error
enum E { e1 = f(1), e2 = 2147483647 + 1, e3 = g(1) };  // error
struct B {
    int b : f(1);  // error
    int c : g(1);  // error
    static constexpr int m = f(1);  // error
};
void sw(int i) {
    switch (i) {
        case f(1):  // error
            break;
        case g(1):  // error
            break;
    }
}
constexpr int powers(int n) {
    int s = 1;
    for (int i = 0; i < n; ++i) s *= 3;
    return s;
}
static_assert(powers(3) == 27);
constexpr int v17 = powers(40);  // error
static_assert(powers(40) != 0);  // error
constexpr short sh(short a) { return a + 1; }
constexpr short v18 = sh(32767);
constexpr short sh2(short a) {
    ++a;
    return a;
}
constexpr short v19 = sh2(32767);
constexpr int cv(unsigned a) { return int(a * 16777619u); }
constexpr int v20 = cv(2166136261u);
constexpr int fl(double d) { return (int)d; }
constexpr int v21 = fl(1e20);  // error
constexpr double fdiv(double a) { return a / 0.0; }
constexpr double v22 = fdiv(1);  // error
void ifc() {
    if constexpr (f(1) < 0) {  // error
    }
    if constexpr (g(1)) {  // error
    }
}
consteval int cf(int a) { return a + 2147483647; }
int cc = cf(1);  // error
consteval int cg(int a) {
    if (a) throw 1;
    return a;
}
int cd = cg(1);  // error
constinit int ci = f(1);  // error
int nc(int a) noexcept(f(1) < 0);  // error
struct A {
    int v;
    constexpr A(int a) : v(a + 2147483647) {}
};
constexpr A v23(1);  // error
constexpr A v24[2] = {A(0), A(1)};  // error
constexpr int v25 = A(1).v;  // error
struct S1 {
    static constexpr int a = f(1);  // error
};
struct S2 {
    static constexpr int a = g(1);  // error
};
struct S3 {
    static constexpr A a = A(1);  // error
};
struct S4 {
    static constexpr A a[2] = {A(0), A(7)};  // error
};
constexpr int ar1[2] = {f(1), 0};  // error
constexpr int ar2[2] = {g(1), 0};  // error
constexpr A b1[1] = {7};  // error
template <int N>
void t1() {
    constexpr int x = f(N);  // error
}
template void t1<1>();
template <int N>
void t2() {
    constexpr int x = g(N);  // error
}
template void t2<1>();
template <int N>
void t3() {
    static_assert(f(N) != 0);  // error
}
template void t3<1>();
template <int N>
void t4() {
    static_assert(g(N));  // error
}
template void t4<1>();
int u5 = T5<1>::a;  // error
int u6 = T6<1>::a;  // error
template <int N>
struct T7 {
    static_assert(g(N));  // error
};
T7<1> u7;
int u9 = v9<1>;  // error
template <int N>
void t10() {
    constexpr A x(N);  // error
}
template void t10<7>();
template <int N>
void t11() {
    if constexpr (g(N)) {  // error
    }
}
template void t11<1>();
template void t12<1>();  // error
auto lam = [](int a) {
    if (a) throw 1;
    return a;
};
constexpr int v13 = lam(1);  // error
static_assert(lam(1));  // error
void loc() {
    constexpr int a = f(1);  // error
    constexpr A b(7);  // error
    static constexpr int c = g(1);  // error
    constexpr int d[2] = {g(1)};  // error
    static_assert(f(1));  // error
}
void loc2() {
    constexpr auto x = [](int a) { return a + 2147483647; }(1);  // error
    constexpr auto y = [](int a) {  // error
        if (a) throw 1;
        return a;
    }(1);
}
struct M {
    int k;
    constexpr int get() const { return k * 2; }
    constexpr M& add(int n) {
        k += n;
        return *this;
    }
    constexpr int operator[](int i) const {
        if (i > 2) throw 1;
        return k;
    }
    constexpr operator int() const { return k + 1; }
};
constexpr int v14 = M{2147483647}.get();  // error
constexpr int v15 = M{1}.add(2147483647).k;  // error
constexpr int v16 = M{1}[3];  // error
constexpr int v17 = M{2147483647};  // error
constexpr M v18 = M{1}.add(2147483647);  // error
constexpr int cond(int a) { return a > 5 ? throw 3 : a; }
constexpr int v19 = cond(6);  // error
constexpr int comma(int a) { return a > 5 ? throw 3, 1 : a; }
constexpr void vf(int a) {
    if (a) throw 1;
}
constexpr int v20 = (vf(1), 3);  // error
constexpr int rec(int n) { return n == 0 ? throw 1 : rec(n - 1); }
constexpr int v21 = rec(5);  // error
constexpr int sw(int a) {  // error
    switch (a) {
        case 1:
            return 2;
        default:
            throw 1;
    }
}
constexpr int v22 = sw(3);  // error
constexpr int asr(int a) { return a == 1 ? 1 : (throw "bad", 0); }
constexpr int v23 = asr(3);  // error
constexpr unsigned long long big = 1ull << 64;  // error
constexpr int v24 = 1 << 32;  // error
constexpr long v25 = 2147483647L * 2;  // error
constexpr int v26 = -(-2147483647 - 1);  // error
constexpr int abs1(int a) { return a < 0 ? -a : a; }
constexpr int v27 = abs1(-2147483647 - 1);  // error