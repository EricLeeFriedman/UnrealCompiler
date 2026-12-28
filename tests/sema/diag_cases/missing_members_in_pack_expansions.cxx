// A member that an element of a pack does not have is an error where the element is typed: in a fold, or an expansion.
namespace p1 { struct S {}; template<class... T> void f(T... t) { (t.nothing(), ...); } void g() { f(S()); } } // error
namespace p2 { struct S {}; template<class... T> void f(T... t) { int n[] = { (t.nothing(), 0)... }; } void g() { f(S()); } } // error
namespace p3 { struct S {}; template<class... T> int f(T... t) { return (t.x + ...); } void g() { f(S()); } } // error
namespace p4 { struct S {}; template<class... T> int f(T... t) { return (0 + ... + t.x); } void g() { f(S()); } } // error
namespace p5 { struct S {}; void h(...); template<class... T> void f(T... t) { h(t.x...); } void g() { f(S()); } } // error
namespace p6 { struct A { void m(); }; struct S {}; template<class... T> void f(T... t) { (t.m(), ...); } void g() { f(A(), S()); } } // error
namespace p7 { struct A { int x; }; template<class... T> void f(T*... t) { (t->nothing(), ...); } void g() { A a; f(&a); } } // error
namespace ok_empty { template<class... T> void f(T... t) { (t.nothing(), ...); } void g() { f(); } }
namespace ok_all { struct A { int x; void nothing(); }; template<class... T> int f(T... t) { (t.nothing(), ...); int n[] = { (t.nothing(), 0)... }; return (0 + ... + t.x); } int g() { return f(A(), A()); } }
namespace ok_discarded { struct S {}; template<class... T> void f(T... t) { if constexpr ((requires { t.nothing(); } && ...)) { (t.nothing(), ...); } } void g() { f(S()); } }
namespace ok_requires { struct S {}; template<class... T> bool f(T... t) { return requires { (t.nothing(), ...); }; } void g() { f(S()); } }
namespace ok_hetero { struct A { int x; }; struct B { int y; }; void h(...); template<class... T> void f(T... t) { auto one = [](auto v) { if constexpr (requires { v.x; }) return v.x; else return v.y; }; h(one(t)...); } void g() { f(A{}, B{}); } }
namespace ok_class_pack { struct A { int x; }; void h(...); template<class... U> struct W { template<class... T> void f(T... t) { h(t.x...); (h(t.x, sizeof(U)), ...); } }; void g() { W<int, char> w; w.f(A(), A()); } }
