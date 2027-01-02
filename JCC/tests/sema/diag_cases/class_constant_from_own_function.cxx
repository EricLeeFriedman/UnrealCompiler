// A function defined in a class cannot be called for a constant while the class is not yet whole.
struct A {
    static constexpr int f() { return 4; }
    static constexpr int n = f();  // error
};
struct B {
    static constexpr int size() { return 4; }
    int a[size()];  // error
};
struct C {
    static constexpr int f() { return 4; }
    static_assert(f() == 4, "");  // error
};
struct D {
    static constexpr int f() { return 4; }
    enum { E = f() };  // error
};
struct F {
    static constexpr int f() { return 4; }
    static const int v = f();  // error
};
constexpr int free_function() { return 1; }
struct Fine {
    static constexpr int later();
    static constexpr int f() { return 1; }
    static constexpr int n = free_function();
    static constexpr int m = sizeof(f());
    static constexpr int o = sizeof f() + sizeof -f();
    static constexpr bool p = __builtin_constant_p(f());
    static constexpr int q = __builtin_choose_expr(1, 2, f());
    static inline int e = f();
    decltype(f()) x;
    int y = f();
    void g(int = f());
    void h() { static_assert(f() == 1, ""); }
    static const int w;
};
const int Fine::w = Fine::f();
struct Derived : A {};
struct G { static constexpr int f() { return 1; } };
struct H : G { static constexpr int v = f(); };
template <class T> struct I {
    static constexpr int f() { return 1; }
    static constexpr int v = f();
};
