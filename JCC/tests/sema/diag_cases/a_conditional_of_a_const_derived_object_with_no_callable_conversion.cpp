// "c ? a : b" of a "C&" and a "const D&&", D derived from C: neither becomes the other, and the const one calls no
// conversion function that is not const.
struct C { operator long long(); };  // plain-data-ok: what is tested
struct D : C { };
template <class T> T&& val() noexcept;
template <class T, class U> auto given(int) -> decltype(true ? val<T>() : val<U>(), char()); template <class T, class U> long long given(...);
static_assert(sizeof(given<C&, const D&&>(0)) == 8);
static_assert(sizeof(given<C&, D&>(0)) == 1);
static_assert(sizeof(given<C&, const D&&>(0)) == 1); // error
