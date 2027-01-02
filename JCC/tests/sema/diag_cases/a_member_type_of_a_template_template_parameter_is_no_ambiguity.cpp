// flags: --ir --check-sources
// clang takes the first of the two: a "typename P<T>::value_type" beside "typename P<T1, Ts...>::value_type" is no ambiguity.
template<template<typename> class P, typename T> bool tp(typename P<T>::value_type v);
template<template<typename...> class P, typename T1, typename... Ts> bool tp(typename P<T1, Ts...>::value_type v);
template <class T> struct X { using value_type = int; };
int run() { tp<X, int>(42); return 0; }
