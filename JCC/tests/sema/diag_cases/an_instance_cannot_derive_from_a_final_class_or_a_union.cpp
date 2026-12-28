struct F final {};
union U {};
struct B {};
template <class T> struct Of : T {}; // error
template <class T> struct OfUnion : T {}; // error
template <class T> struct Plain : T {};
Of<F> f;
OfUnion<U> u;
Plain<B> b;
Plain<F>* never_made;
