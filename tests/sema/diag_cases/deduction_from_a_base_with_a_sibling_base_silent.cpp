// A parameter "Base<T>&" given a class derived from one specialization of Base, and from two: the
// first deduces T, the second does not ([temp.deduct.call]/4.3); neither reports anything when asked in a
// requires-expression (MSVC STL range_adaptor_closure).
template <class D> struct Base {};
template <class T> T* derived_from(Base<T>&);
template <class T> concept deducible = requires(T& t) { derived_from(t); };
struct Ok : Base<Ok> {};
struct Two : Base<Two>, Base<Ok> {};
static_assert(deducible<Ok>);
static_assert(!deducible<Two>);
int main() {}
