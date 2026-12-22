// A call whose argument converts to a reference to a base that its class has only privately is
// ill-formed outside the class, so a requires-expression asking about it is false and
// reports nothing (MSVC STL range_adaptor_closure with a private base).
template <class D> struct Base {};
template <class T> T* derived_from(Base<T>&);
template <class T> concept deducible = requires(T& t) { derived_from(t); };
struct Pub : Base<Pub> {};
struct Priv : private Base<Priv> {};
static_assert(deducible<Pub>);
static_assert(!deducible<Priv>);
int main() {}
