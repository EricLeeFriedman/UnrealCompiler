// Friends, captures and names of an enclosing class that are wrong, and their valid neighbours.
namespace bad1 { struct A { int m; struct B { int f() { return m; } }; }; }  // error
namespace bad2 { void f() { int foo = 0; (void)foo; struct X { void g() { (void)[this, this] () {}; } }; } }  // error
namespace bad3 { template<class T> class A { public: class Member {}; }; class B { template <class T> friend typename A<T>::Member; }; }  // error
namespace bad4 { template<class T> class A { }; class X { template<class T> friend class A<T*>; }; }  // error
namespace bad5 { struct A { typedef int iterator; }; void f() { class A::iterator foo; } }  // error
namespace bad6 { struct S { template <typename... Ts> operator auto()(Ts &&... xs) const; }; }  // error
namespace bad7 { struct B { friend int operator<=>(int, int); }; }  // error

namespace valid {
struct A { static int s; int m; struct B { int f() { return s + static_cast<int>(sizeof(m)); } }; struct C : B { int m; int g() { return m; } }; };
struct Outer { int m; struct D; };
struct Outer::D : Outer { int h() { return m; } };
struct X { void g() { (void)[this] () {}; (void)[=, this] () {}; (void)[*this] () {}; } };
template<class T> class F { public: class Member {}; typedef int type; };
class G { template <class T> friend typename F<T>::type get(T); template <class T> friend class F; friend class F<int>; template<class T> friend class F<T>::Member; };
struct H { struct I {}; }; void h() { class H::I i; (void)i; }
struct S { operator auto() const { return 1; } };
struct K {}; struct L { friend bool operator<(const K&, int) { return true; } friend bool operator==(L, L) { return true; } };
struct V { int* begin(); int* end(); };
void r(V a, V b) { for (int x : a, b) { (void)x; } }
}

namespace bad8 { struct s0 { int f; }; struct s1 { static const s0 foo; }; const s0 s1::foo; }  // error
namespace bad9 { struct s1 { static const int foo; }; const int s1::foo; }  // error
namespace bad10 { template <class T> struct B { void foo5() {} }; template <class T> void B<T>::foo5() {} }  // error
namespace valid2 {
struct s1 { static const int a = 5; static constexpr int b = 1; static const int c; }; const int s1::a; constexpr int s1::b; const int s1::c = 3;
struct N { N() {} }; struct s2 { static const N n; }; const N s2::n;
template <class T> struct B { void f(); void g() {} void h(int); void h(long) {} template <class U> void m(U) {} };
template <class T> void B<T>::f() {} template <class T> void B<T>::h(int) {}
template <> void B<int>::g() {} template <class T> struct B<T*> { void g(); }; template <class T> void B<T*>::g() {}
}
