// Copies, conversions and defaulted functions that are deleted or not accessible, and the same forms where they are fine.
namespace n1 { struct A; class M { M(const M&); friend struct A; public: M(); }; struct A { M m; }; void f(A a) { A b = a; } }
namespace n2 { class M { public: M(const M&); M(); private: M(int); }; struct A { M m; }; void f(A a) { A b = a; } }
namespace n3 { class M { M(const M&); public: M(); }; struct A { M m; }; static_assert(!__is_constructible(A, const A&)); }
namespace n4 { struct S { S(); S(const S&); }; struct A { volatile S s; A(); A(const A&); }; void f(A a) { A b = a; } }
namespace n5 { struct S { S(); S(const volatile S&); }; struct A { volatile S s; }; void f(A a) { A b = a; } }
namespace n6 { struct A { volatile int* p; int volatile n[2]; }; void f(A a) { A b = a; b = a; } }
namespace n7 { struct S { S(const S&); S(); }; struct A { S* volatile p; volatile S* q; }; void f(A a) { A b = a; } }
namespace n8 { struct A { static const int f = 1; static constexpr float g = 1; static inline const float h = 2; }; }
namespace n9 { struct A { enum class K { e }; int e; }; struct B { struct C { enum { e }; }; int e; }; }
namespace n10 { struct A { int& r = *new int; const int c = 1; A() = default; }; struct B { B() = default; int x; }; void f() { A a; B b; } }
namespace n11 { struct A { A& operator=(const A&) = default; A& operator=(A&&) & = default; }; }
namespace n12 { template<class T> struct A { T x; bool operator==(const A&) const = default; }; bool f(A<int> a) { return a == a; } }
namespace n13 { class A { A(int); }; A f() { return 1; } }  // error
namespace n14 { class A { A(int); }; void f() { A a = 1; } }  // error
namespace n15 { class A { A(int); }; void g(A); void f() { g(1); } }  // error
namespace n16 { class A { A(int); }; void g(const A&); void f() { g(1); } }  // error
namespace n17 { class A { A(int); public: A(); }; void f() { A a; a = 1; } }  // error
namespace n18 { class B { B(const B&); public: B(); }; struct A : B {}; void f() { A a; A b = a; } }  // error
namespace n19 { class B { B& operator=(const B&); }; struct A : B {}; void f(A a, A b) { a = b; } }  // error
namespace n20 { class M { M(const M&); public: M(); }; struct A { M m; }; void g(A); void f(A& a) { g(a); } }  // error
namespace n21 { struct A { int& r; A() = default; }; void f() { A a; } }  // error
namespace n22 { struct A { const int c; A() = default; }; void f() { A a; } }  // error
namespace n23 { struct A { void operator=(const A&) = default; }; }  // error
namespace n24 { struct A { enum { e }; int e; }; }  // error
namespace n25 { struct A { int e; enum { e }; }; }  // error
namespace n26 { struct A { enum K { e }; void e(); }; }  // error
namespace n27 { struct S { S(); S(const S&); }; struct A { volatile S s; }; void f(A a) { A b = a; } }  // error
namespace n28 { struct S { S& operator=(const S&); }; struct A { volatile S s; }; void f(A a, A b) { a = b; } }  // error
namespace n29 { struct T { int x; }; struct A { volatile T t; }; void f(A a) { A b = a; } }  // error
namespace n30 { struct T { int x; }; struct A { volatile T t; }; void f(A a, A b) { a = b; } }  // error
namespace n31 { struct A { bool operator==(const A&) const volatile = default; }; }  // error
namespace n32 { struct A { bool operator==(const A&) = default; }; }  // error
namespace n33 { struct A { int operator==(const A&) const = default; }; }  // error
namespace n34 { struct A { bool operator==(int) const = default; }; }  // error
namespace n35 { struct A { friend bool operator==(const A&, A) = default; }; }  // error
namespace n36 { struct A { friend bool operator==(const A&) = default; }; }  // error
namespace n37 { class M { M(const M&); public: M(); }; struct A { M m; }; void f() { A a; A b = a; } }  // error
extern "C" { template<class T> struct Ec; }  // error
template<class T> struct Em { static int a; void c(); }; extern "C" { template<class T> int Em<T>::a; template<class T> void Em<T>::c() {} }

// A private constructor or assignment that takes a pointer to the class, or a template of it, is no copy.
template <class T> struct Handle { T* t; };
class Tree {
    Tree(Tree* parent);
    Tree(Handle<Tree> parent);
    void operator=(Tree* parent);
    void operator=(Handle<Tree> parent);

public:
    Tree();
};
struct HoldsTree { Tree tree; };
void copies_tree(HoldsTree a) {
    HoldsTree b = a;
    b = a;
}
