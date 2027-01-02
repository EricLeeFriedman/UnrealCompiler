// "A()" of a class template none of whose arguments can be had from nothing.
template<class T> struct A {};
void g(int);
void f() {
    A(); // error
}
void h() {
    throw A(); // error
}
template<class T = int> struct B {};
void i() { B(); auto p = new B(); (void)p; }
template<class T> struct C { C() {} };
C() -> C<int>;
void j() { C(); }
template<class... T> struct D {};
void k() { D(); }
template<class T> struct E { static E make() { return E(); } };
void l() { E<int>::make(); }
