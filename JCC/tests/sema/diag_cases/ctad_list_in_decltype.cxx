// A type deduced from a braced list in "decltype" is taken where a variable template asks for it.
template <class T> struct S { S(const T (&)[4], int) {} };
template <class> constexpr bool yes = true;
using A = decltype(S({1, 2, 3}, 2));
static_assert(yes<A>);
static_assert(yes<decltype(S({1, 2, 3}, 2))>);
