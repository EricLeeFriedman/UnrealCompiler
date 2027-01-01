// "d < b" by an operator of the class of d that takes an object of a base that is not accessible: valid.
struct B { };
struct D : protected B { int operator<(B) const; };
template <class T> T&& val() noexcept;
template <class T, class U> constexpr bool less = requires { val<T>() < val<U>(); };
static_assert(less<D, B>);
static_assert(less<D&, B&>);
static_assert(!less<D*, B*>);
static_assert(less<D*, B*>); // error
