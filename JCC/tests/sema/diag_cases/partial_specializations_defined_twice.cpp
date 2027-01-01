// One partial specialization is defined once, with value parameters too.
template<class T, int N> struct A {};
template<class T, int N> struct A<T*, N> {};
template<class U, int M> struct A<U*, M> {};    // error
template<class T, int N> struct A<T&, N> {};
template<class T, int N> struct A<const T*, N> {};
template<class T> struct A<T*, 4> {};
