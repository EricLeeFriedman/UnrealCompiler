namespace a1 { struct S {}; auto f(S t) { return t.x; } } // error
namespace a2 { struct S {}; auto f(S t) { return t.nothing(); } } // error
namespace a3 { struct S {}; auto f(S t) { if (1) { return t.x; } return 0; } } // error
namespace a4 { struct S {}; template<class T> struct W { auto get(T t) { return t.x; } }; void g() { W<S> w; w.get(S()); } } // error
namespace a5 { struct S {}; template<class T> auto f(T t) { return t.nothing(); } void g() { f(S()); } } // error
namespace ok_b1 { struct S { int x; int nothing(); }; template<class T> struct W { auto get(T t) { return t.x; } }; void g() { W<S> w; w.get(S()); } template<class T> auto f(T t) { return t.nothing(); } int h() { return f(S()); } }
namespace ok_b2 { struct S {}; template<class T> struct W { auto get(T t) { return t.x; } }; void g() { W<S> w; (void)w; } template<class T> auto f(T t) { return t.nothing(); } }
namespace ok_b3 { template<class T> auto size_of(T t) -> decltype(t.size()) { return t.size(); } int size_of(...) { return 0; } struct S {}; int g() { return size_of(S()); } }
namespace forwarded { struct N { int v; }; template <class T> auto g1(T t) { return t.nothing; } template <class T> auto g2(T t) { return g1(t); } int a = g2(N{}); } // error
namespace in_decltype { struct N { int v; }; template <class T> auto g1(T t) { return t.nothing; } using X = decltype(g1(N{})); } // error
namespace in_sizeof { struct N { int v; }; template <class T> auto g1(T t) { return t.nothing; } int x = sizeof(g1(N{})); } // error
namespace forwarded_well { struct N { int v; }; template <class T> auto g1(T t) { return t.v; } template <class T> auto g2(T t) { return g1(t); } int a = g2(N{}); using X = decltype(g1(N{})); }
