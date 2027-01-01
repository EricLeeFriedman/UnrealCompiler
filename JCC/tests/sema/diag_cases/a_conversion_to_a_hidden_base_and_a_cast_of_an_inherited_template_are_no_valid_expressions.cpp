// What a requires-expression or a template's default argument asks: a class is not taken for a protected base of what its conversion
// function gives, and no member template of a base is cast to a pointer to a member of a type that none of its specializations has.
struct B { int b; };
struct D : protected B {};
struct C { operator D() const; };
struct F { operator struct E(); };
struct E : private B {};
struct G : B {};
template <class T> T&& val() noexcept;
template <class T, class U> concept Call = requires { val<void (*)(T&)>()(val<U>()); };
template <class T, class U> concept Init = requires(void (*f)(T)) { f(val<U>()); };
static_assert(!Call<const B, const C&&>);
static_assert(!Call<const B, F>);
static_assert(!Init<const B&, C>);
static_assert(!Init<B&&, C>);
static_assert(!Init<B, D>);
static_assert(Init<const B&, G>);
static_assert(Init<B, G>);

struct M { template <class V> bool m(V&&, int = 0); void m() &&; };
struct N : M {};
template <class T, class = decltype(static_cast<int (T::*)(int) const>(&T::m))> char has(int);
template <class T> long long has(...);
static_assert(sizeof(has<M>(0)) != 1);
static_assert(sizeof(has<N>(0)) != 1);
static_assert(1 == 2);  // error
