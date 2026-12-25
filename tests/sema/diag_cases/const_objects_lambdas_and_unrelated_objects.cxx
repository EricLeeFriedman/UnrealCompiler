// Assignments of const objects and of lambdas, of classes whose base or member is assigned by a private operator=, and objects of classes
// with inherited constructors, or with none, made from what nothing takes. A line with no marker is valid.
namespace n1 { struct L { void f() { int x = 0; auto l = [x] { return x; }; auto m = l; m = l; } }; }  // error
namespace n2 { struct L { void f() { int x = 0; auto l = [&x] { return x; }; auto m = l; m = static_cast<decltype(l)&&>(l); } }; }  // error
namespace n3 { struct L { void f() { int x = 0; auto l = [=] { return 1; }; auto m = l; m = l; } }; }  // error
namespace n4 { struct L { void f() { int x = 0; auto l = [=] { return x; }; auto m = l; m = l; } }; }  // error
namespace n5 { struct L { void f() { int x = 0; auto l = [this] { return 1; }; auto m = l; m = l; } }; }  // error
namespace n6 { struct L { void f() { auto l = [] { return 1; }; const auto m = l; m = l; } }; }  // error
namespace n7 { struct L { void f() { auto l = [] { return 1; }; auto m = [] { return 1; }; m = l; } }; }  // error
namespace n8 { struct L { void f() { auto l = [] { return 1; }; l = nullptr; } }; }  // error
namespace n9 { struct L { void f() { int x; auto l = [x] { return 1; }; l = 3; } }; }  // error
namespace n10 { template<class T> void f(T a, T b) { a = b; } void g(int x) { auto l = [x] { return x; }; f(l, l); } }  // error
namespace n11 { template<class T> struct H { T a; H& operator=(const H&) = default; }; void g(int x) { auto l = [x] { return x; }; H h{l}; H k{l}; h = k; } }  // error
namespace n12 { template<class T> struct H { T a; }; void g(int x) { auto l = [x] { return x; }; H<decltype(l)> h{l}, k{l}; h = k; } }  // error
namespace n14 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; void f(A a) { D d(a); } }  // error
namespace n15 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; void f(A a) { static_cast<D>(a); } }  // error
namespace n16 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; void f(A a) { D d = a; } }  // error
namespace n17 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; void f(B a) { D d(a); } }  // error
namespace n18 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; struct E : D { E(A a) : D(a) {} }; }  // error
namespace n19 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; }; struct E { D d; E(A a) : d(a) {} }; }  // error
namespace n20 { struct A { int x; }; struct B { B(int); }; struct D : B { using B::B; D(const char*); }; void f(A a) { D d(a); D(static_cast<A>(a)); } }  // error
namespace n21 { struct A { int x; }; struct B { B(int, int); }; struct D : B { using B::B; }; void f(A a) { D d(1, a); D(1); } }  // error
namespace n22 { struct A { int x; }; struct O {}; void f(O o) { static_cast<A>(o); } }  // error
namespace n23 { struct A { int x; }; struct O {}; void f(O o) { (A)o; } }  // error
namespace n24 { struct A { int x; }; struct O {}; void f(O o) { A(o); } }  // error
namespace n25 { struct A { int x; }; struct O {}; void f(O o) { A a(o); } }  // error
namespace n26 { struct A { int x; }; struct O {}; void f(O o) { A a = o; } }  // error
namespace n27 { struct A { int x; }; struct O {}; void f(O o) { new A(o); } }  // error
namespace n28 { struct A { }; struct O {}; void f(O o) { static_cast<A>(o); } }  // error
namespace n29 { struct A { }; struct O {}; void f(O o) { A(o); } }  // error
namespace n30 { struct A { }; struct O {}; void f(O o) { A a(o); } }  // error
namespace n31 { struct A { }; struct O {}; struct E : A { E(O o) : A(o) {} }; }  // error
namespace n32 { struct A { int x; }; struct O {}; struct E : A { E(O o) : A(o) {} }; }  // error
namespace n33 { struct A { int x; }; struct O {}; struct E { A a; E(O o) : a(o) {} }; }  // error
namespace n34 { struct A { int x; }; struct O { operator int(); }; void f(O o) { static_cast<A>(o); A(o); } }  // error
namespace n35 { struct A { int x; }; struct O : A {}; void f(O o) { static_cast<A>(o); A(o); A a(o); } }  // error
namespace n36 { struct A { int x; }; void f(int o) { static_cast<A>(o); A(o); } }  // error
namespace n37 { struct A { }; void f(int o) { static_cast<A>(o); } }  // error
namespace n38 { struct A { }; void f(int o) { A(o); } }  // error
namespace n39 { struct A { }; void f(int* o) { A a(o); } }  // error
namespace n40 { struct M { private: M& operator=(const M&); }; struct D { M m; }; void f(D& a, D& b) { a = b; } }  // error
namespace n41 { struct M { private: M& operator=(const M&); }; struct D : M { }; void f(D& a, D& b) { a = b; } }  // error
namespace n42 { struct M { private: M& operator=(const M&); }; void f(M& a, M& b) { a = b; } }  // error
namespace n44 { struct M { protected: M& operator=(const M&); }; struct D { M m; }; void f(D& a, D& b) { a = b; } }  // error
namespace n45 { struct M { protected: M& operator=(const M&); }; struct D : M { void f(D& b) { *this = b; } }; }
namespace n46 { class M { M& operator=(const M&) = delete; }; struct D { M m; }; void f(D& a, D& b) { a = b; } }  // error
namespace n47 { class M { M& operator=(const M&); friend struct D; }; struct D { M m; }; void f(D& a, D& b) { a = b; } }
namespace n48 { class M { M& operator=(const M&); friend struct D; }; struct D { M m; }; struct E { D d; }; void f(E& a, E& b) { a = b; } }
namespace n49 { class M { M& operator=(const M&); friend struct E; }; struct D { M m; }; struct E { D d; void f(E& b) { *this = b; } }; }  // error
namespace n50 { class M { M& operator=(const M&); }; struct D { M m[2]; }; void f(D& a, D& b) { a = b; } }  // error
namespace n51 { class M { M& operator=(const M&); M& operator=(M&&); }; struct D { M m[2]; }; D g(); void f(D& a) { a = g(); } }  // error
namespace n52 { class M { M& operator=(const M&); public: M& operator=(M&&); }; struct D { M m; }; D g(); void f(D& a) { a = g(); } }
namespace n53 { class M { M& operator=(const M&); public: M& operator=(M&&); }; struct D { M m; }; void f(D& a, D& b) { a = b; } }  // error
namespace n54 { struct P { int x; }; void f(const P& a, P& b) { a = b; } }  // error
namespace n55 { struct P { int x; }; void f(const P a[2], P& b) { a[0] = b; } }  // error
namespace n56 { struct P { int x; }; struct Q { P p; void f(P& b) const { p = b; } }; }  // error
namespace n57 { struct P { int x; }; struct Q { mutable P p; void f(P& b) const { p = b; } }; }
namespace n58 { struct P { int x; }; void f(const P& a) { a = {}; } }  // error
namespace n59 { struct P { int x; }; void f(const P& a) { a = P{1}; } }  // error
namespace n60 { struct P { int x; }; struct Q : P {}; void f(const P& a, Q q) { a = q; } }  // error
namespace n61 { struct P { P(int); }; void f(const P& a) { a = 1; } }  // error
namespace n62 { template<class T> void f(const T& a, T& b) { a = b; } struct P { int x; }; void g(P& p) { f(p, p); } }  // error
namespace n63 { template<class T> void f(const T& a, T& b) { a = b; } }
namespace n64 { enum E { e }; struct P { int x; }; void f(const P& a) { const_cast<P&>(a) = a; } }
namespace n65 { union U { int a; float b; }; void f(const U& a, U& b) { a = b; } }  // error
namespace n67 { struct A { int x; }; struct B { A a; }; void f(A a) { B b(a); static_cast<B>(a); (B)a; new B(a); } }
namespace n68 { struct A { int x; }; struct B : A { int y; }; void f(A a) { B b(a); static_cast<B>(a); (B)a; } }
namespace n69 { struct A { }; struct B : A { }; void f(A a) { B b(a); static_cast<B>(a); (B)a; } }
namespace n70 { struct A { }; struct B : A { }; void f(B a) { A b(a); static_cast<A>(a); (A)a; } }
namespace n71 { struct O { }; struct A { A(O); }; struct B { A a; }; void f(O o) { B b(o); static_cast<B>(o); } }
namespace n72 { struct O { }; struct A { explicit A(O); }; struct B { A a; }; void f(O o) { B b(o); } }  // error
namespace n73 { struct A { int* x; }; void f(int o) { A a(o); } }  // error
namespace n74 { struct A { int* x; }; void f() { A a(0); A b(nullptr); static_cast<A>(0); } }
namespace n75 { struct A { const char* x; }; void f() { A a("x"); static_cast<A>("y"); A b(""); } }
namespace n76 { struct A { char x[4]; }; void f() { A a("x"); } }
namespace n79 { enum E { e }; struct A { E x; }; void f(int o) { A a(o); } }  // error
namespace n80 { enum E { e }; struct A { int x; }; void f(E o) { A a(o); A b(1.5); } }
namespace n81 { struct A { int& x; }; void f(int o) { A a(o); static_cast<A>(o); } }
namespace n82 { struct A { int& x; }; void f() { A a(3); } }  // error
namespace n83 { struct A { void (*x)(int); }; void g(int); void f() { A a(g); A b(&g); A c([](int) {}); static_cast<A>(g); } }
namespace n84 { struct A { static int s; int x; }; struct O {}; void f(O o, int i) { A a(i); } }
namespace n85 { struct A { static int s; }; void f(int i) { A a(i); } }  // error
namespace n86 { struct A { int x = 3; }; void f(int i) { A a(i); } }
namespace n87 { struct A { template<class T> A(T); }; struct B { A a; }; struct O {}; void f(O o) { B b(o); } }
namespace n88 { struct O { template<class T> operator T() const; }; struct A { int x; }; void f(O o) { A a(o); static_cast<A>(o); } }
namespace n89 { struct Oh { operator int() const; }; struct O : Oh { }; struct A { int x; }; struct A2 {}; void f(O o) { A a(o); } }
namespace n91 { template<class T> struct A { T x; }; struct O {}; void f(O o) { A<int> a(o); } }  // error
namespace n92 { template<class T> struct A { T x; }; struct O {}; void f(O o) { A<O> a(o); A<int> b(3); } }
namespace n93 { template<class T> struct A { T x; }; struct O {}; template<class T> void f(T o) { A<int> a(o); } void g(O o) { f(o); } }  // error
namespace n94 { template<class T> struct A { T x; }; struct O {}; template<class T> void f(T o) { if constexpr (__is_constructible(A<int>, T)) A<int> a(o); } void g(O o) { f(o); f(3); } }
namespace n95 { struct A { int x; }; struct O {}; static_assert(!__is_constructible(A, O)); static_assert(__is_constructible(A, int)); }
namespace n96 { struct A {}; static_assert(!__is_constructible(A, int)); static_assert(__is_constructible(A, A)); }
namespace n97 { struct I; struct A { I* i; }; void f(I* i) { A a(i); } }
namespace n98 { struct A { private: int x; }; void f(int i) { A a(i); } }  // error
namespace n99 { struct V { virtual void f(); int x; }; void f(int i) { V a(i); } }  // error
namespace n100 { class M { M& operator=(const M&); class N { M* m; }; struct D; }; struct M::D { M m; }; void f(M::D& a, M::D& b) { a = b; } }  // error
namespace n101 { template<class T> class M { M& operator=(const M&); template<class U> friend struct D; }; template<class T> struct D { M<T> m; }; void f(D<int>& a, D<int>& b) { a = b; } }
namespace n102 { template<class T> class M { M& operator=(const M&); }; template<class T> struct D { M<T> m; }; void f(D<int>& a, D<int>& b) { a = b; } }  // error
namespace n103 { template<class T> class M { M& operator=(const M&); friend T; }; struct D { M<D>* p; }; struct E { M<E> m; }; void f(E& a, E& b) { a = b; } }
namespace n104 { class M { M& operator=(const M&); friend class E; }; class E { public: struct D { M m; }; }; void f(E::D& a, E::D& b) { a = b; } }
namespace n105 { class M { M& operator=(const M&); }; struct D { M m; D& operator=(const D&) { return *this; } }; struct E { D d; }; void f(E& a, E& b) { a = b; } }
namespace n106 { class M { M& operator=(M&&); public: M& operator=(const M&); }; struct D { M m; }; D g(); void f(D& a) { a = g(); } }
namespace n107 { struct M { M& operator=(M&&) = delete; M& operator=(const M&); }; struct D { M m; }; D g(); void f(D& a) { a = g(); } }
namespace n108 { struct M { M& operator=(M&&) = delete; M& operator=(const M&); }; struct D { M m; D& operator=(D&&) = default; }; D g(); void f(D& a) { a = g(); } }  // error
namespace n109 { class M { M& operator=(const M&); }; struct D { M m; }; static_assert(!__is_assignable(D&, const D&)); static_assert(!__is_assignable(D&, D)); }
namespace n110 { class M { M& operator=(const M&); friend struct D; }; struct D { M m; }; static_assert(__is_assignable(D&, const D&)); static_assert(__is_assignable(D&, D)); }
namespace n111 { struct P { int x; }; struct Q { P p; void f() const; }; void Q::f() const { P* q = const_cast<P*>(&p); *q = P{}; } }
namespace n112 { struct P { P& operator=(int) const; }; void f(const P& p) { p = 3; } }
namespace n113 { struct P { template<class T> const P& operator=(T) const; }; void f(const P& p) { p = 3; } }
namespace n114 { struct Pb { const Pb& operator=(int) const; }; struct P : Pb { using Pb::operator=; }; void f(const P& p) { p = 3; } }
namespace n115 { struct Pb { const Pb& operator=(int) const; }; struct P : Pb { }; void f(const P& p) { p = 3; } }  // error
namespace n116 { struct P { P& operator=(int); }; void f(const P& p) { p = 3; } }  // error
namespace n119 { struct L { void f() { auto l = [] { return 1; }; auto m = l; m = l; m = static_cast<decltype(l)&&>(m); m = {}; } }; }
namespace n120 { struct L { void f() { auto l = [] { return 1; }; struct C { decltype(l) c; operator decltype(l)() { return c; } } c{l}; l = c; } }; }
namespace n121 { struct L { void f(int x) { auto l = [&] { return x; }; auto* p = &l; p = &l; auto& r = l; r = r; } }; }  // error
namespace n122 { struct B { B(int); B(...); }; struct D : B { using B::B; }; struct O {}; void f(O o) { D d(o); D e(1); static_cast<D>(o); } }
namespace n123 { struct B { template<class T> B(T); }; struct D : B { using B::B; }; struct O {}; void f(O o) { D d(o); } }
namespace n125 { struct B { explicit B(int); }; struct D : B { using B::B; }; void f() { D d(1); D e = 1; } }  // error
namespace n126 { struct Z { Z(char*); }; struct B : Z { B(int); using Z::Z; }; struct D : B { using B::B; }; void f(char* c) { D d(c); D e(1); } }
namespace n127 { struct Z { Z(char*); }; struct B : Z { B(int); using Z::Z; }; struct D : B { using B::B; }; struct O {}; void f(O c) { D d(c); } }  // error
namespace n128 { struct B { B(int); }; struct D : B { using B::B; D(const D&); }; void f() { D d; } }  // error
namespace n129 { struct B { B(int); }; struct D : B { using B::B; }; void f() { D d; D e(1, 2); } }  // error
