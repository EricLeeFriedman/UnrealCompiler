// The initializer of an inline static data member of a class template waits until the member is used, but for an "auto" one.
namespace i1 { struct S {}; template<class T> struct W { static inline const int v = T::x; }; int n = W<S>::v; } // error
namespace i2 { struct S {}; template<class T> struct W { static inline int v = T::x; }; int n = W<S>::v; } // error
namespace i3 { struct S {}; template<class T> struct W { static inline const auto v = T::x; }; W<S> w; } // error
namespace ok_unused { struct S {}; template<class T> struct W { static inline const int v = T::x; }; W<S> w; }
namespace ok_order { struct S {}; template<class T> struct W { inline static const int v = T::x; }; W<S> w; }
namespace ok_delegating_by_alias { struct S {}; template<class T> struct W { int x = T::k; using W2 = W; W(int) : W2(1.f) {} W(float) : x(1) {} }; W<S> v(1); }
