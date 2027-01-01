// "(C&&)x" of a bool, where the class's constructor from one is explicit: a reinterpret_cast, which calls nothing.
struct C1 { explicit C1(bool); };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
static_assert(noexcept((C1&&)val<bool>()));
static_assert(noexcept((const C1&)val<bool>()));
static_assert(!noexcept((C1)val<bool>()));
static_assert(!noexcept((C1&&)val<bool>())); // error
// Of an object of another class too, and for a plain "&", which no object made for it is bound to.
struct Given {};
struct ByExplicit { explicit ByExplicit(const Given&) noexcept; ~ByExplicit() noexcept(false); };  // plain-data-ok: what is tested
struct ByValue { ByValue(const Given&) noexcept(false); };  // plain-data-ok: what is tested
template <class T> T&& made_up() noexcept;
static_assert(noexcept((ByExplicit&&)made_up<Given>()));
static_assert(noexcept((ByValue&)made_up<Given&>()));
static_assert(!noexcept((ByValue&&)made_up<Given>()));
