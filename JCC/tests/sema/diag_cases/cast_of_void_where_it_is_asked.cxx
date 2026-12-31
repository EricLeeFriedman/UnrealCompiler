// No number is made of "void": where that is only asked, the overload that asks it is left out.
void v(); int n();
template <class T> T&& dv();
template <class T, class = decltype(bool(dv<T>()()))> int f(T) { return 1; }
char f(...);
static_assert(sizeof(f([] {})) == 1, "");
static_assert(sizeof(f([] { return 1; })) == 4, "");
static_assert(sizeof(f([] {})) == 4, ""); // error
template <class T, class = decltype(bool{dv<T>()()})> int f2(T) { return 1; }
char f2(...);
static_assert(sizeof(f2([] {})) == 1, "");
template <class T> auto f3(T t) -> decltype((int)t(), 1) { return 1; }
char f3(...);
static_assert(sizeof(f3([] {})) == 1, "");
template <class T> auto f4(T t) -> decltype(static_cast<int*>(t()), 1) { return 1; }
char f4(...);
static_assert(sizeof(f4([] {})) == 1, "");
template <class T> concept C = requires(T t) { bool(t()); };
static_assert(!C<void(*)()>, "");
static_assert(C<int(*)()>, "");
template <class T> auto f5(T t) -> decltype(void(t()), 1) { return 1; }
char f5(...);
static_assert(sizeof(f5([] {})) == 4, "");
