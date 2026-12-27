// Templates declared, specialized and defined in ways that are not allowed, and the same forms where they are.
namespace n1 { template<class T, class U = int> struct A; template<class T = char, class U> struct A {}; A<> a; }
namespace n2 { template<class T = int, class U> void f(U) {} void g() { f(1); } }
namespace n3 { template<class... T, class U> void f(U, T...) {} void g() { f(1); } }
namespace n4 { template<class T, class U> struct A {}; template<class... T, class U> struct A<U(T...), void> {}; }
namespace n5 { template<class T, class U> constexpr int v = 0; template<class T> constexpr int v<T, int> = 1; int x = v<char, int>; }
namespace n6 { template<class T> struct B; struct C { template<class> friend struct B; friend class D; }; template<class T = int> struct B {}; template<class U> struct B; }
namespace n7 { template<class T, int N> struct A {}; template<class T, int N> struct A<T[N], (N > 1) ? 1 : 0> {}; }
namespace n8 { template<class T> struct V {}; template<class T, class U = void> struct A {}; template<class T> struct A<V<V<T>>> {}; }
namespace n9 { template<int N, int M> struct A {}; template<int N> struct A<N, sizeof(char[N])> {}; }
namespace n10 { template<class T> struct A {}; template<> struct A<char> {}; template struct A<char>; }
namespace n11 { template<class T> struct A { void f(); static int s; template<class U> void g(U); A(); ~A(); struct In { void h(); }; };
template<class T> void A<T>::f() {} template<class T> int A<T>::s = 0; template<class T> template<class U> void A<T>::g(U) {} template<class T> A<T>::A() {} template<class T> A<T>::~A<T>() {} template<class T> void A<T>::In::h() {} }
namespace n12 { template<class T> struct A { void f(); }; template<> struct A<int> { void g(); }; void A<int>::g() {} template<> void A<char>::f() {} }
namespace n13 { struct O { template<class T> struct I { void f(); template<class U> void g(); }; }; template<class T> void O::I<T>::f() {} template<class T> template<class U> void O::I<T>::g() {} }
namespace n14 { template<template<class> class X, int N> struct A { void f(); }; template<template<class> class X, int N> void A<X, N>::f() {} }
namespace n15 { namespace N { template<class T> struct A { void f(); }; } template<class T> void N::A<T>::f() {} }
namespace n16 { template<class T> struct A { template<class U> struct B { void f(); }; }; template<class T> template<class U> void A<T>::B<U>::f() {} }
namespace n17 { struct A { template<class T> void f(T) {} }; template<> void A::f<int>(int) = delete; }
namespace n18 { struct A { A(const A&) = delete; void f() = delete; }; void g() = delete; }
namespace n19 { template<class T> struct A { ~A(); }; template<> struct A<int> { ~A(); }; A<int>::~A() {} }
namespace n20 { template<class T> struct A {}; void f() { struct A {}; } }
namespace n21 { template<class T> struct A { struct B; }; template<> struct A<int>::B {}; }
namespace n22 { template<class T> void f(T) {} template<class T> struct A { friend void f<T>(T); friend void f<>(int); }; }
namespace n23 { struct B { virtual void f() = delete; }; struct A : B { void f() = delete; }; }
namespace n24 { struct B { virtual void f(int); }; struct A : B { void f(int) override; void f(float) = delete; }; }
namespace n25 { template<class... T, class U> struct A {}; }  // error
namespace n26 { template<class T = int, class U> struct A {}; }  // error
namespace n27 { template<class T = int> struct A; template<class T = int> struct A {}; }  // error
namespace n28 { template<class T> struct A; template<int N> struct A {}; }  // error
namespace n29 { template<class T> struct A; template<class T, class U> struct A {}; }  // error
namespace n30 { template<class T> struct A {}; struct A {}; }  // error
namespace n31 { template<class T> struct A {}; template<class T = int> struct A<T*> {}; }  // error
namespace n32 { template<class T> struct A {}; template<class T, class U> struct A<T*> {}; }  // error
namespace n33 { template<class T, class U> void f() {} template<class T> void f<T, int>() {} }  // error
namespace n34 { template<class T> struct A; template struct A<int>; }  // error
namespace n35 { template<class T> struct A {}; void f() { template struct A<int>; } }  // error
namespace n36 { template<class T> struct A {}; void f() { template<> struct A<int> {}; } }  // error
namespace n37 { void f() { template<class T> struct A {}; } }  // error
extern "C" { template<class T> struct A {}; }  // error
template<class T> struct OfC {};
extern "C" { template struct OfC<int>; extern template struct OfC<char>; }
namespace n39 { struct A { template<class T> concept C = true; }; }  // error
namespace n40 { template<class T> concept C = true; template<class T> concept C = true; }  // error
namespace n41 { template<class T> struct A {}; struct A<int> {}; }  // error
namespace n42 { struct B {}; template<> struct B {}; }  // error
namespace n43 { template<class T> struct A { void f(); }; void A::f() {} }  // error
namespace n44 { template<class T> struct A { void f(); }; template<class T, class U> void A<T>::f() {} }  // error
namespace n45 { template<class T> struct A { void f(); }; template<class T = int> void A<T>::f() {} }  // error
namespace n46 { struct A { void f(); }; void A::f() = delete; }  // error
namespace n47 { struct B { virtual void f(); }; struct A : B { void f() = delete; }; }  // error
namespace n48 { struct B {}; struct A { ~B(); }; }  // error
