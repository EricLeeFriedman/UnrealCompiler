// A member name that a class declares itself and brings by a using-declaration of a using-declaration, beside one of another base.
struct B { int f(int) const; };
struct T { int f(long); };
struct D0 : T { using T::f; };
struct D2 : D0 { int f(char); using D0::f; };
struct D3 : B, D2 { };
template <class O> constexpr bool called = requires(O o) { o.f(1); };
static_assert(!called<D3>);
static_assert(requires(D2 d) { d.f(1L); });
int g(D3 d) { return d.f(1); } // error
