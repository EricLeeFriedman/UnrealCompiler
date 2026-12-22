// The names of templates given a template parameter object of a class-type non-type parameter as a
// reference or an address ("f<X>" for "const wrapper&", "f<&X>" for "const wrapper*"), the object
// being the one the parameter X of the template around it is.
struct wrapper { int n; };
struct pair_of { int a; int b; };

template <const wrapper& X> int by_reference() { return X.n; }
template <const wrapper* X> int by_pointer() { return X->n; }
template <wrapper X> int by_value() { return by_reference<X>() + by_pointer<&X>(); }
template <const pair_of& P> int pair_reference() { return P.a + P.b; }
template <pair_of P> int pair_value() { return pair_reference<P>(); }

int use() { return by_value<wrapper{42}>() + pair_value<pair_of{1, 2}>(); }
