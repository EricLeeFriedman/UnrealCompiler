// An enumerator worked out from the next instance's.
template <int I> struct E {
    enum { v = E<I - 1>::v }; // error
};
int x[E<3>::v];
