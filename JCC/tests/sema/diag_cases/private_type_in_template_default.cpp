// A default template argument is checked for access as a declaration is.
class C {
    typedef int T;
    struct N {};
    template <class U = T> void f();
    template <class U = C::T> struct In {};
    template <class U = N> static void g();
};
template <class U = C::T> struct D {}; // error
class E { protected: typedef int P; };
class F : E { template <class U = E::P> void m(); template <class U = P> struct X {}; };
