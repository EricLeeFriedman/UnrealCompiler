// "new B(d)" of a class derived from B, where B is an aggregate whose destructor is deleted: nothing is ended.
struct B { ~B() = delete; };  // plain-data-ok: what is tested
struct D : B { };
template <class T> T&& val() noexcept;
static_assert(requires { new B(val<D&>()); });
template <class T> constexpr bool made = requires { new B(val<T>()); };
static_assert(made<D>);
static_assert(!made<int>);
static_assert(!made<D>); // error
