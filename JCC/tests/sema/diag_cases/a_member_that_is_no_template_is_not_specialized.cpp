struct A {
    void f();
    static void g(int);
};
template <> void A::f() {} // error
struct B {
    template <class T> void f(T);
};
template <> void B::f(int) {}
template <class T> struct C { void f(); };
template <> void C<int>::f() {}
template <class T> struct D { struct E { void f(); }; };
template <> void D<int>::E::f() {}
struct V { static int v; int w; int operator+(int); };
template <> int V::v = 1; // error
template <> int V::operator+(int) { return 0; } // error
struct Around { struct In { void f(); }; };
template <> void Around::In::f() {} // error
template <class T> struct W { static int v; };
template <> int W<int>::v = 1;
