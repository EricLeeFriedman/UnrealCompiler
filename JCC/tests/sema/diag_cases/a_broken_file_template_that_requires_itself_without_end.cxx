// The specialization that ends the recursion does not parse, so the function requires itself without end.
template <int x> struct A { static constexpr bool far(); };
template <> constexpr bool A<0>::far( = ) { return true; }  // error
template <int x> constexpr bool A<x>::far() {
    return requires { requires A<x - 1>::far(); };
}
static_assert(A<1>::far());
