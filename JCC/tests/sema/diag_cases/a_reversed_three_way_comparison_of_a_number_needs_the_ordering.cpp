// A reversed "a <=> b" is "0 <=> (b <=> a)": of a number, with no <compare>, it is no valid expression.
struct C2 { template <class V> C2(V); int operator<=>(const C2&) const; };
template <class T> T&& val() noexcept;
template <class...> struct make_void { using type = void; }; template <class... T> using void_t = typename make_void<T...>::type;
template <class T, class U, class = void> constexpr bool q11 = false; template <class T, class U> constexpr bool q11<T, U, void_t<decltype(val<T>() <=> val<U>())>> = true;
static_assert(!q11<bool&, C2>);
static_assert(q11<C2, bool&>);
static_assert(!q11<bool, C2&>);
static_assert(q11<bool&, C2>); // error
