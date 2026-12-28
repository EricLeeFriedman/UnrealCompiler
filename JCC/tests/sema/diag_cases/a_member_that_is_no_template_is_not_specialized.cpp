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
