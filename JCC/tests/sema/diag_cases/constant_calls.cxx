// Calls where a constant is required that no constant expression can make, and consteval calls given what is no constant.
namespace bad1 { int g(); static_assert(g() == 1); }  // error
namespace bad2 { int g(); int a[g()]; }  // error
namespace bad3 { int g(); enum E { e = g() }; }  // error
namespace bad4 { int g(); void f(int x) { switch (x) { case g(): break; } } }  // error
namespace bad5 { int g(); template <int N> struct S {}; S<g()> s; }  // error
namespace bad6 { int g(); struct S { int b : g(); }; }  // error
namespace bad7 { int g(); constexpr int k(int n) { return n > 0 ? g() : 1; } static_assert(k(1) == 1); }  // error
namespace bad8 { constexpr int d(int n) { return 1 / n; } static_assert(d(0) == 1); }  // error
namespace bad9 { int g(); constexpr int k(int n) { return n > 0 ? g() : 1; } constinit int c = k(1); }  // error
namespace bad10 { int g(); void f() { if constexpr (g()) {} } }  // error
namespace bad11 { consteval int cv(int n) { return n; } void f(int p) { cv(p); } }  // error
namespace bad12 { consteval int cv(int n) { return n; } void f() { int x = 0; cv(x); } }  // error
namespace bad13 { consteval int cv(int n) { return n; } int g(); int y = cv(g()); }  // error
namespace bad14 { consteval int cv(int n) { return n; } constexpr int f(int n) { return cv(n); } }  // error
namespace bad16 { consteval int cv(const int& n) { return n; } int g(); int y = cv(g()); }  // error
namespace bad15 { void f(float x) { int a[2]; a[x] = 1; } }  // error

namespace valid {
consteval int cv(int n) { return n; } int g(); constexpr int k(int n) { return n > 0 ? 1 : g(); }
static_assert(k(1) == 1); int a[k(2)]; static_assert(true || k(0));
consteval int in(int n) { return cv(n); }
constexpr int ic(int n) { if consteval { return cv(n); } return n; }
template <class T> constexpr int tf(T n) { return cv(n); } constexpr int y = tf(1);
template <class T> struct S { constexpr int f(T n) { return cv(n); } }; int z = S<int>{}.f(1);
auto l = [](int n) { return cv(n); }; constexpr int ly = l(1);
void h(int n) { const int c = 3; int q = cv(c) + cv(false && g()) + cv(sizeof(g())); decltype(cv(n)) d = 0; (void)q; (void)d; }
void s(int i, char c, bool b) { int m[2]; m[i] = 0; m[c] = 0; i[m] = b[m]; m[int(1.5)] = 0; }
consteval int bound(const int& r) { return 1; } template <int N> consteval int length(const int (&a)[N]) { return N; } int global;
int refs(int p) { int here = 0; int a[3]; static int kept; return bound(global) + bound(p) + bound(here) + bound(kept) + length(a); }
}
consteval int null(decltype(nullptr)) { return 1; } int from_null() { decltype(nullptr) n = nullptr; return null(n) + null(nullptr); }
