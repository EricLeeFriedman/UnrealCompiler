// A reference to a class binds a temporary made of a number by a converting constructor: an explicit one is not asked.
struct C { explicit C(int); C(int, int = 0); };
static_assert(__is_constructible(const C&, int), "");
static_assert(__is_constructible(C&&, int), "");
static_assert(__is_constructible(const C&, long long&), "");
static_assert(__is_constructible(C, int), "ambiguous"); // error
