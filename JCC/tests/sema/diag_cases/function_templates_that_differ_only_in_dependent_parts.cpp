template<class T> struct A { static const bool value = true; };
template<class T> struct B { static const bool value = true; };
template<bool, class T> struct ei { typedef T type; };
template<bool b, class T> using eit = typename ei<b, T>::type;
template<class T> eit<A<T>::value, int> f(T) { return 1; }
template<class T> eit<B<T>::value, int> f(T) { return 2; }
template<class T, eit<A<T>::value, int> = 0> int h(T) { return 1; }
template<class T, eit<B<T>::value, int> = 0> int h(T) { return 2; }
template<class T> int k(T) requires (sizeof(T) > 1) { return 1; }
template<class T> int k(T) requires (sizeof(T) > 2) { return 2; }
template<class T> int m(T) { return 1; }
template<class T> int m(T) requires (sizeof(T) > 2) { return 2; }
template<class T> void n(typename A<T>::type*) {}
template<class T> void n(typename B<T>::type*) {}
template<class T> void p(A<T>) {}
template<class T> void p(B<T>) {}

