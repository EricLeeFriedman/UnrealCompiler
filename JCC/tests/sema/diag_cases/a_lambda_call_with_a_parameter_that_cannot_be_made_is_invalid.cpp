// A requires-expression's or a decltype's call of a lambda whose parameter cannot be made: of a temporary that cannot be ended,
// or of an xvalue of a class whose copy a base deletes.
struct Gone { template <class V> Gone(V); ~Gone() = delete; };  // plain-data-ok: what is tested
struct Held { Held() = delete; Held(Held&&) = delete; };  // plain-data-ok: what is tested
struct Holder : protected Held { int x; };
struct Plain { };
template <class T> T&& val() noexcept;
template <class T, class U> constexpr bool bound = requires(T&& a, U&& b) { [](const U& x) { return 0; }(a); };
static_assert(!bound<Plain, Gone>);
static_assert(bound<Gone&, Gone>);
template <class T> auto given(int) -> decltype([](T x) { return 0; }(val<T&&>()), char()); template <class T> long long given(...);
static_assert(sizeof(given<Holder>(0)) == 8);
static_assert(sizeof(given<Plain>(0)) == 1);
static_assert(sizeof(given<Holder>(0)) == 1); // error
