struct T {};
struct N { operator int() const; };
struct B : N {};
template <class X> struct U {};
template <class X> struct S {
    static constexpr bool v = T{}; // error
    static const int w = T(); // error
    int m = T{}; // error
    int n = N{};
    int b = B{};
    int dependent = U<X>{};
    void f() { int x = T{}; (void)x; } // error
};
template <class X> void g() { int y = N{}; (void)y; }
