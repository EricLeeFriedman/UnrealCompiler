// "(f(L<A..., T>) && ...)": the inner list's "..." opens A, not T, as the variable templates std::visit asks have it.
template <class...> struct L {};
template <class> struct Of {};
template <class E, class Args, class... V> constexpr bool kSame = false;
template <class E, class... A> constexpr bool kSame<E, L<A...>> = (__is_same(E, A) && ...);
template <class E, class... A, class... T, class... Rest> constexpr bool kSame<E, L<A...>, Of<L<T...>>&, Rest...> = (kSame<E, L<A..., T>, Rest...> && ...);
static_assert(kSame<int, L<>, Of<L<int, int>>&>, "same");
static_assert(!kSame<int, L<>, Of<L<int, double>>&>, "different");
static_assert(kSame<int, L<>, Of<L<int, double>>&>, "different"); // error
template <class... A> struct S {
    template <class... T> static constexpr bool any() { return (__is_same(L<T, A...>, int) || ...); }
};
static_assert(!S<char>::any<int, double>(), "none");
static_assert(S<char>::any<int, double>(), "none"); // error
