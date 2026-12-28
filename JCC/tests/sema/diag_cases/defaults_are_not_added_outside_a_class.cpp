struct S {
    S(int);
    S(int, int);
    void f(int, int);
};
S::S(int = 1) {} // error
S::S(int a, int b = 1) {}
void S::f(int a = 1, int b = 2) {}
template <class T> struct X {
    struct Inner { void g(int); };
};
template <class T> void X<T>::Inner::g(int = 17) {} // error
struct D {
    D(const D& = D()) = default; // error
    D(int = 0);
};
template <class T> struct O { struct S { void f(int); }; };
template <> struct O<int>::S { void f(int); };
void O<int>::S::f(int = 1) {}
template <> void X<int>::Inner::g(int = 17) {} // error
