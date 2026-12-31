// "T x;" in an instance where T is a reference or const.
namespace bad1 { template <class T> void f() { T x; } void g() { f<int&>(); } }  // error
namespace bad2 { template <class T> void f() { const T x; } void g() { f<int>(); } }  // error
namespace bad3 { struct P { int v; }; template <class T> void f() { T const a[2]; } void g() { f<P>(); } }  // error

namespace valid {
template <class T> void v1() { if constexpr (__is_reference(T)) {} else { T x; (void)x; } }
template <class T> void v3(T (&a)[2]) { for (T x : a) { (void)x; } for (const T& y : a) (void)y; }
struct D { D() {} int v; }; struct E {}; struct I { int v = 0; };
template <class T> void v4() { const T x; (void)x; }
template <class T> void v5() { extern T x; static T* p; try {} catch (const int e) {} }
template <class T> void v7() { decltype(sizeof(T)) n = 0; if (T x = T(); !n) (void)x; while (const T y = T()) break; }
void use() { v1<int&>(); int a[2] = {}; v3(a); v4<D>(); v4<E>(); v4<I>(); v5<const int>(); v7<int>(); }
}
