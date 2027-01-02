template<typename> struct A;
template<typename... T> struct A<T*...> {}; // error
template<typename> struct B;
template<typename... T> struct B<T...> {}; // error
template<typename...> struct C;
template<typename... T, typename... U> struct C<T..., U...> {}; // error
template<typename... T> struct C<T*...> {};
template<typename T, typename... U> struct C<T, U...> {};
template<class> struct V;
template<class... T> struct V<void(*)(T...)> {};
template<class...> struct L;
template<class T> struct V2;
template<class... T> struct V2<L<T...>> {};
