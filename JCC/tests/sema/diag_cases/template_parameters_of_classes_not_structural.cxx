// A template parameter of a class is of one whose bases and members are all public and not mutable, and so are theirs.
struct Hidden {
    constexpr Hidden() {}

private:
    int k = 0;
};
struct Open {
    int k = 0;
};
template <class A, class B>
struct Pair {
    A first;
    B second;
};
struct FromHidden : private Open {};
struct Members : Open {
    int k[2];
    union {
        int u;
        float f;
    };
    const char* p;
    int& r;
    static int x;

private:
    static int y;
    int f();  // error
    using type = int;
};
struct Changing {
    mutable int m;
};
struct ToRvalue {
    int&& r;
};
struct Array {
    Hidden h[2];
};
template <class T>
struct Protected {
protected:
    T t;
};
template <Open P> struct A1;
template <Hidden P> struct A2;  // error
template <const Hidden P> struct A3;  // error
template <Pair<int, int> P> struct A4;
template <Pair<int, Hidden> P> struct A5;  // error
template <FromHidden P> void a6();  // error
template <Members P> void a7();
template <Changing P> int a8 = 1;  // error
template <ToRvalue P> using A9 = int;  // error
template <Array P> struct B1;  // error
template <Protected<int> P> struct B2;  // error
template <Hidden* P, Hidden& R> struct B3;
template <class T, Pair<T, Hidden> P> struct B4;
template <template <Hidden> class X> struct B5;  // error
struct Outer {
    template <Hidden P> void f();  // error
    template <Hidden... P> struct G;  // error
};
auto lambda = []<Hidden P>() {};  // error
template <auto V> struct Any {};
template <class T, T V> struct Typed {};
template <auto V> void any();
using C1 = Any<Open{}>;
using C2 = Any<Hidden{}>;  // error
using C3 = Any<Pair<int, Open>{}>;
using C4 = Any<Pair<int, Hidden>{}>;  // error
using C5 = Typed<Open, Open{}>;
Any<Hidden{}> c6;  // error
void g() {
    any<Open{}>();
    any<Hidden{}>();  // error
}
// An array of them is a pointer as a parameter.
struct HiddenPart { int x; private: int y; };
template <HiddenPart parts[2]> struct TakesPointer {};
