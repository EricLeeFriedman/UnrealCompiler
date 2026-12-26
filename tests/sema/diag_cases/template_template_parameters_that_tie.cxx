// "TT<T>" is not deduced from "Two<T, X>" where TT has a pack, as the pack is given no default: neither function is the more specialized.
template <class, class = int> struct Two {};
template <class, class> struct Pair {};
template <template <class, class...> class TT, class T> int f(TT<T>);
template <class T, class X> int f(Two<T, X>);
int a = f(Two<int>());  // error
int b = f(Two<int, char>());

template <template <class, class> class TT, class T, class U> int g(TT<T, U>);
template <class T, class U> int g(Pair<T, U>);
int c = g(Pair<int, char>());
