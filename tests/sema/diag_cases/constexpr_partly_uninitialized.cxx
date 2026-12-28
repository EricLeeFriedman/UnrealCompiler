// A constexpr object is given all of its value.
namespace n0 { struct Foo { int a; constexpr Foo() {} }; constexpr Foo f; } // error
namespace n1 { struct B { int b; constexpr B() {} }; struct D : B { constexpr D() {} }; constexpr D d; } // error
namespace n2 { struct A { int a[2]; constexpr A() {} }; constexpr A a; } // error
namespace n3 { struct I { int x; }; struct O { I i; constexpr O() {} }; constexpr O o; } // error
namespace n4 { struct A { int* p; int b = 1; constexpr A() {} }; constexpr A a; } // error
namespace n5 { struct Foo { int a; constexpr Foo() {} }; void f() { constexpr Foo x; } } // error
namespace n6 { struct Foo { int a, b; constexpr Foo() : a(0) {} }; constexpr Foo f; } // error
namespace n7 { struct Foo { int a = 1; constexpr Foo() {} }; constexpr Foo f; }
namespace n8 { struct G { int a; int b[2]; constexpr G() : a(0), b{} {} }; constexpr G g; }
namespace n9 { struct G { int a; constexpr G() { a = 1; } }; constexpr G g; }
namespace n10 { struct G { int a; constexpr G(int x) : a(x) {} constexpr G() : G(1) {} }; constexpr G g; }
namespace n11 { struct G { union { int a; float f; }; constexpr G() : a(0) {} }; constexpr G g; union U { int a; int b; constexpr U() : a(1) {} }; constexpr U u; }
namespace n12 { struct E {}; struct F : E { E e; constexpr F() {} }; constexpr F f; }
namespace n13 { struct B { int b; constexpr B() : b(0) {} }; struct D : B { constexpr D() : B() {} }; constexpr D d; struct D2 : B { constexpr D2() {} }; constexpr D2 d2; }
namespace n14 { struct I { int x = 0; }; struct O { I i; constexpr O() {} }; constexpr O o; }
namespace n15 { struct I { int x = 2; constexpr I() = default; }; constexpr I i; }
namespace n16 { struct S { static int s; static constexpr int t = 1; constexpr S() {} }; constexpr S v; }
namespace n17 { struct S { int a; constexpr S(int v = 0) : a(v) {} }; constexpr S v; }
namespace n18 { struct Foo { int a; }; constexpr Foo f{}; constexpr Foo g = {}; }
namespace n19 { template<class T> struct W { T v; constexpr W() : v() {} }; constexpr W<int> w; }
namespace n20 { template<class T> struct W { T v{}; }; struct O { W<int> w; constexpr O() {} }; constexpr O o; }
// (Also an array of no elements.)
namespace n99 { struct Y { char a[0]; constexpr Y() {} }; constexpr Y y; }
// (And a constructor that has another do it, by whichever name of the class.)
namespace n21 { struct Q { int a; typedef Q Self; constexpr Q(int x) : a(x) {} constexpr Q() : Self(1) {} }; constexpr Q q; struct R { int a; constexpr R(int x) : a(x) {} constexpr R() : n21::R(1) {} }; constexpr R r; }
namespace n22 { struct B { int b; constexpr B(int x) : b(x) {} }; struct D : B { int a; constexpr D() : B(1) {} }; constexpr D d; } // error
namespace n23 { struct A { int : 3; int a; constexpr A() {} }; constexpr A a; } // error
