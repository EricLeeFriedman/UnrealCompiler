// A member of a class that is never defined, named through its namespace in the declarations of a class template that no use instantiates:
// no error. (Eigen's "typename internal::traits<Derived>::Scalar"; found in the engine, whose instance this small program does not reach.)
namespace internal { template <class T> struct traits; }
template <class Derived> struct DenseBase {
    typedef typename internal::traits<Derived>::Scalar Scalar;
    int size;
};
struct Evaluator {};
DenseBase<Evaluator>* pointer;
void take(DenseBase<Evaluator>*);
void f() { take(pointer); }
// At namespace scope no instance is asked for it: an error.
namespace detail { template <class T> struct never_defined; }
using E = typename detail::never_defined<int>::type; // error
