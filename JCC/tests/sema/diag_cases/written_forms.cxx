// Forms of declarations and statements that are wrong whatever their names mean.
namespace bad1 { struct S { const int : 0; }; }  // error
namespace bad2 { inline struct S {} ; }  // error
namespace bad3 { template<class T> void f2() {} template<> void f2<int>(); template<> void f2<int>() = delete; }  // error
namespace bad4 { template<class T> void f3(T); template<class T> struct C { friend void f3<T>(T) {} }; }  // error
namespace bad5 { template<class T> void f(T); struct S { template<> friend void f<>(int) {} }; }  // error
namespace bad6 { template<template<> class C> class D; }  // error
namespace bad7 { int a; int & &&ar = a; }  // error
namespace bad9 { typedef int A; struct A a; }  // error
namespace bad10 { struct A {}; void f() { A a = a; }; template<class T> void g(){ } void h() { auto a = a; } }  // error
namespace bad11 { auto j() -> enum { e3 }; }  // error
namespace bad12 { void f() { goto l; try { l: ; } catch (...) {} } }  // error
namespace bad13 { void f() { new auto ({1,2,3}); } }  // error
namespace bad14 { void f() { __leave; } }  // error
namespace bad15 { void f() { bool signed; } }  // error
namespace bad16 { struct Z { struct Z {}; }; }  // error
namespace bad17 { namespace A {} void f() { A = 0; } }  // error
namespace bad19 { template <class T> using foo = struct foo { int x; }; }  // error
namespace bad20 { [[noreturn()]] void f(); }  // error

namespace valid {
struct S { int : 3; unsigned : 0; };
inline namespace N {} struct T {} inline t;
template <class T> void f2() {} template <> void f2<int>() = delete;
template <template <class> class C> class D;
int a; int&& rr = 1; int& lr = a; void g(int&&, int*&);
class C { [[nodiscard]] friend bool operator<(C, C) { return true; } };
typedef struct X {} X; struct X x; class Y; class Y* py;
void g2(); void f() { __try { if (1) __leave; } __finally { g2(); } __try { __try { } __except (1) { } __leave; } __except (1) {} }
struct A { struct B {}; };
void h() { signed char c = 0; unsigned u = 0; bool b = false; (void)c; (void)u; (void)b; }
extern const int __declspec(selectany) k1 = 1; int __declspec(selectany) k2 = 1;
void j() { new auto (1); new auto{2}; }
void jump(int i) { try { goto l; l: ; } catch (...) { } if (i) goto out; out: ; }
}

namespace linkage { extern const int e1; const int __declspec(selectany) e1 = 1; extern const int e2; const __declspec(selectany) int e2 = 2; }

namespace hidden { struct A { int x; }; namespace in { template <class T> void A(); inline int f() { struct A a; a.x = 0; return a.x; } } }
