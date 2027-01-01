struct B {}; class C { template <class T> friend class B; }; // error
struct S {}; struct D { template<int V> friend struct S; }; // error
namespace N { struct I {}; } struct E { template<int V> friend struct N::I; }; // error
template <class> struct T {}; struct F { template <class U> friend struct T; };
struct G { struct In {}; template <class U> friend struct In; }; // error
namespace M { template<class> struct K {}; struct L { template<class> friend struct K; }; }
struct P {}; namespace Q { struct R { template <class U> friend struct P; }; }
template <class> struct Z; struct W { template <class U> friend struct Z; };
class X { template <class T> friend class X2; };
template <class A> struct Out { template <class U> friend struct Out; };
struct V { struct Y { struct Z {}; }; template <class U> friend struct Y::Z made(U); };
