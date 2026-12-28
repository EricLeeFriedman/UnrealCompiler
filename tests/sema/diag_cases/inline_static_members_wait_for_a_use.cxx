// The initializer of an inline static data member of a class template waits until the member is used, but for an "auto" one.
namespace i1 { struct S {}; template<class T> struct W { static inline const int v = T::x; }; int n = W<S>::v; } // error
namespace i2 { struct S {}; template<class T> struct W { static inline int v = T::x; }; int n = W<S>::v; } // error
namespace i3 { struct S {}; template<class T> struct W { static inline const auto v = T::x; }; W<S> w; } // error
namespace ok_unused { struct S {}; template<class T> struct W { static inline const int v = T::x; }; W<S> w; }
namespace ok_order { struct S {}; template<class T> struct W { inline static const int v = T::x; }; W<S> w; }
namespace ok_delegating_by_alias { struct S {}; template<class T> struct W { int x = T::k; using W2 = W; W(int) : W2(1.f) {} W(float) : x(1) {} }; W<S> v(1); }
namespace ok_specialized_constexpr { struct S {}; template<class T> struct W { static constexpr int k = T::x; }; template<> constexpr int W<S>::k = 3; int n = W<S>::k; }
namespace ok_specialized_inline { struct S {}; template<class T> struct W { static inline int k = T::x; }; template<> int W<S>::k = 3; int n = W<S>::k; }
namespace ok_specialized_declared { struct S {}; template<class T> struct W { static inline int k = T::x; }; template<> int W<S>::k; int n = W<S>::k; }
