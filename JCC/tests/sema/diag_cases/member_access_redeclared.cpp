// A member is declared again with the access it had. And a class may name itself again in a qualified name.
struct X {
public:
    class A;
private:
    class A {}; // error
};
struct Y {
    struct A;
    struct A {};
private:
    class B;
    class B {};
    friend class A;
};
template<class T> struct Z { static int x; void f(); };
template<class T> int Z<T>::Z::x = 0;
template<class T> void Z<T>::Z::f() {}
