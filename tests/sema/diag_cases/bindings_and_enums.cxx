// Private constructors through braces, enumerations, structured bindings, constants and deduced types that are wrong.
namespace bad1 { class A { A() = default; }; A a{}; }  // error
namespace bad2 { class A { A(); }; A a = {}; }  // error
namespace bad3 { struct A {}; void f(enum { e2 } x); }  // error
namespace bad4 { enum { e3 } g() { return e3; } }  // error
namespace bad5 { struct A { explicit operator int(); }; void x() { switch (A()) { default: break; } } }  // error
namespace bad6 { template <class T> struct A { A(T); }; template <class T> A(T) -> A<T>; A a = a; }  // error
namespace bad7 { struct Z {}; enum E : Z; }  // error
namespace bad8 { void f() { int a[1] = {}; constexpr auto [x] = a; } }  // error
namespace bad9 { void f() { auto [x]; } }  // error
namespace bad10 { void f() { int a[2] = {}; auto [x, x] = a; } }  // error
namespace bad11 { struct P { private: int a; }; void f() { P p; auto [x] = p; } }  // error
namespace bad12 { extern int a[]; void f() { for (int x : a) {} } }  // error
namespace bad13 { int f(); constexpr int f() { return 1; } }  // error
namespace bad14 { int g(); constinit int c = g(); }  // error
namespace bad15 { auto c() { if constexpr (true) return "foo"; else return 'x'; return 5; } }  // error

namespace valid {
class A { A() = default; friend void g(); }; void g() { A a{}; A b = {}; (void)a; (void)b; }
struct B { B() = default; }; B b{}; B bb = {};
enum E : int; typedef unsigned U; enum F : U;
struct C { operator int() const; }; void s(C c) { switch (c) { default: break; } switch (C()) { default: break; } }
template <class T> struct T1 { T1(T); }; template <class T> T1(T) -> T1<T>; T1 t = 1; T1 u = t;
void h() { int a[2] = {}; auto [x, y] = a; (void)x; (void)y; for (auto [p, q] : {a}) { (void)p; (void)q; } }
class P { int a = 0; int b = 0; friend void k(); void m() { P p; auto [x, y] = p; (void)x; (void)y; } };
constexpr int cf(); constexpr int cf() { return 1; } int v; const int ci = 1;
constinit int* pv = &v; constinit int cj = ci; constinit int ck = cf(); constinit const char* cs = "a";
auto d(bool q) { if constexpr (false) return 'x'; else { if (q) return 1; return 2; } }
auto e() { if constexpr (sizeof(int) == 4) return 1; else return 1.5; }
}

namespace ok_placeholders { struct P { int a, b; }; struct M { int _; int _; }; void f(P p) { auto [_, _] = p; auto _ = 1; } void g() { int _ = 1; int _ = 2; } }
namespace bad_placeholders { void f() { static int _ = 1; static int _ = 2; } }  // error
