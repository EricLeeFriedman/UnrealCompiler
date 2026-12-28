// A member that a class told by a template argument does not have, in a value made with the class: an enumerator, a static const
// member's initializer or a static_assert. An unused "static constexpr" or scoped enumeration's waits.
namespace v1 { struct S {}; template<class T> struct W { enum { v = T::nothing }; }; W<S> w; } // error
namespace v2 { struct S {}; template<class T> struct W { enum E : int { v = T::nothing }; }; W<S> w; } // error
namespace v3 { struct S {}; template<class T> struct W { static const int v = T::nothing; }; W<S> w; } // error
namespace v4 { struct S {}; template<class T> struct W { static_assert(T::nothing); }; W<S> w; } // error
namespace v5 { struct S {}; template<class T> struct W { struct In { enum { v = T::nothing }; }; In in; }; W<S> w; } // error
namespace ok_found { struct B { static const int k = 1; }; struct S : B {}; template<class T> struct W { enum { v = T::k }; static const int u = T::k; }; W<S> w; }
namespace ok_scoped { struct S {}; template<class T> struct W { enum class E : int { v = T::nothing }; }; W<S> w; }
namespace ok_unused { struct S {}; template<class T> struct W { static constexpr int v = T::nothing; }; W<S> w; }
namespace ok_not_made { struct S {}; template<class T> struct W { enum { v = T::nothing }; }; struct H { W<S>* p; }; H h; }
namespace ok_specialized { struct S {}; template<class T> struct W { enum { v = T::nothing }; }; template<> struct W<S> { enum { v = 1 }; }; int n = W<S>::v; }
namespace ok_nested_template { struct S {}; template<class T> struct W { template<class U> struct In { enum { v = T::nothing }; }; }; W<S> w; }
namespace ok_requirement { struct S {}; template<class T> struct W { enum { v = requires { T::nothing; } }; }; W<S> w; }
