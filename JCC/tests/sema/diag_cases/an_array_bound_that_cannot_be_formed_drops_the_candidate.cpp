// "char (*)[sizeof(x.operator int())]" with no such member: the substitution fails, it is no error.
template <class T> T&& declval();
template <class T> struct Wrap {};
template <class U> void test(char (*)[sizeof(declval<U>().operator Wrap<int>())]);
template <class U, class = void> struct Has { static const bool value = false; };
template <class U> struct Has<U, decltype(test<U>(0))> { static const bool value = true; };
struct C { operator Wrap<int>(); };
struct D {};
static_assert(Has<C>::value, "a");
static_assert(!Has<D>::value, "b");
static_assert(!Has<int>::value, "c");
static_assert(!Has<int&&>::value, "d");
