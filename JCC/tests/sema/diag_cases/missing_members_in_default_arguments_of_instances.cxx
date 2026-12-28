// A template's default argument is instantiated by a call that leaves the argument out: a member its class has not is an error then.
namespace d1 { struct S {}; template<class T> void f(int x = T::nothing) {} void g() { f<S>(); } } // error
namespace d2 { struct S {}; template<class T> struct W { void f(int x = T::nothing) {} }; void g() { W<S> w; w.f(); } } // error
namespace d3 { struct S {}; struct H { template<class T> void f(int x = T::nothing) {} }; void g() { H h; h.f<S>(); } } // error
namespace d4 { struct S {}; template<class T> struct W { static void f(int x = T::nothing) {} }; void g() { W<S>::f(); } } // error
namespace d5 { struct S {}; template<class T> void f(T t, int x = T::nothing) {} void g() { f(S()); } } // error
namespace ok_given { struct S {}; template<class T> void f(int a, int x = T::nothing) {} void g() { f<S>(1, 2); } }
namespace ok_member_given { struct S {}; template<class T> struct W { void f(int x = T::nothing) {} }; void g() { W<S> w; w.f(2); } }
namespace ok_value { struct S { static const int nothing = 1; }; template<class T> void f(int x = T::nothing) {} void g() { f<S>(); } }
namespace ok_other_overload { struct S {}; template<class T> void f(int x = T::nothing) {} template<class T> void f(S) {} void g() { f<S>(S()); } }
