// "auto" in a declarator that the initializer has no type for, and declarations that are right.
namespace std {
template <class T>
struct initializer_list {
    const T* b;
    decltype(sizeof 0) n;
    const T* begin() const { return b; }
    const T* end() const { return b + n; }
};
}  // namespace std

const auto* p1 = {"a"};  // error
const auto& r2 = {1, 2};
auto&& r3 = {1, 2};
auto* p2 = 3;  // error
int v;
double dd;
auto* p3 = &v;
auto* p4 = v;  // error
auto** p5 = &v;  // error
auto& r4 = 3;  // error
const auto& r5 = 3;
auto& r6 = v;
auto a1 = {1, 2.0};  // error
auto a2 = {};  // error
auto a3{1, 2};  // error
auto a4{};  // error
auto a5 = {{1}};  // error
auto* p6 = nullptr;  // error
auto* p7 = "x";
auto (*fp)(int) = &v;  // error
int ff(int);
auto (*fq)(int) = &ff;
auto (*fr)(int) -> int = ff;
auto x1 = 1, y1 = 2.0;  // error
auto x2 = 1, *y2 = &v;
decltype(auto) d1 = {1};  // error
decltype(auto) d2 = v;
struct S {
    int a;
};
S s;
auto* p8 = s;  // error
auto& [q1] = 3;  // error
auto [q2] = s;
void g(int o, int (&ar)[3]) {
    auto* z = ar;
    auto* z2 = o;  // error
    auto& z3 = o + 1;  // error
    auto*& z4 = z;
    auto*& z5 = &o;  // error
    const auto* z6 = {ar};  // error
    for (auto* e : ar);  // error
    for (auto& e : ar);
    static auto* w = o;  // error
    if (auto* t = o) {  // error
    }
    if (auto* t = ar) {
    }
    new auto(1);
    new auto{1};
    new auto(1, 2);  // error
    new auto{1, 2};  // error
    new auto*(&o);
    new auto;  // error
    auto l = [i = {1}] {};
}
template <class T>
void h(T t) {
    auto* z = t;  // error
    auto& y = 3;  // error
}
void hh() {
    h(&v);
    h(1);
}
auto nr() { return {1}; }  // error
auto* nr2() { return 1; }  // error
auto& nr3() { return 1; }  // error
auto* nr4() { return &v; }
namespace fits {

struct S {
    int a;
    int m();
    S* operator->();
    operator int*();
};
int v;
int ar[3];
int ar2[2][3];
void ff();
void ff(int);
int gg(int);
const int cv = 1;
S s;
auto* a1 = ar;
auto* a2 = gg;
auto* a3 = &gg;
auto (*a4)(int) = gg;
auto (*a5)(int) = &gg;
auto (*a6)[3] = ar2;
auto (*a7)[3] = &ar;
auto (&a8)[3] = ar;
const auto* a9 = &v;
const auto* const a10 = &cv;
auto** a11 = &a1;
auto* const* a12 = &a1;
auto* const& a13 = &v;
auto*& a14 = a1;
auto*&& a15 = &v;
auto*&& a16 = static_cast<int*&&>(a1);
auto S::*b1 = &S::a;
auto (S::*b2)() = &S::m;
auto (*b3)(int) = static_cast<void (*)(int)>(ff);
auto* b4 = "x";
auto* b5 = L"x";
auto* b6 = new int;
auto* b7 = &s;
auto* b8 = (void*)0;
auto* b9{&v};
auto* b10(&v);
auto (*b11)(int){gg};
void (*b12)(int) = ff;
auto* c1 = +[](int a) { return a; };
auto (*c2)(int) = +[](int a) { return a; };
auto c3 = [](int) {};
auto (*c4)(int) -> int = gg;
static constexpr auto* c5 = ar;
constinit auto* c6 = ar;
typedef int T3[3];
T3 t3;
auto* c7 = t3;
auto* c8 = &t3;
auto*& c9 = *&a1;
auto* volatile c10 = &v;
auto* __restrict c11 = &v;
decltype(auto) c12 = (v);
decltype(auto) c13{v};
auto c15{1};
struct St {
    static constexpr auto* p = "abc";
    static inline auto* q = &v;
    static constexpr auto arr = 3;
};
template <class T>
struct Tm {
    static inline auto* p = &v;
    T t;
    auto* f() { return &t; }
    const auto* g() const { return &t; }
    auto** h() {
        static T* x;
        return &x;
    }
    auto k() { return nullptr; }
};
template struct Tm<int>;
auto* f1() { return &v; }
auto* f2() { return ar; }
auto* f3() { return gg; }
const auto* f4(int a) {
    if (a) return &cv;
    return &cv;
}
auto* f5() { return "x"; }
auto* f6(int n) { return n ? f1() : f2(); }
template <class T>
auto* f7(T& t) {
    return &t;
}
auto* f8() { return f7(v); }
template <class T>
auto* f9(T t) {
    if constexpr (sizeof(T) == 4)
        return new T(t);
    else
        return new int;
}
auto* f10() { return f9(1); }
auto* f11() { return f9('a'); }
auto* f12() { return (int*)nullptr; }
auto* f13() {
    struct L {
        int a;
    };
    static L l;
    return &l;
}
void g(S* p, int (&r)[3], int n, int q[]) {
    S* ps[3];
    for (auto* e : ps) (void)e;
    for (const auto* e : ps) (void)e;
    for (auto*& e : ps) (void)e;
    for (auto& [x] : *&ps[0] ? *(S(*)[2])p : *(S(*)[2])p) (void)x;
    if (auto* t = p) {
    }
    while (auto* t = q) break;
    switch (auto t = n) {}
    if (auto* t = p; t) {
    }
    for (auto* i = q; i != q + n; ++i) {
    }
    static auto* w = &n;
    auto* a = p->a ? p : p;
    auto* u = r;
    auto *o = p, *o2 = o;
    auto [x1] = *p;
    auto* o3 = static_cast<S*>(p);
    auto* o4 = q + 1;
    auto* o5 = &r;
    auto* o6 = &r[1];
    auto* o7 = *&p;
    auto l = [&](auto* z, auto&&... zs) {
        auto* k = z;
        auto* m = &n;
        return k;
    };
    l(p);
    l(q, 1);
    l("a");
    auto* o8 = l(p);
}
}  // namespace fits
