// A partial specialization's parameter is looked for past braces and behind ">>" in its arguments.
template <class T> T&& declval() noexcept;
template <class T> void taken(T) noexcept;
template <class V, class T, class... Args> constexpr bool from_list = false;
template <class T, class... Args> constexpr bool from_list<decltype(taken<T>({declval<Args>()...})), T, Args...> = true;
static_assert(from_list<void, int, int>);
template <class V, class T> struct I {};
template <class T> struct J {};
template <class T> struct I<decltype(T{}), T> {};
template <class T, class U> struct I<T[sizeof(U{})], U> { U u; };
template <class T, class U> struct I<J<T>, J<J<U>>> { U u; };
template <class T, class U> struct I<J<T*>, J<J<T>>> { U u; };  // error
template <class T, class U> struct I<decltype(T{} + 1), T> { U u; };  // error

// An alias need not depend on what it is given, so its value parameter may be specialized; with a type that does depend it may not.
template <class> using AlwaysInt = int;
template <class T> using Same = T;
template <class T, AlwaysInt<T> N> struct ByAlias {};
template <class T> struct ByAlias<T*, 3> {};
template <class T, Same<T> N> struct BySame {};
template <class T> struct BySame<T*, nullptr> {}; // error
