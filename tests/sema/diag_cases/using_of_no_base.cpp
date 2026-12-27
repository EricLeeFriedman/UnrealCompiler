struct B { int q; void f(); enum { e }; };
struct U { int x; void g(); enum { u }; };
struct V : B { using U::x; };  // error
struct W : B { using U::g; };  // error
struct Y : B { using B::q; using U::u; };
struct M : Y { using B::f; };
typedef B Alias;
struct Z : B { using Alias::q; };
namespace N { int n; }
struct T { int t; };
template <class X> struct D : X { using X::t; };
D<T> d;
