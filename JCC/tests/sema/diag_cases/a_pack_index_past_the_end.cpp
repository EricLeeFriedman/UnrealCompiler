// "t...[N]" in an expression (C++26) with no element N is an error.
template <class... T> int past(T... t) { return t...[2]; } // error
int bad = past(1, 2);
template <class... T> constexpr int last(T... t) { return t...[sizeof...(T) - 1]; }
static_assert(last(1, 2, 3) == 3);
template <int... V> int values() { return V...[0] + V...[sizeof...(V) - 1]; }
int ok = values<1, 2>();
