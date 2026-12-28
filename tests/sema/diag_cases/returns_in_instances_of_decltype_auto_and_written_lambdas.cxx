// What is wrong in the "return" of a "decltype(auto)" function's instance, or of a lambda with a written type in one, is an error there.
namespace r1 { struct S {}; template<class T> decltype(auto) f(T t) { return t.nothing; } void g() { f(S()); } } // error
namespace r2 { struct S {}; template<class T> decltype(auto) f(T t) { return t.nothing(); } int a = f(S()); } // error
namespace r3 { struct S {}; template<class T> decltype(auto) g1(T t) { return (t.nothing); } template<class T> decltype(auto) g2(T t) { return g1(t); } int a = g2(S()); } // error
namespace r4 { struct S {}; template<class T> void f(T t) { auto l = [](T u) -> int { return u; }; } void g() { f(S()); } } // error
namespace r5 { template<class T> void f(T t) { auto l = [t]() -> int* { return t; }; } void g() { f(1); } } // error
namespace r6 { struct B {}; template<class T> void f(T t) { auto l = [t]() -> B { return t; }; l(); } void g() { f(1); } } // error
namespace ok_decltype { struct S { int nothing; int& h(); }; template<class T> decltype(auto) f(T t) { return t.nothing; } template<class T> decltype(auto) g1(T& t) { return t.h(); } void g() { f(S()); S s; g1(s) = 1; } }
namespace ok_lambda { struct S { operator int() const { return 1; } }; template<class T> void f(T t) { auto l = [](T u) -> int { return u; }; l(t); } void g() { f(S()); f(1); } }
namespace ok_constexpr_if { template<class T> void f(T t) { auto l = [t]() -> int { if constexpr (sizeof(T) == 4) return t; else return 0; }; l(); } void g() { f(1); f(""); } }
namespace ok_made { struct B { B(int) {} }; template<class T> void f(T t) { auto l = [t]() -> B { return t; }; l(); auto m = []() -> B { return {1}; }; m(); } void g() { f(1); } }
