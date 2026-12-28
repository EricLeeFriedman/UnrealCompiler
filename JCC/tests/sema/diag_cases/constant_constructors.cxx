// Values that must be constant: array bounds, noexcept and explicit conditions, and what consteval constructors are given.
namespace bad1 { constexpr int size() { return 3; } int a[size() - 4]; }  // error
namespace bad2 { int x; void f() noexcept(x == 1); }  // error
namespace bad3 { int g(); void f() noexcept(g()); }  // error
namespace bad4 { int x; struct S { explicit(x == 1) S(int); }; }  // error
namespace bad5 { struct F { consteval F(const char*) {} }; void take(F); void f(const char* x) { take(x); } }  // error
namespace bad6 { struct F { consteval F(const char*) {} }; void take(F); const char* g(); void f() { take(g()); } }  // error
namespace bad7 { struct F { consteval F(const char*) {} }; void f(const char* x) { F v(x); } }  // error
namespace bad8 { struct F { consteval F(const char*) {} }; void f(const char* x) { F v{x}; } }  // error
namespace bad9 { struct F { consteval F(const char*) {} }; extern const char* rt; F v = rt; }  // error
namespace bad10 { template <class... A> struct Fs { consteval Fs(const char*) {} }; template <class T> struct Id { using type = T; }; template <class... A> void fmt(typename Id<Fs<A...>>::type, A...); void f(const char* x) { fmt(x, 1); } }  // error

namespace bad11 { struct F { const char* s; template <class T> consteval F(const T& t) : s(t) {} }; void take(F); void f(const char* x) { take(x); } }  // error
namespace bad12 { struct F { int n; consteval F(const int& r) : n(0) { n = r; } }; void f(int x) { F v(x); } }  // error

namespace valid {
struct Size { decltype(sizeof 0) n; template <decltype(sizeof 0) N> consteval Size(const char (&s)[N]) : n(sizeof(s)) {} }; void sized(Size); struct Any { consteval Any(const int&) {} consteval Any(decltype(nullptr)) {} }; void any(Any);
void unread(int x) { char text[4]; sized(text); Size v(text); any(x); Any w(x); decltype(nullptr) null = nullptr; any(null); Any z(null); }
constexpr int size() { return 3; } int a[size()]; int b[size() - 2];
void h(); struct S { static constexpr bool k = true; void f() noexcept(k); void g() noexcept(noexcept(h())); explicit(k) S(int); void m() noexcept(late); static constexpr bool late = true; };
template <class T> void t() noexcept(sizeof(T) > 1);
struct F { consteval F(const char*) {} }; void take(F); constexpr const char* k = "k";
template <class... A> struct Fs { consteval Fs(const char*) {} }; template <class T> struct Id { using type = T; }; template <class... A> void fmt(typename Id<Fs<A...>>::type, A...);
void u(int n) { take("a"); take(k); F v("b"); F w = "c"; F x{k}; fmt("{}", n); }
void y(F f) { take(f); F z = f; F w(f); }
consteval void c(const char* x) { take(x); F v(x); }
constexpr void d(const char* x) { if consteval { F v(x); } }
}
