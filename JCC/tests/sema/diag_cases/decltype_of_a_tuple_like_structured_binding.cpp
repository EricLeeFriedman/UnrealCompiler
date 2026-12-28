// decltype of a tuple-like structured binding is the type std::tuple_element gives, and a
// decltype(auto) variable initialised from the binding has that type too.
namespace std {
template <class T> struct tuple_size;
template <int, class> struct tuple_element;
}  // namespace std

struct A {
    int i;
    template <int I> int& get() { return i; }
};

template <> struct std::tuple_size<A> { static const int value = 2; };
template <int I> struct std::tuple_element<I, A> { using type = int; };

template <class T, class U> struct Same { static const bool value = false; };
template <class T> struct Same<T, T> { static const bool value = true; };

struct S { int a; int &r; };

void f(A x, S s) {
    auto [a, b] = x;
    decltype(auto) c = a;
    static_assert(Same<decltype(a), int>::value, "");
    static_assert(Same<decltype(c), int>::value, "");
    auto [m, n] = s;
    decltype(auto) d = n;
    static_assert(Same<decltype(d), int &>::value, "");
}
