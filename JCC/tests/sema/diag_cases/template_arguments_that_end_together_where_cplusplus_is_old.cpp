// predefines: #define __cplusplus 199711L #define _MSVC_LANG 201402L
// Without /Zc:__cplusplus the macro has C++98's value in every standard: "_MSVC_LANG" gives the real one, and ">>" closes two lists.
template <int N> struct A { static const int v = N; };
template <class T, int N> struct B { T t[N]; };
template <class T> struct V { T t; };
V<B<int, 3>> x;
V<V<B<int, A<2>::v>>> y;
int z() { return static_cast<int>(sizeof(V<B<char, 7>>)); }
A<(16 >> 2)> w;
int u = no_such_name;  // error
