// "&f<A>" of two templates, one with a constraint whose value may not be known here: which one it is is left open,
// and the type of the other one is no reason for an error.
template <bool B> struct Truth { static constexpr bool value = B; };
constexpr int i = 1;
template <auto F> concept Lives = Truth<__builtin_is_within_lifetime(F())>::value;
template <auto F> constexpr Truth<true> f() requires Lives<F> { return {}; }
template <auto F> Truth<false> f() { return {}; }
Truth<true> (*a)() = &f<[] { return &i; }>;
template <int N> int g() { return N; }
double (*b)() = &g<1>;  // error
