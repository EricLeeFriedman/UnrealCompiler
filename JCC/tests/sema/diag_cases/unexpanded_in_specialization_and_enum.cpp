enum E : int;
template <class... T> struct A { enum F : T {}; }; // error
template <class... U> struct B {};
template <class T, class... U> struct C {};
template <typename T, typename... U> struct C<T, U> {}; // error
template <class... T> struct D;
template <typename... T> struct D<T*> {}; // error
template <class... T> struct G {};
template <class... T> struct G<T*...> {};
template <class, class> struct P {};
template <class... T> struct P<int, G<T...>> {};
template <class T, class U> struct Q {};
template <class... T> struct Q<void(T...), int> {};
