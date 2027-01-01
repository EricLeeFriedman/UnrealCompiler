// predefines: #define _MSVC_LANG 202002L
struct A { friend void g() requires true; }; // error
struct A2 { friend void h() requires true {} }; // error
template<class T> struct B { friend void g(B) requires true {} }; B<int> b;
struct C { template<class T> friend void g(T) requires true; };
template<class T> struct D { void f() requires true; }; template<class T> void D<T>::f() requires true {}
