struct R {};
typedef unsigned long long sz;
using V = void;
template <class T> struct A { void f() override; };  // error
template <class T> struct B { virtual void f() override; };  // error
template <class T> struct C final { void f() final; };  // error
struct Base { virtual void f(); };
template <class T> struct D : Base { void f() override; };
template <class T> struct E : T { void f() override; };
template <class T> struct F { virtual void f() = 0; virtual void g() final; };
template <class T> struct G {
    R r() { return; }  // error
    int* p() { return; }  // error
    sz n() { return; }  // error
    V v() { return; }
    T t() { return; }
    T* q() { return; }
    void d() { return; }
    operator V*() const { return; }  // error
};
struct H {
    operator int() { return; }  // error
};
using Nothing = void;
struct ToNothing { operator Nothing() { return; } };
struct ToConstNothing { operator const void() { return; } };
struct ToPointer { operator Nothing*() { return; } };  // error
struct ToPlaceholder { operator auto() { return; } operator decltype(auto)() const { return; } };
struct ToDeclared { operator Nothing(); operator long(); };
ToDeclared::operator Nothing() { return; }
ToDeclared::operator long() { return; }  // error
