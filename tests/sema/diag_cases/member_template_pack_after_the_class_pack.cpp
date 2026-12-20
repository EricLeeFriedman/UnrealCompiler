// A member template of a class template specialization whose parameters are the class's own pack
// followed by its own pack: the class pack's parameters are fixed, the call deduces the rest.
template <class... Ts> struct tuple {};
template <class...> class test;

template <template <class...> class tp, class... A, class... B>
class test<tp<A...>, tp<B...>> {
public:
    template <class... C> int f(B... bs, C... cs) { return sizeof...(C); }
    template <class... C> auto g(B... bs, C... cs) -> decltype(f(bs..., cs...)) { return f(bs..., cs...); }
};

int main() {
    test<tuple<>, tuple<char, int>> t = {};
    int a = t.f('a', 2, "x");
    int b = t.g('a', 2);
    int c = t.f('a', 2, 3, 4);
    return a + b + c;
}
