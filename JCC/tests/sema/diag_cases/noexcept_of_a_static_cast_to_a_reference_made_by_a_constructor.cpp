// "static_cast<C&&>(d)" of an object of another class: noexcept as the constructor that takes it is.
struct D { };
struct C { template <class V> C(V); };  // plain-data-ok: what is tested
struct N { N(const D&) noexcept; };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
static_assert(!noexcept(static_cast<C&&>(val<const D&&>())));
static_assert(noexcept(static_cast<N&&>(val<const D&&>())));
static_assert(noexcept(static_cast<C&&>(val<const D&&>()))); // error
