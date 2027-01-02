template<int I>
struct A {
    void f();
    static int v;
};
void A<0>::f() {} // error
int A<1>::v = 0; // error
template<> void A<2>::f() {}
template<int I>
struct B {
    void f();
};
template<>
struct B<0> {
    void f();
};
void B<0>::f() {}
struct bar { int x; };
struct foo : bar {
    void x();
    using bar::x; // error
};
template<void[]> struct C; // error
template<class T> struct D { static const T i = 0; }; // error
D<void> d;
template<class T> struct Seq {};
template<class T> struct Builder;
template<>
struct Builder<Seq<int>> {
    void add();
};
inline void Builder<Seq<int>>::add() {}
