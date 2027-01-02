struct A { typedef int t; };
template <class T> struct S { typename T::t a; typename ::A::t b; typename A::t c; template <typename U> void f() {} void g(typename T::t x) { typename T::t y = x; auto z = typename T::t(1); (void)y; (void)z; } };
template <typename T, typename U = int> concept C = requires { typename T; typename T::t; };
template <class T> using V = typename T::t;
S<A> s;
