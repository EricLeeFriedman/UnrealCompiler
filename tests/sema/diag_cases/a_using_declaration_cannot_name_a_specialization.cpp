namespace E { template <class T> void h(); template <class T> struct B { void operator<(int); void f(); }; }
using E::h<int>; // error
template <class T> struct D : E::B<T> {
    using E::B<T>::operator<;
    using E::B<T>::f;
};
