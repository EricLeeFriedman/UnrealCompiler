// "&T::operator()" where several bases of T have one, or one is a lambda: it names none of them.
template <class... T> struct inherit : T... {};
struct yes { static constexpr bool v = true; };
struct no { static constexpr bool v = false; };
template <class T, T> struct non_type {};
struct fallback { void operator()(); };
template <class T> no test(non_type<void (fallback::*)(), &T::operator()>*);
template <class> yes test(...);
template <class T> struct callable : decltype(test<inherit<T, fallback>>(0)) {};
template <class T> struct callable_after : decltype(test<inherit<fallback, T>>(0)) {};
struct N { int operator()(int); };
struct Z {};
auto lam = [] {};
auto gen = [](auto x) { return x; };
template <class L> struct D : L { using L::operator(); };
static_assert(callable<decltype(lam)>::v && callable<decltype(gen)>::v && callable<N>::v && callable<D<decltype(lam)>>::v);
static_assert(callable_after<decltype(lam)>::v && callable_after<decltype(gen)>::v && callable_after<N>::v);
static_assert(!callable<Z>::v && !callable_after<Z>::v);
static_assert(callable<Z>::v);  // error
template <class T> concept addressed = requires { &T::operator(); };
static_assert(!addressed<inherit<decltype(lam), N>> && addressed<inherit<decltype(lam), Z>>);
static_assert(addressed<inherit<decltype(lam), N>>);  // error
