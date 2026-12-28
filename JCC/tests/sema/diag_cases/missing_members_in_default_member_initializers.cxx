// A default member initializer of a class template's instance is read where a variable is made and no constructor says the member.
namespace f1 { struct S {}; template<class T> struct W { int v = T::nothing; }; W<S> w; } // error
namespace f2 { struct S {}; template<class T> struct W { W() {} int v = T::nothing; }; W<S> w; } // error
namespace f3 { struct S {}; template<class T> struct W { int v{T::nothing}; W(int) {} }; W<S> w(1); } // error
namespace f4 { struct S {}; template<class T> struct W { int v = T::nothing; W(); }; template<class T> W<T>::W() {} W<S> w; } // error
namespace ok_said { struct S {}; template<class T> struct W { W() : v(1) {} int v = T::nothing; }; W<S> w; }
namespace ok_delegating { struct S {}; template<class T> struct W { W() : W(1) {} W(int a) : v(a) {} int v = T::nothing; }; W<S> w; }
namespace ok_value { struct S { static const int nothing = 1; }; template<class T> struct W { W() {} int v = T::nothing; }; W<S> w; }
namespace ok_not_made { struct S {}; template<class T> struct W { W() {} int v = T::nothing; }; W<S>* p; }
namespace ok_braces { struct S {}; template<class T> struct W { int v = T::nothing; }; W<S> w{1}; W<S> x = {.v = 2}; }
namespace ok_union { struct S {}; template<class T> struct W { union U { int a; int v = T::nothing; U() : a(1) {} }; U u; }; W<S> w; }
namespace ok_one_says { struct S {}; template<class T> struct W { W(int) : v(1) {} W(float) {} int v = T::nothing; }; W<S> w(1); }
