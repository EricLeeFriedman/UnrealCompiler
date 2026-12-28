// Functions taken, pointed to and overloaded in ways that cannot be, with what may be done beside each.
namespace ok0 { struct A { void f(int); void f(char*); void g() const; virtual void v(); }; void (A::*p)(int) = &A::f; void (A::*q)(char*) = &A::f; void (A::*r)() const = &A::g; void (A::*s)() = &A::v; }
namespace ok1 { struct B { void f(); }; struct D : B {}; void (D::*p)() = &B::f; void (D::*q)() = &D::f; void (B::*r)() = &B::f; }
namespace ok2 { struct A { void f() noexcept; }; void (A::*p)() = &A::f; void (A::*q)() noexcept = &A::f; }
namespace ok3 { struct A { static void f(); static void g(int); void g(); }; void (*p)() = &A::f; void (*q)() = A::f; void (*r)(int) = &A::g; void (A::*s)() = &A::g; }
namespace ok4 { struct A { template<class T> void f(T); void g(int); }; void (A::*p)(int) = &A::f; }
namespace ok5 { struct B { void f(int); }; struct D : B { using B::f; void f(); }; void (D::*p)(int) = &D::f; }
namespace ok6 { struct A { void f(int); }; using M = void (A::*)(int); M m = &A::f; M n = nullptr; M o = 0; M q = m; }
namespace ok7 { struct A { void f(int); void (A::*p)(int); void g() { p = &A::f; p = nullptr; p = {}; } }; }
namespace ok8 { struct A { void f(); void h(); }; void (A::*p)() = true ? &A::f : &A::h; }
namespace ok9 { struct A { void f(int); }; void (A::*p)() = reinterpret_cast<void (A::*)()>(&A::f); }
namespace ok10 { struct A { int x; int f; }; int A::*p = &A::x; int g() { return &A::x != nullptr; } }
namespace ok11 { struct A { void f(int); }; void g(A& a, A* b, void (A::*p)(int)) { (a.*p)(1); (b->*p)(2); } }
namespace ok12 { struct A { void f() const; }; void g(const A a, const A* b, void (A::*p)() const, A& c) { (a.*p)(); (b->*p)(); (c.*p)(); } }
namespace ok13 { struct A { static void f(); void g() { auto p = &f; auto q = &(A::f); void (*r)() = f; } }; }
namespace ok14 { struct A { int x; void g() { int* p = &(A::x); int* q = &x; } }; }
namespace ok16 { struct B { virtual void f(); }; struct D : B { void f() { B::f(); (B::f)(); } }; }
namespace ok17 { void g(void (*p)(int), int i, char c, float f) { p(i); p(c); p(f); p({}); } }
namespace ok18 { struct B {}; struct D : B {}; void g(void (*p)(B*, const int&, B&), D d) { p(&d, 1, d); p(nullptr, 'a', d); p(0, 2.5, d); } }
namespace ok19 { struct S { S(int); operator int() const; }; void g(void (*p)(S), void (*q)(int), S s) { p(1); p(s); q(s); } }
namespace ok20 { void g(void (*p)(const char*, void*, bool), int* x) { p("x", x, x); } }
namespace ok21 { void h(int); void g(void (*p)(void (*)(int))) { p(h); p(&h); p(nullptr); p([](int){}); } }
namespace ok22 { enum E { e }; void g(void (*p)(int, E, unsigned)) { p(e, e, -1); } }
namespace ok23 { struct D { void C(void (*)(int)); void D2(void (*)(float)); }; void f(int); void f(float); void g(int) noexcept; void h(D d) { d.C(f); d.C(&f); d.D2(f); d.C(g); d.C(&g); d.C(nullptr); } }
namespace ok24 { struct D { void C(void (*)(int)); }; template<class T> void f(T); void h(D d) { d.C(f); d.C(f<int>); d.C([](int){}); } }
namespace ok25 { void f(int); void g() { auto p = &f; auto* q = f; auto r = f; auto& s = f; } }
namespace ok26 { void f(int); void f(float); void g() { auto p = static_cast<void(*)(int)>(&f); void (*q)(int) = f; auto r = (void(*)(float))f; } }
namespace ok27 { int f(int); int f(float); void g() { auto p = f(1); auto x = f(1.0f); } }
namespace ok28 { void f(int); void f(int); void g() { auto p = &f; } }
namespace ok29 { extern "C" void f(int); extern "C" void f(const int x); extern "C" { void f(int) {} } }
namespace ok30 { extern "C" void f(int); void f(float); }
namespace ok31 { typedef unsigned long U; extern "C" void f(U, U*); extern "C" void f(unsigned long, unsigned long*); extern "C" void g(int[], void()); extern "C" void g(int*, void(*)()); }
namespace ok32 { struct B { virtual void f(); }; struct D : B { void f() override final; }; struct E { virtual void g() final; }; struct F : B { virtual void f() final override; }; }
namespace n0 { struct B { virtual void f() final final; }; }  // error
namespace n1 { struct B { virtual void f(); }; struct D : B { void f() override override; }; }  // error
namespace n2 { struct A { void f(int); }; void (A::*p)(float) = &A::f; }  // error
namespace n3 { struct A { void f() const; }; void (A::*p)() = &A::f; }  // error
namespace n4 { struct A { void f(); }; void (A::*p)() = A::f; }  // error
namespace n5 { struct A { void f(); }; void g(void (A::*p)()) { p(); } }  // error
namespace n6 { struct D { void Bind(void (*)(int)); }; void f(int, int); void g(D d) { d.Bind(f); } }  // error
namespace n7 { void f(int); void f(float); void g() { auto p = &f; } }  // error
namespace n8 { extern "C" void f(int); extern "C" void f(float); }  // error
namespace n9 { struct A { void f(); }; void g() { auto p = &(A::f); } }  // error
namespace n10 { struct A { void f(); void g() { auto p = &f; } }; }  // error
namespace n11 { struct B {}; struct D : B { void f(); }; void (B::*p)() = &D::f; }  // error
namespace n12 { struct A { void f(int); void (A::*p)(float); void g() { p = &A::f; } }; }  // error
namespace n13 { struct A { void f(int); void f(char); }; void (A::*p)(float) = &A::f; }  // error
namespace n14 { struct A { void f(); }; void g(A a, void (A::*p)()) { a.*p(); } }  // error
namespace n15 { struct A { void f(); }; void g(const A a, void (A::*p)()) { (a.*p)(); } }  // error
namespace n16 { struct S {}; void g(void (*p)(int), S s) { p(s); } }  // error
