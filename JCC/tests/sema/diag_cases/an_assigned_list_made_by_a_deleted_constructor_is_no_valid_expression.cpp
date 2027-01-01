// "x = {y}" by the class's own assignment makes the class from y: not where a deleted constructor template is chosen for that.
struct C0 { C0& operator()(int); };  // plain-data-ok: what is tested
struct C1 : protected C0 { void operator=(const C0&); template <class V> C1(V) = delete; };  // plain-data-ok: what is tested
struct C2 { template <class V> C2(V) = delete; C2(int, int); int operator=(const char*); };  // plain-data-ok: what is tested
struct P { P(int); };  // plain-data-ok: what is tested
struct Q { explicit Q(int); };  // plain-data-ok: what is tested
struct R { R(int); };  // plain-data-ok: what is tested
struct D { D(int) = delete; D(double, int); };  // plain-data-ok: what is tested
struct N { N(int); N(const N&) = delete; N& operator=(const N&); };  // plain-data-ok: what is tested
struct I : N { I(); };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
template <class T, class U> concept a = requires { val<T>() = {val<U>()}; };
static_assert(!a<C1&, const char&>);
static_assert(!a<C2&&, const void*>);
static_assert(a<P&, int>);
static_assert(!a<Q&, int>);
static_assert(!a<P&, void*>);
static_assert(!a<D&, int>);
static_assert(a<R&&, short>);
static_assert(!a<R&&, long long>);
static_assert(a<C2&, const char*>);
static_assert(a<N&, N&>);
static_assert(a<N&, const I&>);
static_assert(a<N&, N>);
static_assert(1 == 2);  // error
