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

// (Nor "TT<T>" from "UU<T, U>" where U is given to a pack of UU's.)
template <template <class> class TT, class T> int h(TT<T>);
template <template <class, class...> class TT, class T, class U> int h(TT<T, U>);
int d = h(Two<int>());  // error

// What the parameter has no place for stands for the template's own defaults, which are of one template: not so in Second and Third.
template <class, class> struct First;
template <template <class, class> class TT, class T, class U, class V> struct First<TT<T, U>, TT<V, U>> {};
template <template <class> class TT, class T, class U> struct First<TT<T>, TT<U>> {};
First<Two<int>, Two<int>> first;
template <class, class> struct Second;
template <template <class, class> class TT, class T, class U, class V, class W> struct Second<TT<T, U>, TT<V, W>> {};
template <template <class> class TT, class T, class U> struct Second<TT<T>, TT<U>> {};
Second<Two<int>, Two<int>> second;  // error
template <class, class> struct Third;
template <template <class, class> class TT, class T, class U, class V> struct Third<TT<T, U>, TT<T, V>> {};
template <template <class> class TT, class T, class U> struct Third<TT<T>, TT<U>> {};
Third<Two<int>, Two<int>> third;  // error

// A template template parameter that takes fewer templates makes a specialization of its own.
template <template <class...> class> struct Only {};
template <template <class> class TT> struct Only<TT> {};
template <template <class, class> class TT> struct Only<TT> {};
template <class> struct One;
Only<One> one;
Only<Pair> pair;
