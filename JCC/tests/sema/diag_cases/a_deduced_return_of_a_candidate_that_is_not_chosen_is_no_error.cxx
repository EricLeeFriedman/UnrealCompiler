namespace general { template<class T> decltype(auto) deref(const T& v) { return *v; } template<class T> int use(const T& v) { return deref(v); } }
namespace found { template<class T> struct A { T v; }; template<class T> T& deref(const A<T>& a) { return const_cast<T&>(a.v); } int a = general::use(A<int>{}); }
namespace with_auto { template<class T> auto size(const T& v) { return v.size(); } template<class T> int use(const T& v) { return size(v); } }
namespace found_auto { struct B {}; template<class T> int size(const T&) requires __is_same(T, B) { return 0; } int b = with_auto::use(B{}); }
namespace alone { struct C {}; template<class T> decltype(auto) get_it(const T& v) { return *v; } void f() { get_it(C{}); } } // error
namespace alone2 { struct C {}; template<class T> auto first(const T& v) { return v.nothing; } int x = sizeof(first(C{})); } // error
namespace general2 { template<class T> auto deref2(const T& v) { return *v; } } // error
namespace chosen { struct D {}; void f() { general2::deref2(D{}); } }
