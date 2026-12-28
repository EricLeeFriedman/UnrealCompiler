namespace a1 { template<class T> struct A { template<class U> void g(U) {} }; template<class T> template<class U> void A<T>::g(U) {} } // error
namespace a2 { struct A { template<class U> void g(U) {} }; template<class U> void A::g(U) {} } // error
namespace a3 { template<class T> struct A { struct C; }; template<class T> class A<T>::C3 {}; } // error
namespace a4 { template<class T> void f(T); template void f(int); } // error
namespace a5 { template<class T> void f(); template void f<int>(); } // error
namespace ok_b1 { template<class T> struct A { template<class U> void g(U); }; template<class T> template<class U> void A<T>::g(U) {} }
namespace ok_b2 { template<class T> struct A { template<class U> void g(U) {} template<class U> void g(U*); }; template<class T> template<class U> void A<T>::g(U*) {} }
namespace ok_b3 { template<class T> struct A { template<class U> void g(U) {} }; template<> template<class U> void A<int>::g(U) {} }
namespace ok_c1 { template<class T> struct A { struct C; template<class U> struct D; class E; union F; enum class G; }; template<class T> struct A<T>::C {}; template<class T> template<class U> struct A<T>::D {}; template<class T> class A<T>::E {}; template<class T> union A<T>::F {}; template<class T> enum class A<T>::G { a }; }
namespace ok_c2 { template<class T> struct A { struct C { struct D; }; }; template<class T> struct A<T>::C::D {}; }
namespace ok_c3 { template<class T> struct A { struct C {}; template<class U> struct D {}; }; template<> struct A<int>::C {}; template<class T> template<class U> struct A<T>::D<U*> {}; }
namespace ok_c4 { template<class T> struct A {}; template<class T> struct A<T*> { struct C; }; template<class T> struct A<T*>::C {}; }
namespace ok_d1 { template<class T> void f(T); template void f(int); template<class T> void f(T) {} }
namespace ok_d2 { template<class T> void f(T); extern template void f(int); }
namespace ok_d3 { template<class T> void f(T); template<> void f(int) {} template void f(int); }
namespace ok_d4 { template<class T> void f(T) {} template<class T> void f(T*); template void f(int); }
namespace ok_d5 { namespace N { template<class T> void f(T); } template<class T> void N::f(T) {} namespace N { template void f(int); } }
namespace ok_d6 { struct S { long a; } s; template<int, class> S foo(S); template<> S foo<0, long>(S) { return s; } template S foo<0, long>(S); }
namespace ok_d7 { template<class> void f() = delete; template void f<int>(); }
