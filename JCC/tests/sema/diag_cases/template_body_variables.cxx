// A variable in a template's body whose class no parameter has a part in is made as the body is read.
class P {
    P();
public:
    P(int);
};
struct D { D(int); };
struct X { X() = delete; X(int); X(const X&) = delete; };
struct A { virtual void f() = 0; };
template<class T> void g() {
    P a; // error
    D b; // error
    D c(1, 2); // error
    X d; // error
    X e(1);
    X f = e; // error
    A h; // error
    void v; // error
    P i(1);
    D j(2);
}
struct E { E(int = 0); };
template<class T> void g2(T t) {
    E a;
    D b(t);
    D c(T::v);
    D d(sizeof(T));
    E e = a;
}
class Q { Q(); friend struct F; };
struct F {
    template<class T> void g() { Q q; }
};
