// A friend defined in a partial specialization is templated, and may have a requires-clause; one in an explicit specialization is not.
template <class T, class E>
struct Pair {};
template <class T, class E>
    requires(sizeof(E) > 1)
struct Pair<T*, E> {
    friend constexpr void swap(Pair&, Pair&) noexcept
        requires(sizeof(T) > 1)
    {}
    struct Inner {
        friend void swap(Inner&, Inner&)
            requires(sizeof(T) > 1)
        {}
    };
};
template <>
struct Pair<int, int> {
    friend void swap(Pair&, Pair&)  // error
        requires true
    {}
};
Pair<int*, int> a;
Pair<int, int> b;
