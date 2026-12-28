// A member that a class told by a template argument does not have, in what the class is made with: array bounds, bit widths, bases
// and member types. A "static constexpr" member's initializer is read once the member is used.
namespace c1 { struct S {}; template<class T> struct W { int a[T::nothing]; }; W<S> w; } // error
namespace c2 { struct S {}; template<class T> struct W { int a : T::nothing; }; W<S> w; } // error
namespace c3 { struct S {}; template<int N> struct I {}; template<class T> struct W : I<T::nothing> {}; W<S> w; } // error
namespace c4 { struct S {}; template<class T> struct W : T::nothing {}; W<S> w; } // error
namespace c5 { struct S {}; template<class T> struct W { typename T::nothing m; }; W<S> w; } // error
namespace c6 { struct S {}; template<class T> struct W { void f(typename T::nothing); }; W<S> w; } // error
namespace c7 { struct S {}; template<class T> struct W { using X = typename T::nothing; }; W<S> w; } // error
namespace c8 { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; }; int n = W<S>::v; } // error
namespace c9 { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; }; W<S> w; int n = w.v; } // error
namespace ok_types { struct S { static const int nothing = 3; struct t {}; using u = int; template<int N> struct r {}; }; template<class T> struct W : T::t { int a[T::nothing]; int b : T::nothing; typename T::u m; typename T::template r<1> n; typename T::u f(typename T::u = 0); using X = typename T::u; }; W<S> w; }
namespace c10 { struct S {}; template<class T> struct W { template<class U> typename T::nothing f(); }; W<S> w; } // error
namespace ok_member_class_template { struct S {}; template<class T> struct W { template<class U> struct In { typename T::nothing m; }; }; W<S> w; }
namespace ok_nested { struct S {}; template<class T> struct W { struct In { typename T::nothing m; }; In* p; }; W<S> w; }
namespace ok_specialized { struct S { using u = int; }; template<class T> struct W { typename T::nothing m; }; template<> struct W<S> { typename S::u m; }; W<S> w; }
namespace ok_not_made { struct S {}; template<class T> struct W { typename T::nothing f(); }; W<S>* p; }
namespace ok_unused_static { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; int f() { return v; } }; W<S> w; }
namespace ok_unevaluated { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; }; int n = sizeof(W<S>::v); }
namespace ok_discarded { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; }; template<class T> int f() { if constexpr (false) return W<T>::v; return 0; } int n = f<S>(); }
