// Too many template arguments, where nothing instantiates the template that writes them.
template <class T> using V = T;
template <class T> struct M {};
template <class T, class U = int> struct D {};
template <class... T> struct P {};
template <class U> struct S {
    V<U, U> alias;  // error
    M<int, int> fixed;  // error
    D<U> one;
    D<U, U> two;
    D<D<U>, D<U, int>> nested;
    P<U, U, U> pack;
    M<decltype(U(1, 2))> call;
};
template <int N, int K> struct E {};
template <class T> struct F { E<(sizeof(T) > 1), 2> a; E<1, (2, 3)> b; };
// (A lambda's own parameters are no arguments.)
template <auto F> struct G {};
template <auto F, int N> struct H {};
G<[]<class T, class R>(T, R) {}> g;
H<[]<class T, class R = V<T>>(T, R) {}, 2> h;
