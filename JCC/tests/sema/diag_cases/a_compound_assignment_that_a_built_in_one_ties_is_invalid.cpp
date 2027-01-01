// "p += s" of a pointer and a class that converts to a number: a function that takes "char* const&" is better for the class,
// the built-in one for the pointer, so neither is the best.
struct S { operator long long() const; };
template <class T, class U> int operator+=(const T&, const U);
template <class X, class Y> constexpr bool adds = requires(X x, Y y) { static_cast<X&&>(x) += static_cast<Y&&>(y); };
static_assert(!adds<char*&, S&>);
static_assert(adds<char*&, int>);
static_assert(adds<char*&, S&>); // error
