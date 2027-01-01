// Naming a static member function that is deleted is ill-formed where it is only asked too, called or not.
struct C0 { static void m(int) = delete; int x; void n() = delete; void o(); static void p(); static void q() = delete; };
template <class T> T&& val() noexcept;
#define P(N, E) template <class T, class = decltype(E)> char N(int); template <class T> long long N(...); template <class T> constexpr bool q##N = sizeof(N<T>(0)) == 1;
P(a, (val<T>().m)) P(b, val<T>().m) P(n, val<T>().n) P(q, (val<T>().q)) P(r, &T::m) P(s, (T::m)) P(u, T::q) P(v, (val<T>().p))
static_assert(!qa<C0>);
static_assert(!qb<C0>);
static_assert(!qn<C0>);
static_assert(!qq<C0>);
static_assert(!qr<C0>);
static_assert(!qs<C0>);
static_assert(!qu<C0>);
static_assert(qv<C0>);
template<class T> concept CA = requires(T a) { (a.m); };
template<class T> concept CB = requires(T a) { a.m; };
static_assert(!CA<C0>);
static_assert(!CB<C0>);
static_assert(1 == 2);  // error
