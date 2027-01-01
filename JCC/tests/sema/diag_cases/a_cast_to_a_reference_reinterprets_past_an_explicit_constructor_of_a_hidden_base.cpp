// "(C&&)d" where C's constructor from a base of D is explicit and that base is not accessible: a reinterpret_cast.
struct B { B(const B&) = default; };  // plain-data-ok: what is tested
struct D : protected B { };
struct C { explicit C(B); };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
static_assert(requires { (C&&)val<D&&>(); });
static_assert(noexcept((C&&)val<D&&>()));
template <class T> constexpr bool cast = requires { static_cast<C&&>(val<T>()); };
static_assert(!cast<D&&>);
static_assert(cast<D&&>); // error
