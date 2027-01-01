// A non-type template parameter cannot be of void or of a class that is never defined.
template<void> struct A {}; // error
template<int, void> struct B {}; // error
struct I;
template<I> struct C; // error
template<I *p> struct D {};
struct S { int a; };
template<S s> struct E {};
template<void *p> struct F {};
template<void (*f)()> struct G {};
template<class T> struct H { template<T v> struct J {}; };
enum class Q : int;
template<Q q> struct K {};
