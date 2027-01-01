// A type trait asks about types: a number among its operands is an error.
struct K {};
int f() { return __is_trivially_constructible(K, 0); } // error
int x[2][3];
static_assert(__array_extent(decltype(x), 1) == 3);
static_assert(__is_constructible(K, const K&));
