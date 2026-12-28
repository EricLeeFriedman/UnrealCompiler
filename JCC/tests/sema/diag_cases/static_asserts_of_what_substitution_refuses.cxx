template<class T> T&& declval() noexcept;
struct TT {}; struct FF {};
// Members and types of private and protected bases.
template<class T> concept calls = requires { declval<T&>().f(); };
template<class T> concept reads = requires { declval<T&>().m; };
template<class T> concept types = requires { typename T::type; };
template<class T, class = void> constexpr bool holds = false;
template<class T> constexpr bool holds<T, decltype((void)sizeof(typename T::type))> = true;
struct M { int f(); int m; using type = int; };
struct N : private M {};
struct Q : protected M {};
static_assert(calls<M> && reads<M> && types<M> && holds<M>);
static_assert(calls<N>);  // error
static_assert(reads<Q>);  // error
static_assert(types<N>);  // error
static_assert(holds<Q>);  // error
// Private types and friends.
template<class T> struct A { template<class, class = void> static constexpr bool h = false; };
template<class T> template<class U> constexpr bool A<T>::h<U, typename U::type> = true;
struct Parent; class Child { friend struct Parent; typedef void type; };
template<class, class = void> constexpr bool has = false;
template<class T> constexpr bool has<T, typename T::type> = true;
struct Parent { static_assert(!has<Child>); };
class Open { template<class T> friend struct A; typedef void type; };
static_assert(A<char>::h<Open>);
// Casts to and from a base that is private.
template<class To, class From, class = decltype(dynamic_cast<To>(declval<From>()))> constexpr bool dc(int) { return true; }
template<class, class> constexpr bool dc(bool) { return false; }
template<class To, class From, class = decltype(static_cast<To>(declval<From>()))> constexpr bool sc(int) { return true; }
template<class, class> constexpr bool sc(bool) { return false; }
struct B { virtual void f(); }; struct D : private B {}; struct E : B {};
static_assert(!dc<B&, D&>(0) && !dc<B*, D*>(0) && dc<B&, E&>(0) && dc<E&, B&>(0));
static_assert(!sc<B&, D&>(0) && !sc<B*, D*>(0) && !sc<D*, B*>(0) && sc<E*, B*>(0));
static_assert(dc<B&, D&>(0));  // error
// A member function that is not called.
struct Good { struct { int b; } a; }; struct Bad { int a(); };
template<class T> constexpr auto dot(T t) -> decltype(t.a.b, true) { return true; }
constexpr bool dot(...) { return false; }
static_assert(dot(Good{}) && !dot(Bad{}));
static_assert(dot(Bad{}));  // error
// Default arguments that are no values of their parameters' types.
enum F1 {};
template<class T> constexpr bool one(...) { return false; }
template<class T, T = 1> constexpr bool one(long) { return true; }
static_assert(one<int>(0) && one<bool>(0) && !one<void>(0) && !one<Good>(0) && !one<int*>(0) && !one<F1>(0));
template<class T> constexpr bool big(...) { return false; }
template<class T, T = 300> constexpr bool big(long) { return true; }
static_assert(!big<char>(0) && big<int>(0));
static_assert(big<char>(0));  // error
// Constants that do not narrow, by a function that is a template's argument.
constexpr int zero() { return 0; }
int other();
template<int (*p)()> TT made(decltype(int{(p(), 0U)}));
template<int (*p)()> FF made(...);
static_assert(__is_same(decltype(made<zero>(0)), TT) && __is_same(decltype(made<other>(0)), FF));
// A member function is not declared yet in its own requires-clause.
template<class T> void ff(T) requires (sizeof(T) == 1);
template<class T> struct W { T r; void ff() requires requires { ff(r); }; };
template<class T> concept asks = requires(T t) { t.ff(); };
static_assert(asks<W<char>> && !asks<W<int>>);
static_assert(asks<W<int>>);  // error
// "T()" and "throw T()" of what cannot be made or thrown.
struct Inc;
template<class T> concept makes = requires { T(); };
template<class T> concept throws = requires { throw T(); };
static_assert(!makes<Inc> && !throws<Inc> && !throws<Inc*> && throws<void*> && !throws<int (*)[]>);
