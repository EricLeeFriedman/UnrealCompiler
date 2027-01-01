// "(C&&)x" of a glvalue of a class, where what would make a C of it is deleted: a reinterpret_cast.
struct B { B(const B&) = default; };  // plain-data-ok: what is tested
struct D : protected B { };
struct E { };
struct C1 { template <class U> C1(U) = delete; };  // plain-data-ok: what is tested
struct C3 { C3(B) = delete; };  // plain-data-ok: what is tested
struct C8 { };
struct G { operator C8() = delete; };
struct C9 { C9(int) = delete; };  // plain-data-ok: what is tested
template <class T> T&& val() noexcept;
static_assert(requires { (C1&&)val<E>(); });
static_assert(requires { (C1&&)val<D>(); });
static_assert(requires { (C3&&)val<D>(); });
static_assert(requires { (const C1&)val<D&>(); });
static_assert(requires { (C8&&)val<G>(); });
static_assert(requires { (C9&&)val<int>(); }); // error
static_assert(requires { (C1&&)E(); }); // error
