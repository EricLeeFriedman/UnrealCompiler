// A member template named through a class that depends on a parameter is counted only in an instance: a specialization may have another one.
template <int> struct Traits;
template <> struct Traits<1> {
    template <class V, class A = int> struct bind { using type = V; };
};
template <> struct Traits<2> {
    template <class V, class A = int, class P = int> struct bind { using type = V; };
    struct In { template <class V, class W> using both = V; };
};
template <int N> struct User {
    typedef Traits<N> T;
    void f() {
        typedef typename T::template bind<int, int, char>::type c;
        typename Traits<N>::template bind<int, int, char>::type d = 0;
        typename Traits<N>::In::template both<int, char> e = 0;
        (void)c{}; (void)d; (void)e;
    }
};
template struct User<2>;
template <int> struct Object { template <class V> static constexpr int k = 1; };
template <> struct Object<2> { template <class V, class W> static constexpr int k = 2; };
template <int N> int g(Object<N> o) { return Object<N>::template k<int, int> + o.template k<int, int>; }
int h() { return g(Object<2>{}); }
struct Plain { template <class V> using one = V; struct In { template <class V> using one = V; }; };
template <int N> struct Wrong {
    Plain::template one<int, int> a;  // error
    Plain::In::template one<int, int> b;  // error
};
