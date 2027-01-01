class A {
    typedef int T;
    static const int n = 1;
    static int v;
    struct In {};
    friend struct F;
};
template <class X> void a() { typename X::T x = 0; (void)x; } // error
template <class X> struct B { typename X::T x; }; // error
template <class X> void c() { if constexpr (X::n == 1) {} } // error
template <class X> void d() { (void)sizeof(typename X::In); } // error
template <class X> void e() { int y = X::n; (void)y; } // error
void g() { a<A>(); c<A>(); d<A>(); e<A>(); }
B<A> b;
bool p = noexcept(A::v); // error
struct F {
    template <class X> void m() { typename X::T t = X::n; (void)t; }
    void go() { m<A>(); }
    bool q = noexcept(A::v);
};
class P { protected: typedef int T; static const int n = 2; };
struct Q : P { using P::T; using P::n; };
template <class X> void h() { typename X::T x = X::n; (void)x; }
void i() { h<Q>(); }
template <class X> struct R : P { typename X::T y = X::n; };
R<P> r;
