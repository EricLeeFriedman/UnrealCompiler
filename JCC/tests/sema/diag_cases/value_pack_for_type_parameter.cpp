template <class A> struct B {};
template <int... I> struct C : B<I...> {}; // error
template <class...> struct V {};
template <int... Is> void f(V<Is...>) {} // error
template <int...> struct W {};
template <int... I> struct X : W<I...> {};
template <class T, int... N> struct Y {};
template <int... I> struct Z : Y<int, I...> {};
template <auto...> struct AV {};
template <int... I> struct Z2 : AV<I...> {};
template <int... I> void h(V<decltype(I)...>);
