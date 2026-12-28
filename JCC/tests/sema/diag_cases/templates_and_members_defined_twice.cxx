namespace d1 { template<class T> struct A { void f() {} }; template<class T> void A<T>::f() {} } // error
namespace d2 { template<class T> struct A { int f(T) { return 0; } }; template<class T> int A<T>::f(T) { return 0; } } // error
namespace d3 { template<class T> struct A {}; template<class T> struct A<T*> {}; template<class U> struct A<U*> {}; } // error
namespace d4 { template<class T, class U> struct A {}; template<class T> struct A<T, int> {}; template<class T> struct A<T, int> {}; } // error
namespace ok_a { template<class T> struct A { void f() {} void f(int); }; template<class T> void A<T>::f(int) {} }
namespace ok_b { template<class T> struct A { void f() {} }; template<> void A<int>::f() {} }
namespace ok_c { template<class T> struct A { void f() {} }; template<class T> struct A<T*> { void f(); }; template<class T> void A<T*>::f() {} }
namespace ok_d { template<class T> struct A { void f(int) {} template<class U> void f(U); }; template<class T> template<class U> void A<T>::f(U) {} }
namespace ok_e { template<class T> struct A { struct B { void f(); }; void f() {} }; template<class T> void A<T>::B::f() {} }
namespace ok_f { template<class T> struct A {}; template<class T> struct A<T*>; template<class U> struct A<U*> {}; template<class U> struct A<const U*> {}; }
namespace ok_g { template<class T, class U> struct A {}; template<class T> struct A<T, int> {}; template<class T> struct A<int, T> {}; }
namespace ok_h { template<class T, int N> struct A {}; template<class T> struct A<T, 1> {}; template<class T> struct A<T, 2> {}; template<class T> struct A<T[], 1>; }
namespace ok_i { template<class T> concept C = true; template<class T> concept D = C<T> && true; template<class T> struct A {}; template<C T> struct A<T*> {}; template<D T> struct A<T*> {}; }
namespace ok_j { template<class T, class U> struct A {}; template<class T, class U> struct A<T*, U> {}; template<class U, class T> struct A<T*, U> {}; }
