// Constructors and destructors that cannot be used where they are needed, with what may be used beside each.
namespace ok0 { class M { ~M(); }; struct A { M* p; M& r; static M* s; }; void f(M& m) { A a{nullptr, m}; } }
namespace ok1 { class M { ~M(); }; template<class T> struct H { T* p; }; struct A { H<M> h; }; struct B : H<M> {}; void f() { A a; B b; } }
namespace ok2 { class M { ~M(); friend struct A; }; struct A { M m; }; void f() { A a; } }
namespace ok3 { class M { ~M(); friend struct A; }; struct A : M {}; void f() { A a; } }
namespace ok4 { struct M { protected: ~M(); }; struct B : M {}; struct A : B {}; void f() { A a; } }
namespace ok5 { class M { ~M(); friend struct B; }; struct B { M m; }; struct A { B b; }; void f() { A a; } }
namespace ok6 { class M { ~M(); friend struct A; }; struct A { M m; ~A(); }; void f() { A a; } }
namespace ok7 { struct M { ~M() = delete; }; union U { M* p; int x; }; void f() { U u; } }
namespace ok9 { class M { ~M(); }; M& g(); M* h(); void f() { g(); h(); *h(); (void)g(); } }
namespace ok10 { struct A {}; void v(); int i(); void f() { v(); i(); v(), i(); A(); } }
namespace ok11 { struct M { ~M() = delete; }; template<class T> T make(); template<class T> void f() { make<T>(); T(); } }
namespace ok12 { class M { ~M(); friend void f(M&); public: M(); }; void g(M); void f(M& m) { g(m); } }
namespace ok13 { class M { ~M(); }; void g(M&); void h(const M&); void k(M*); void f(M& m) { g(m); h(m); k(&m); } }
namespace ok14 { class A { A(int); friend A f(); }; A f() { return {1}; } }
namespace ok15 { class A { A(int); static A make() { return {1}; } void g(A); void h() { g({2}); A a{3}; A b = {4}; A c(5); } }; }
namespace ok16 { struct A { int x; }; void f() { A a{1}; A b = {2}; } }
namespace ok17 { class B { protected: B(int); }; struct D : B { D() : B(1) {} D(int x) : B{x} {} }; }
namespace ok18 { class M { M(int); friend struct A; }; struct A { M m; A() : m(1) {} }; }
namespace ok19 { class M { M(int); }; struct A { M* p; M& r; A(M& x) : p(nullptr), r(x) {} }; }
namespace ok20 { class M { M(int); public: M(); static M s; void f(); }; struct B { M m; B(const M& o) : m(o) {} }; }
namespace ok21 { struct A { union { int x; float y; }; int z; A() : x(1), z(2) {} A(float v) : y(v), z(0) {} }; }
namespace ok22 { struct A { union { int x; float y; }; union { int a; float b; }; A() : x(1), a(2) {} }; }
namespace ok23 { struct A { union { struct { int x, y; }; float z; }; A() : x(1), y(2) {} }; }
namespace ok24 { struct A { A(int x) : A(x, 0) {} A(int, int) {} A() : A(1) {} A(float f) : A(static_cast<int>(f)) {} }; }
namespace ok25 { struct A { A(long) {} A(int x) : A(static_cast<long>(x)) {} A(char c) : A(int(c)) {} }; }
namespace ok26 { struct A { template<class T> A(T t) : A(int(t)) {} A(int) {} }; }
namespace ok27 { struct S { S(S&&); S(); }; struct A { S s; }; void f(A a) { A b = static_cast<A&&>(a); } }
namespace ok28 { struct A { virtual void f() = 0; }; struct B : A { void f() {} }; void g(B& b) { static_cast<A&>(b); (A&)b; static_cast<A*>(&b); reinterpret_cast<A&&>(b); } }
namespace ok29 { struct A { virtual void f() = 0; }; void g(A* p) { throw p; } }
namespace ok30 { struct A { virtual void f() = 0; }; struct B : A { void f() {} }; void g(B& b) { throw b; } }
namespace n0 { class B { ~B(); }; struct D : B {}; void f() { D d; } }  // error
namespace n1 { struct M { ~M() = delete; }; void f() { M(); } }  // error
namespace n2 { struct M { ~M() = delete; }; M g(); void f() { g(); } }  // error
namespace n3 { class M { ~M(); public: M(); }; void g(M); void f(M& m) { g(m); } }  // error
namespace n4 { class A { A(int); }; A f() { return {1}; } }  // error
namespace n5 { class A { A(int, int); }; A f() { return {1, 2}; } }  // error
namespace n6 { class A { A(int); }; void g(A); void f() { g({1}); } }  // error
namespace n7 { class A { A(int); }; void f() { A a{1}; A b = {1}; } }  // error
namespace n8 { struct S { S(); S(S&&); S(const S&); }; struct A { volatile S s; }; void f(A a) { A b = static_cast<A&&>(a); } }  // error
namespace n9 { class M { M(int); }; struct A { M m; A() : m(1) {} }; }  // error
namespace n10 { struct A { union { int x; float y; }; A() : x(1), y(2) {} }; }  // error
namespace n11 { struct A { virtual void f() = 0; }; void g(A& a) { throw a; } }  // error
namespace n12 { struct A { A(int); virtual void f() = 0; }; void g() { static_cast<A>(1); } }  // error
namespace n13 { struct A { A(int x) : A(x) {} }; }  // error
namespace ok31 { class M { M(const M&); public: M(); M(M&&); }; struct A { M m; A(A&&) = default; A(); }; struct B { M m; }; void f(B b) { B c = static_cast<B&&>(b); } }
