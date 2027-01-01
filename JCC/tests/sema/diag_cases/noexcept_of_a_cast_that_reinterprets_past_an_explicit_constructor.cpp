// "(C&&)x" of a bool, where the class's constructor from one is explicit: a reinterpret_cast, which calls nothing.
struct C1 { explicit C1(bool); };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
static_assert(noexcept((C1&&)val<bool>()));
static_assert(noexcept((const C1&)val<bool>()));
static_assert(!noexcept((C1)val<bool>()));
static_assert(!noexcept((C1&&)val<bool>())); // error
