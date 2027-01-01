class A {
    typedef int T;
    static int s;
    static const int v = 1;
    int c;
    friend void g(A*);
    friend struct F;
};
decltype(A::s) x; // error
using U = decltype(A::s); // error
template <class X = A::T> struct S {}; // error
template <int N = A::v> struct R {}; // error
template <class X = A::T> void f() {} // error
void g(A* a) { decltype(a->c) y = 0; (void)y; }
void h(A* a) { decltype(a->c) y = 0; (void)y; } // error
void i() { decltype(A::s) y = 0; (void)y; } // error
struct F {
    template <class X = A::T> struct Q {};
    decltype(A::s) m;
};
class B {
    int c;
public:
    typedef int T;
    int d;
    void m(B* b) { decltype(b->c) y = 0; (void)y; }
};
template <class X = B::T> struct Q {};
void j(B* b) { decltype(b->d) y = 0; (void)y; }
class C {
protected:
    static int st;
    int ob;
};
class D : C {
    void m(C* c) { decltype(c->st) y = 0; (void)y; }
    void n(C* c) { decltype(c->ob) y = 0; (void)y; }  // error
};
