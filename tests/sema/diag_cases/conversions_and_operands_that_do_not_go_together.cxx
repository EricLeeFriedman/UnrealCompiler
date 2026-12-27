// Operands, initializations and casts whose types do not go together, and two declarations that cannot be used as they are, with
// what may be done beside each.
namespace bin1 { void g(int* p, int i) { p * i; } } // error
namespace bin2 { void g(int* p, int* q) { p + q; } } // error
namespace bin3 { void g(double d) { d % 2; } } // error
namespace bin4 { void g(int* p, char* q) { p == q; } } // error
namespace bin5 { enum class E { a }; void g(int i) { i + E::a; } } // error
namespace bin6 { void g(int* p, void (*f)()) { p == f; } } // error
namespace ok_bin { enum E { e }; struct B {}; struct D : B {}; void g(int* p, int* q, void* v, B* b, D* d, decltype(nullptr) n, void (*f)(), int B::*m) { p - q; p + 1; 1 + p; p == v; b == d; p == n; p == 0; m == nullptr; m != n; v == f; e + 1; p && f; bool x = false; x += p; } }
namespace un1 { void g(int* p) { -p; } } // error
namespace un2 { void g(bool b) { ++b; } } // error
namespace un3 { enum E { e }; void g(E x) { *x; } } // error
namespace ok_un { void g(int* p, bool b, void (*f)()) { +p; !p; *p; *f; !b; -b; ++p; } }
namespace sub1 { void g(int i) { i[0]; } } // error
namespace sub2 { void g(void* v) { v[0]; } } // error
namespace ok_sub { struct A { operator int*(); operator int(); }; void g(int* p, int i, A a) { p[i]; i[p]; "ab"[1]; } }
namespace init1 { double* f(int* p) { return p; } } // error
namespace init2 { void g(decltype(nullptr) n) { int i = n; } } // error
namespace init3 { template<class Z> void g(int* x) { double t = x; } } // error
namespace init4 { template<class Z> int g(int* x) { return x; } } // error
namespace init5 { struct U { int u; int v; }; template<class Z> void g(double* x) { U t = x; } } // error
namespace ok_init { struct S { S(int); }; template<class Z> S g(int* x, Z z) { bool b(nullptr); bool c = x; int* t = 0; S s = 1; double d = z; return 2; } }
namespace cast1 { void g(int* p) { (void)(float)p; } } // error
namespace cast2 { void g(float f) { (void)static_cast<int*>(f); } } // error
namespace cast3 { void v(); void g() { (void)int(v()); } } // error
namespace cast4 { void g(decltype(nullptr) n) { (void)(int)n; } } // error
namespace cast5 { void g(int* p) { (void)static_cast<long long>(p); } } // error
namespace cast6 { enum E { e }; void g(int* p) { (void)(E)p; } } // error
namespace cast7 { void g(int i) { (void)static_cast<double&>(i); } } // error
namespace cast8 { void g() { (void)(int&)1; } } // error
namespace cast9 { void g(const int c) { (void)static_cast<int&>(c); } } // error
namespace cast10 { void g(int* p) { (void)static_cast<void(*)()>(p); } } // error
namespace ok_cast { enum E { e }; enum class F { f }; void v(); void g(int* p, int i, const int c, double d, void (*f)(), void* w, decltype(nullptr) n, F x) { (void)(long long)p; (void)(long long)n; (void)(bool)n; (void)static_cast<bool>(n); (void)static_cast<bool>(p); (void)(int*)i; (void)(void*)f; (void)(void(*)())w; (void)static_cast<void(*)()>(w); (void)static_cast<void*>(f); (void)static_cast<int>(x); (void)static_cast<F>(d); (void)(E)d; (void)static_cast<int&>(i); (void)static_cast<const int&>(d); (void)static_cast<double&&>(i); (void)static_cast<int&&>(i); (void)(const int&)0; (void)(double&)i; (void)(int&)c; (void)static_cast<int*>(0); (void)(void)v(); } }
namespace auto1 { auto f(); void g() { f(); } } // error
namespace auto2 { auto f(int); int g() { return f(1); } auto f(int x) { return x; } } // error
namespace auto3 { struct S { auto f(); void g() { f(); } }; auto S::f() { return 1; } } // error
namespace ok_auto { auto f(); auto f() { return 1; } int g() { return f(); } auto h() -> int; int k() { return h(); } struct S { auto f(); int g(); }; auto S::f() { return 1; } int S::g() { return f(); } auto r(int n) { if (n == 0) return 0; return r(n - 1); } }
namespace final1 { struct A { virtual void f(); }; struct B : virtual A { void f(); }; struct C : virtual A { void f(); }; struct D : B, C {}; } // error
namespace ok_final { struct A { virtual void f(); virtual void f(int); }; struct B : virtual A { void f(); }; struct C : virtual A { void f(int); }; struct D : B, C {}; struct E : virtual A { void f(); }; struct F : virtual E { void f(); }; struct G : virtual E, F {}; struct H : B, E { void f(); }; }
namespace cmp1 { void g(int* p, int i) { p < i; } } // error
namespace cmp2 { void g(decltype(nullptr) n, decltype(nullptr) m) { n < m; } } // error
namespace cmp3 { struct A { int m; }; void g(int A::*a, int A::*b) { a < b; } } // error
namespace cmp4 { struct A {}; struct B {}; void g(int A::*a, int B::*b) { a == b; } } // error
namespace cmp5 { struct A { void f(); void h() noexcept; }; void g(void (A::*a)(), void (A::*b)(int)) { a != b; } } // error
namespace ok_cmp { struct A { void f(); }; void g(decltype(nullptr) n, void (A::*a)(), void (A::*b)() noexcept, int i, double d) { n == n; a == b; a != n; i < d; } }
namespace bin7 { void g(int* p) { p << 1; } } // error
namespace bin8 { void g(int* p, double d) { p += d; } } // error
namespace bin9 { struct A { int m; }; void g(int A::*a) { a + 1; } } // error
namespace sub3 { void g(int* p, double d) { p[d]; } } // error
namespace un4 { void g(decltype(nullptr) n) { !n; -n; } } // error
namespace func1 { void g(int* p) { (void)float(p); } } // error
namespace func2 { using P = int*; void g(double d) { (void)P(d); } } // error
namespace func3 { struct A { int m; }; void g(int A::*a) { (void)long(a); } } // error
namespace memcast1 { struct A { int m; }; void g(int* p) { (void)(int A::*)p; } } // error
namespace ok_func { using P = int*; enum E { e }; void g(int* p, int i, double d) { (void)bool(p); (void)P(i); (void)int(d); (void)E(d); (void)E(e); } }
namespace tmpl1 { struct U { int u; int v; }; template<class Z> U g(int* x) { return x; } } // error
namespace ok_tmpl { struct A {}; struct B {}; template<class T> struct W { B m; bool v() const; const A* g() const { return v() ? &m : nullptr; } }; template<class T> int* h(T t) { return t; } template<class T> void k(T* p) { double d = *p; bool b = p; } }
namespace ok_cmp2 { struct B { void f(); int m; }; struct D : B {}; void g(void (B::*a)(), void (D::*b)() noexcept, int B::*c, const int D::*d) { a == b; c == d; } }
namespace par1 { struct T { operator int() const; }; void g(T x) { int* p(x); } } // error
namespace par2 { struct T { operator int*() const; }; void g(T x) { new int(x); } } // error
namespace par3 { struct W { int t; W() : t({}) {} }; } // error
namespace ok_par { struct T { operator int*() const; explicit operator bool() const; }; struct W { int t; int* p; W(T x) : t(), p(x) {} }; void g(T x) { int* p(x); bool b(x); bool c{x}; new int*(x); new bool(x); } }
namespace new1 { void g(int i) { new int&(i); } } // error
namespace new2 { using R = int&&; void g() { new R(1); } } // error
namespace ok_new { void g(int i) { new int*(&i); new const int(i); } }
namespace mem1 { struct W { const int& t; W() : t(0) {} }; } // error
namespace mem2 { struct W { const long& t; W(int& x) : t{x} {} }; } // error
namespace ok_mem { struct W { const int& a; int& b; int&& c; const int& d; W(int& x, const int& y) : a(x), b(x), c(static_cast<int&&>(x)), d{y} {} }; }
namespace sub4 { enum class S { a }; void g(S s, int* p) { s[p]; } } // error
namespace sub5 { enum class S { a }; void g(S s, int* p) { p[s]; } } // error
namespace ok_sub2 { enum E { e }; void g(E s, int* p) { p[s]; s[p]; } }
namespace rr1 { struct S {}; void g() { (void)(int&&)(S()); } } // error
namespace rr2 { struct S {}; void g() { (void)static_cast<int&&>(S()); } } // error
namespace ok_rr { struct S {}; struct T { operator int() const; }; enum E { e }; void g(S s, T t) { (void)(int&&)s; (void)(int&)s; (void)(int&&)t; (void)(float&&)T(); (void)(int&&)(5); (void)(float&&)(5); (void)(int&&)(e); } }
namespace ri1 { void g() { int&& i = reinterpret_cast<int&&>(0); } } // error
namespace ok_ri { int f(int); void g(char* p) { int (&r)(int) = reinterpret_cast<int (&&)(int)>(f); int&& i = reinterpret_cast<int&&>(*p); int& j = reinterpret_cast<int&>(*p); } }
namespace th1 { struct X { X(); X(X&&); X(const X&) = delete; }; void f(X x) { try { throw x; } catch (...) {} } } // error
namespace th2 { struct X { X(); X(X&&); X(const X&) = delete; }; void f() { X x; try { X y; throw x; } catch (...) {} } } // error
namespace ok_th { struct X { X(); X(X&&); X(const X&) = delete; }; void f(X x) { if (1) throw x; } void g() { try { X y; throw y; } catch (...) {} } void h(int i) { try { if (i) { X z; { throw z; } } } catch (...) {} } void k() { X w; try {} catch (...) { throw w; } } }
