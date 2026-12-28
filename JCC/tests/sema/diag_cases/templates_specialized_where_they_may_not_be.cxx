// Explicit specializations and instantiations written in a namespace that is not the template's, and members of templates
// defined under template headers that are not theirs, with what may be done beside each.
template<class T> struct G {};
namespace a1 { template<> struct G<int> {}; } // error
namespace a2 { template<class T> void f(T); namespace M { template<> void f<int>(int) {} } } // error
namespace a3 { template<class T> struct G<T*> {}; } // error
namespace a4 { namespace N { template<class T> struct X {}; } using namespace N; template struct X<int>; } // error
namespace a5 { namespace N { template<class T> void f(T) {} } using namespace N; template void f(int); } // error
namespace ok_a { namespace N { template<class T> struct A {}; template<class T> void f(T) {} inline namespace I { template<class T> struct B {}; } } template<> struct N::A<int> {}; namespace N { template<> struct A<char> {}; template<> struct B<int> {}; template struct B<char>; template void f(int); } template struct N::A<long>; template void N::f(char); }
namespace ok_ms { template<class T> struct A {}; namespace M { template<> struct A<int> {}; template<class T> struct A<T*> {}; } }
namespace b1 { template<class T> struct A { void f(); }; template<> struct A<int> { void f(); }; template<> void A<int>::f() {} } // error
namespace b2 { template<class T, int N> struct A; template<class T> struct A<T*, 2> { void f(); }; template<class T, int N> void A<T*, 2>::f() {} } // error
namespace b3 { template<class X> struct A { template<class Y> struct B { void m(); }; }; template<class Y> template<> void A<Y>::B<double>::m() {} } // error
namespace ok_b { template<class T, int N> struct A { void f(); template<class U> void g(U); }; template<class T, int N> void A<T, N>::f() {} template<class T, int N> template<class U> void A<T, N>::g(U) {} template<class T> struct A<T*, 2> { void h(); }; template<class T> void A<T*, 2>::h() {} template<> struct A<int, 1> { void f(); }; void A<int, 1>::f() {} template<> void A<long, 1>::f() {} }
namespace ok_c { template<class T> struct A { template<class U> void f(U); void g(); }; template<> struct A<char> { template<class U> void f(U); void g(); }; template<> void A<char>::f<int>(int) {} template<> void A<char>::f(long) {} void A<char>::g() {} }
