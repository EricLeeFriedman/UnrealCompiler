// Lists in braces given to operators and to calls of objects, and conversion functions that are deleted.
enum E0 { e0 }; enum class K { k }; struct D { operator E0() = delete; }; struct B { operator bool() = delete; }; struct V { operator E0() const; };
void g(int); void g2(bool); void h(const int&);
struct A { A() {} }; struct A2 { A2() {} };
struct Q { void operator+=(A); void operator+=(A2); int operator[](A); int operator[](A2); int operator()(A); int operator()(A2); void operator-=(int); int operator[](int); };
void t(D d, B b, V v, Q q, int* p, int n) {
    g(d); // error
    g(b); // error
    g2(b); // error
    h(d); // error
    n = d; // error
    int i = b; // error
    int j{d}; // error
    (void)static_cast<int>(d); // error
    g(v);
    n = v;
    q += {}; // error
    q[{}];
    q({}); // error
    q -= {4};
    q -= {p}; // error
    q[{4}];
    q[{p}]; // error
    n += {4};
    n += {p}; // error
    n += {1.5}; // error
    p += {}; // error
    p[{1}]; // error
    p[{}]; // error
}
void narrowed(int n, double d, unsigned u, bool b) {
    n = {1.5}; // error
    n = {d}; // error
    n = {u}; // error
    d = {n}; // error
    b = {5}; // error
    n = {7u};
    n = {};
    b = {1};
    u -= {n}; // error
    u -= {3};
}
template <class T> constexpr auto f(T a) { if constexpr (requires { a += {}; }) return 1; else return 'a'; }
template <class T> constexpr auto h(T a) { if constexpr (requires { a[{}]; }) return 1; else return 'a'; }
template <class T> constexpr auto k(T a) { if constexpr (requires { a({}); }) return 1; else return 'a'; }
template <class T> constexpr auto c(T a) { if constexpr (requires { K(a); }) return 1; else return 'a'; }
struct XK { explicit operator K() const; };
void asked(Q q, D d, int* p, int n, XK x) {
    static_assert(sizeof(f(n)) == 4 && sizeof(f(p)) == 1 && sizeof(f(q)) == 1 && sizeof(h(p)) == 1 && sizeof(h(q)) == 4 && sizeof(k(q)) == 1 && sizeof(c(x)) == 4 && sizeof(c(d)) == 1);
}
