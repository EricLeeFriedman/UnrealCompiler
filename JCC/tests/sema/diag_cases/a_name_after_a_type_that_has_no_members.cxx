// "T::x" in an instance where T is no class and no enumeration.
namespace bad1 { template <class T> void f() { int v = T::nope; } void g() { f<int>(); } }  // error
namespace bad2 { template <class T> void f() { T::nope(); } void g() { f<float*>(); } }  // error

namespace valid {
template <class T> void v1() { if constexpr (sizeof(T) > 8) { T::nope(); } }
template <class T> concept C = requires { T::x; };
template <class T> void v2() { if constexpr (C<T>) { int v = T::x; (void)v; } }
enum class E { A };
template <class T> void v3() { auto v = T::A; (void)v; }
struct A { static void x() {} };
template <class T> void v5() { if constexpr (__is_class(T)) { T::x(); } }
template <class T> void v6(T* p) { p->~T(); }
template <class T> auto h(int) -> decltype(T::x) { return 0; }
template <class T> void h(long) {}
template <class T> void never() { v3<T>(); }
void use() { v1<int>(); v2<int>(); v3<E>(); v5<int>(); v5<A>(); int i; v6(&i); h<int>(0); }
}
