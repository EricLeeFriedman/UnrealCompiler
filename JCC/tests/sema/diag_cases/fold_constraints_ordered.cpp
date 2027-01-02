// predefines: #define _MSVC_LANG 202400L
// Two folds of one operator are ordered by what each repeats, from C++26 on.
template <class T> concept A = sizeof(T) > 0;
template <class T> concept B = A<T> && sizeof(T) > 1;
template <class T> concept C = sizeof(T) > 2;

template <class... T> requires (A<T> && ...) int f(T...);
template <class... T> requires (B<T> && ...) int f(T...);
int x = f(1, 2);
int y = f('a');

template <class... T> requires (... || A<T>) int g(T...);
template <class... T> requires (... || B<T>) int g(T...);
int z = g(1);

template <class... T> requires (A<T> && ...) int h(T...);
template <class... T> requires (C<T> && ...) int h(T...);
int u = h(1);  // error

template <class... T> requires (A<T> && ...) int k(T...);
template <class... T> requires (B<T> || ...) int k(T...);
int v = k(1);  // error
