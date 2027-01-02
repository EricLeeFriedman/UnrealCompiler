// "new X::c" and "(X::c*)p" of a private type, in bodies and initializers; not where the members of X may be used.
class X {
    struct c { int v; };
    static int s;
    friend void fr();
    void mem();
protected:
    struct p {};
public:
    struct d {};
};
template <class T> void h() {}
void g() {
    (X::c*)0; // error
    static_cast<X::c*>(nullptr); // error
    new X::c; // error
    auto v = X::c{1}; // error
    h<X::c>(); // error
    (void)sizeof(X::p); // error
    new X::d;
    h<X::d>();
}
int q = sizeof(X::c); // error
void fr() { new X::c; }
void X::mem() { auto l = [] { new X::c; }; }
int X::s = sizeof(X::c);
struct D : X { void f() { new D::p; } };
// (A class defined in a body has its own access.)
void locals() {
    class A { class B; class C; };
    class A::B { friend class C; typedef int i; };
    class A::C { A::B::i j; };
}
